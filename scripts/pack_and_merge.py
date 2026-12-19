#!/usr/bin/env python3
"""
Pack game data into assets/offline_data.pak (NXP1 format) and merge the OBB
archive into an apktool-built base APK so the result is a self-contained
all-in-one APK (ready for zipalign + apksigner).

Usage:
    python scripts/pack_and_merge.py \
        --base-apk NexoKnights_1.2.1_base.apk \
        --obb main.228068.com.lego.nexoknights.merlok.obb \
        --data-dir data/com.lego.nexoknights.merlok/files \
        --output NexoKnights_1.2.1_unsigned.apk
"""

import argparse
import os
import struct
import tempfile
import zipfile
from pathlib import Path

UNCOMPRESSED_PATHS = {
    "resources.arsc",
    "assets/bin/Data/splash.png",
    "assets/offline_data.pak",
}


def build_offline_pak(data_dir: Path, out_pak: Path) -> tuple[int, int]:
    files = sorted(
        (p.relative_to(data_dir).as_posix(), p)
        for p in data_dir.rglob("*")
        if p.is_file()
    )
    total_payload = sum(p.stat().st_size for _, p in files)

    with out_pak.open("wb") as f:
        f.write(b"NXP1")
        f.write(struct.pack("<IQ", len(files), total_payload))
        for rel, path in files:
            rel_bytes = rel.encode("utf-8")
            size = path.stat().st_size
            f.write(struct.pack("<I", len(rel_bytes)))
            f.write(rel_bytes)
            f.write(struct.pack("<Q", size))
            with path.open("rb") as src:
                while chunk := src.read(1024 * 1024):
                    f.write(chunk)

    return len(files), total_payload


def merge_apk(base_apk: Path, obb_path: Path, data_dir: Path, output_apk: Path) -> None:
    with tempfile.TemporaryDirectory() as tmpdir:
        pak_path = Path(tmpdir) / "offline_data.pak"
        file_count, total_bytes = build_offline_pak(data_dir, pak_path)
        print(f"Packed {file_count} files ({total_bytes:,} bytes) into offline_data.pak")

        seen: set[str] = set()
        with (
            zipfile.ZipFile(base_apk, "r") as z_base,
            zipfile.ZipFile(obb_path, "r") as z_obb,
            zipfile.ZipFile(output_apk, "w", allowZip64=True) as z_out,
        ):
            for info in z_base.infolist():
                if info.filename.startswith("META-INF/"):
                    continue
                compress_type = (
                    zipfile.ZIP_STORED
                    if info.filename in UNCOMPRESSED_PATHS
                    or info.compress_type == zipfile.ZIP_STORED
                    else zipfile.ZIP_DEFLATED
                )
                z_out.writestr(info.filename, z_base.read(info.filename), compress_type=compress_type)
                seen.add(info.filename)

            obb_added = 0
            for info in z_obb.infolist():
                if info.is_dir() or info.filename in seen:
                    continue
                compress_type = (
                    zipfile.ZIP_STORED
                    if info.compress_type == zipfile.ZIP_STORED
                    else zipfile.ZIP_DEFLATED
                )
                z_out.writestr(info.filename, z_obb.read(info.filename), compress_type=compress_type)
                seen.add(info.filename)
                obb_added += 1

            z_out.write(pak_path, "assets/offline_data.pak", compress_type=zipfile.ZIP_STORED)
            print(f"Merged {obb_added} OBB entries + assets/offline_data.pak -> {output_apk}")


def main() -> None:
    parser = argparse.ArgumentParser(description="Merge OBB & offline_data.pak into base APK.")
    parser.add_argument("--base-apk", required=True, type=Path, help="APK built with `apktool b apk`")
    parser.add_argument("--obb", required=True, type=Path, help="Path to main.228068.com.lego.nexoknights.merlok.obb")
    parser.add_argument("--data-dir", required=True, type=Path, help="Path to data/com.lego.nexoknights.merlok/files")
    parser.add_argument("--output", required=True, type=Path, help="Output unsigned APK path")
    args = parser.parse_args()

    merge_apk(args.base_apk, args.obb, args.data_dir, args.output)
    print("Done. Next run zipalign -p 4 and apksigner sign (v1 + v2).")


if __name__ == "__main__":
    main()

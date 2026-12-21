# LEGO NEXO KNIGHTS: MERLOK 2.0 (v1.2.1)

## Скачать

Скачать готовый APK можно в разделе **[Releases](https://github.com/Dailhiso7/Lego-nexo-knights-merlok-2.0-1.2.1/releases/latest)**:

- **[NexoKnights_1.2.1.apk (~518 МБ)](https://github.com/Dailhiso7/Lego-nexo-knights-merlok-2.0-1.2.1/releases/latest)**
- Поддерживаемые озвучки: Русская (ru), Польская (pl) и Английская (en-US) — переключаются прямо в настройках игры
- 
## Как установить игру на новых версиях Android (Android 14–16)

На новых версиях Android система блокирует установку старых APK из-за низкого `targetSdk`. Этот блок можно обойти прямо на телефоне без ПК и без root-прав:

1. **Скачайте APK игры** из раздела Releases
2. **Установите и запустите Shizuku** по видеоинструкции:
   https://youtu.be/pLjp4wmA_CY?si=GpUgCrctnKE2Mwec
3. **Скачайте и установите InstallWithOptions:**
   https://github.com/zacharee/InstallWithOptions/releases
4. **Выдайте InstallWithOptions доступ через Shizuku**, откройте программу и выберите скачанный APK игры.
5. **Поставьте галочку «Обход блока SDK с низким целевым значением»** (*Bypass Low Target SDK Block*) и нажмите **«Установить»** (*Install*).
6. **Готово — запускайте игру!**

> **Примечание:** способ работает на устройствах с поддержкой 32-bit `armeabi-v7a`. Если смартфон поддерживает исключительно 64-bit `arm64-v8a` (без 32-битного слоя), установить 32-битную игру нативно не получится — в этом случае используйте виртуальную машину/эмулятор с поддержкой `armeabi-v7a`.

## Что именно было найдено и исправлено

### 1. Отключение проверки обновлений и стабильный запуск с включённым интернетом

При запуске с интернетом игра выполняла 5 последовательных сетевых запросов к серверам LEGO (часть из которых мертва и висит по 20 секунд, а `lego.com` возвращает `killswitch` / `minimumversion`, блокируя запуск):

- **`LegoIdManager.InitCoroutine` и `OnError` / `ApplicationManager.IsVersionGreaterOrEqual`**: отключён запрос на `https://lego.com/.../go/203/...`, игнорируется старый кэш из `PlayerPrefs`, всегда используется встроенный офлайн-конфиг, отключены `killswitch`, проверка минимальной версии и фоновый вызов `LEGOSDKFacade`.
- **`Where2GoManager.FetchWhereToGo`**: отключён HTTP/HTTPS-запрос на `wheretogo.lego-nexo-knights.com`, сразу подхватывается локальный `where2go.json`.
- **`ApplicationManager.ProcessAppConfigRequest`**: отключена загрузка `appconfig.json` с мёртвого CDN, сразу читается локальный `Resources/Configs/appconfig.json`.
- **`AssetBundleManager.ConnectToAssetBundleServer` и `UpdateCheckAssetBundleUpdate`**: отключён пинг `FileToPing.txt` и скачивание обновлений бандлов, игра сразу использует локальный индекс `ResourcesLoader_Qu.svg` и все 535 бандлов из `SavedAssets`.
- **`VideoCachingManager.HasMissingVideoInCache`**: всегда возвращает `false`, чтобы игра не пыталась докачивать видео с мёртвого CDN (включая запуск на других системных языках).

### 2. Совместимость с Android 13 (32-bit `armeabi-v7a`)

- Отключены устаревшие нативные SDK, роняющие Unity 5.3 на Android 9–13: **Crittercism 5.4.3** (использовал `Socket.setSocketImplFactory` и скрытые системные API), **Flurry**, **iPerceptions** и **AdWords**.
- **`AndroidManifest.xml`**: удалены ненужные разрешения `WRITE_EXTERNAL_STORAGE`, `READ_EXTERNAL_STORAGE`, `GET_TASKS`, `CHECK_LICENSE` и обязательное требование `android.hardware.camera` (чтобы APK ставился и на виртуалки без камеры, при этом сама камера для сканера щитов оставлена).
- **Scoped Storage**: игра больше не обращается к `/Android/obb` и общим папкам — всё хранится внутри APK и собственной папки приложения (`Application.persistentDataPath` / `getExternalFilesDir`), для которой на Android 5–13 не нужны права на память.
- **Подпись и выравнивание**: все несжатые файлы (`resources.arsc`, `splash.png`, 627 `.resource`-файлов из OBB и `assets/offline_data.pak`) выровнены по 4 байта, APK подписан сразу по обеим схемам — **v1 (JAR)** для Android 5 и **v2 (APK Signature Scheme v2)** для Android 7–13.

### 3. Всё в одном APK (без ручной установки `obb` и `data`)

- Все 8 939 файлов из `main.228068.com.lego.nexoknights.merlok.obb` вшиты прямо в APK (с сохранением оригинальных флагов сжатия `STORED`/`DEFLATED`), а в `assets/bin/Data/settings.xml` выставлено `useObb = False`.
- Все 597 файлов из `data/com.lego.nexoknights.merlok/files` (`Resources/Video`, `SavedAssets`, `ResourcesLoader_Qu.svg`, `Resources/Configs`, `QCAR`, `UnityCache`, `QualityManager_Qu.svg` и др.) упакованы в `assets/offline_data.pak` внутри APK.
- В `Assembly-UnityScript.dll` добавлен загрузчик (при сохранении оригинального класса `CycloneRotate`), который при первом запуске автоматически распаковывает данные в `Application.persistentDataPath` с полосой прогресса (`Preparing game data... XX%`), не блокируя интерфейс (без ANR). Все последующие запуски проходят мгновенно.

## Сборка из исходников (`apktool`)

В папке `apk/` лежит распакованная через `apktool` структура пропатченного APK (`AndroidManifest.xml`, `smali/`, `res/`, `lib/`, `assets/bin/Data/settings.xml` и пропатченные DLL в `assets/bin/Data/Managed/`) без тяжёлых игровых ассетов OBB и `offline_data.pak`.

1. Соберите базовый APK с помощью [Apktool](https://apktool.org/):
   ```bash
   apktool b apk -o NexoKnights_1.2.1_base.apk
   ```
2. (Для единого APK «всё в одном») Вшейте оригинальный OBB и папку `data/com.lego.nexoknights.merlok/files` через `scripts/pack_and_merge.py`:
   ```bash
   python scripts/pack_and_merge.py \
     --base-apk NexoKnights_1.2.1_base.apk \
     --obb main.228068.com.lego.nexoknights.merlok.obb \
     --data-dir data/com.lego.nexoknights.merlok/files \
     --output NexoKnights_1.2.1_unsigned.apk
   ```
3. Выровняйте и подпишите APK (v1 + v2):
   ```bash
   zipalign -p 4 NexoKnights_1.2.1_unsigned.apk NexoKnights_1.2.1_aligned.apk
   apksigner sign --v1-signing-enabled true --v2-signing-enabled true --ks my.keystore --out NexoKnights_1.2.1.apk NexoKnights_1.2.1_aligned.apk
   ```

---

## Download

You can download the ready-to-install APK from the **[Releases](https://github.com/Dailhiso7/Lego-nexo-knights-merlok-2.0-1.2.1/releases/latest)** section:

- **[NexoKnights_1.2.1.apk (~512 MB)](https://github.com/Dailhiso7/Lego-nexo-knights-merlok-2.0-1.2.1/releases/download/v1.2.1/NexoKnights_1.2.1.apk)**
- Supported voice-over languages: Russian (ru), Polish (pl), and English (en-US) — these can be switched directly within the game interface

## How to Install on Newer Android Versions (Android 14–16)

Newer Android versions block installing older APKs with a low `targetSdk`. You can bypass this restriction directly on your phone without a PC or root:

1. **Download the game APK** from Releases:
2. **Install and start Shizuku** (video guide):
   https://youtu.be/pLjp4wmA_CY?si=GpUgCrctnKE2Mwec
3. **Download and install InstallWithOptions:**
   https://github.com/zacharee/InstallWithOptions/releases
4. **Grant Shizuku permission to InstallWithOptions**, open the app, and select the downloaded game APK.
5. **Enable "Bypass Low Target SDK Block"** and tap **Install**.
6. **Done — launch the game and play!**

> **Note:** this method requires a device with 32-bit `armeabi-v7a` support. On strictly 64-bit-only (`arm64-v8a`) devices without a 32-bit compatibility layer, use a VM/emulator that supports `armeabi-v7a`.
## What Was Found and Fixed

### 1. Disabling Update Checks and Reliable Launch With Internet Enabled

When launched with an active internet connection, the game made 5 sequential network requests to LEGO servers (some of which are dead and hang for 20 seconds, while `lego.com` returns `killswitch` / `minimumversion`, blocking launch):

- **`LegoIdManager.InitCoroutine` & `OnError` / `ApplicationManager.IsVersionGreaterOrEqual`**: disabled the request to `https://lego.com/.../go/203/...`, ignored old cache from `PlayerPrefs`, forced the built-in offline config, and disabled `killswitch`, minimum version checks, and the background `LEGOSDKFacade` call.
- **`Where2GoManager.FetchWhereToGo`**: disabled the HTTP/HTTPS request to `wheretogo.lego-nexo-knights.com`; immediately loads the local `where2go.json`.
- **`ApplicationManager.ProcessAppConfigRequest`**: disabled downloading `appconfig.json` from the dead CDN; immediately reads the local `Resources/Configs/appconfig.json`.
- **`AssetBundleManager.ConnectToAssetBundleServer` & `UpdateCheckAssetBundleUpdate`**: disabled pinging `FileToPing.txt` and downloading bundle updates; the game immediately uses the local `ResourcesLoader_Qu.svg` index and all 535 bundles from `SavedAssets`.
- **`VideoCachingManager.HasMissingVideoInCache`**: always returns `false` so the game does not try to download videos from the dead CDN (including when launched under other system languages).

### 2. Android 13 Compatibility (32-bit `armeabi-v7a`)

- Disabled legacy native SDKs that crash Unity 5.3 on Android 9–13: **Crittercism 5.4.3** (which used `Socket.setSocketImplFactory` and hidden system APIs), **Flurry**, **iPerceptions**, and **AdWords**.
- **`AndroidManifest.xml`**: removed unnecessary permissions (`WRITE_EXTERNAL_STORAGE`, `READ_EXTERNAL_STORAGE`, `GET_TASKS`, `CHECK_LICENSE`) and the mandatory `android.hardware.camera` feature requirement (so the APK can also be installed on VMs without a camera, while keeping camera support for the shield scanner).
- **Scoped Storage**: the game no longer accesses `/Android/obb` or shared directories — everything is stored inside the APK and the app's own directory (`Application.persistentDataPath` / `getExternalFilesDir`), which requires no storage permissions on Android 5–13.
- **Signing and alignment**: all uncompressed files (`resources.arsc`, `splash.png`, 627 `.resource` files from the OBB, and `assets/offline_data.pak`) are 4-byte aligned, and the APK is signed with both schemes — **v1 (JAR)** for Android 5 and **v2 (APK Signature Scheme v2)** for Android 7–13.

### 3. All-in-One APK (No Manual `obb` or `data` Installation)

- All 8,939 files from `main.228068.com.lego.nexoknights.merlok.obb` are embedded directly into the APK (preserving original `STORED`/`DEFLATED` compression flags), and `useObb = False` is set in `assets/bin/Data/settings.xml`.
- All 597 files from `data/com.lego.nexoknights.merlok/files` (`Resources/Video`, `SavedAssets`, `ResourcesLoader_Qu.svg`, `Resources/Configs`, `QCAR`, `UnityCache`, `QualityManager_Qu.svg`, etc.) are packed into `assets/offline_data.pak` inside the APK.
- A loader was added to `Assembly-UnityScript.dll` (while preserving the original `CycloneRotate` class) that automatically extracts the data into `Application.persistentDataPath` on first launch with a progress bar (`Preparing game data... XX%`), without blocking the UI (no ANR). All subsequent launches are instant.

## Building from Source (`apktool`)

The `apk/` directory contains the `apktool`-decoded structure of the patched APK (`AndroidManifest.xml`, `smali/`, `res/`, `lib/`, `assets/bin/Data/settings.xml`, and patched DLLs in `assets/bin/Data/Managed/`), excluding the large OBB assets and `offline_data.pak`.

1. Rebuild the base APK using [Apktool](https://apktool.org/):
   ```bash
   apktool b apk -o NexoKnights_1.2.1_base.apk
   ```
2. (For the all-in-one APK) Merge your original OBB and `data/com.lego.nexoknights.merlok/files` using `scripts/pack_and_merge.py`:
   ```bash
   python scripts/pack_and_merge.py \
     --base-apk NexoKnights_1.2.1_base.apk \
     --obb main.228068.com.lego.nexoknights.merlok.obb \
     --data-dir data/com.lego.nexoknights.merlok/files \
     --output NexoKnights_1.2.1_unsigned.apk
   ```
3. Align and sign the APK (v1 + v2):
   ```bash
   zipalign -p 4 NexoKnights_1.2.1_unsigned.apk NexoKnights_1.2.1_aligned.apk
   apksigner sign --v1-signing-enabled true --v2-signing-enabled true --ks my.keystore --out NexoKnights_1.2.1.apk NexoKnights_1.2.1_aligned.apk
   ```

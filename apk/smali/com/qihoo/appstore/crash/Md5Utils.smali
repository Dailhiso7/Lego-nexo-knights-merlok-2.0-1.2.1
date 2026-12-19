.class Lcom/qihoo/appstore/crash/Md5Utils;
.super Ljava/lang/Object;
.source "Md5Utils.java"


# static fields
.field public static final ALGORITHM:Ljava/lang/String; = "MD5"

.field public static final DEFAULT_CHARSET:Ljava/lang/String; = "UTF-8"

.field private static final HEX:[C

.field private static final HEX_LOWER_CASE:[C


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/16 v1, 0x10

    .line 12
    new-array v0, v1, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/qihoo/appstore/crash/Md5Utils;->HEX:[C

    .line 13
    new-array v0, v1, [C

    fill-array-data v0, :array_1

    sput-object v0, Lcom/qihoo/appstore/crash/Md5Utils;->HEX_LOWER_CASE:[C

    return-void

    .line 12
    nop

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data

    .line 13
    :array_1
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static md5(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "string"    # Ljava/lang/String;

    .prologue
    .line 19
    :try_start_0
    const-string v2, "MD5"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 20
    .local v1, "digester":Ljava/security/MessageDigest;
    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 21
    .local v0, "buffer":[B
    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->update([B)V

    .line 23
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    .line 24
    invoke-static {v0}, Lcom/qihoo/appstore/crash/Md5Utils;->toHex([B)Ljava/lang/String;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object p0

    .line 29
    .end local v0    # "buffer":[B
    .end local v1    # "digester":Ljava/security/MessageDigest;
    :goto_0
    return-object p0

    .line 27
    :catch_0
    move-exception v2

    goto :goto_0

    .line 26
    :catch_1
    move-exception v2

    goto :goto_0

    .line 25
    :catch_2
    move-exception v2

    goto :goto_0
.end method

.method static md5LowerCase(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "string"    # Ljava/lang/String;

    .prologue
    .line 42
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 43
    const-string p0, ""

    .line 55
    :goto_0
    return-object p0

    .line 46
    :cond_0
    :try_start_0
    const-string v2, "MD5"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 47
    .local v1, "digester":Ljava/security/MessageDigest;
    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 48
    .local v0, "buffer":[B
    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->update([B)V

    .line 49
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    .line 50
    invoke-static {v0}, Lcom/qihoo/appstore/crash/Md5Utils;->toLowerCaseHex([B)Ljava/lang/String;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object p0

    goto :goto_0

    .line 53
    .end local v0    # "buffer":[B
    .end local v1    # "digester":Ljava/security/MessageDigest;
    :catch_0
    move-exception v2

    goto :goto_0

    .line 52
    :catch_1
    move-exception v2

    goto :goto_0

    .line 51
    :catch_2
    move-exception v2

    goto :goto_0
.end method

.method private static toHex([B)Ljava/lang/String;
    .locals 7
    .param p0, "b"    # [B

    .prologue
    .line 33
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 34
    .local v1, "builder":Ljava/lang/StringBuilder;
    move-object v0, p0

    .local v0, "arr$":[B
    array-length v3, v0

    .local v3, "len$":I
    const/4 v2, 0x0

    .local v2, "i$":I
    :goto_0
    if-ge v2, v3, :cond_0

    aget-byte v4, v0, v2

    .line 35
    .local v4, "v":B
    sget-object v5, Lcom/qihoo/appstore/crash/Md5Utils;->HEX:[C

    and-int/lit16 v6, v4, 0xf0

    shr-int/lit8 v6, v6, 0x4

    aget-char v5, v5, v6

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 36
    sget-object v5, Lcom/qihoo/appstore/crash/Md5Utils;->HEX:[C

    and-int/lit8 v6, v4, 0xf

    aget-char v5, v5, v6

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 34
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 38
    .end local v4    # "v":B
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5
.end method

.method private static toLowerCaseHex([B)Ljava/lang/String;
    .locals 7
    .param p0, "b"    # [B

    .prologue
    .line 60
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 61
    .local v1, "builder":Ljava/lang/StringBuilder;
    move-object v0, p0

    .local v0, "arr$":[B
    array-length v3, v0

    .local v3, "len$":I
    const/4 v2, 0x0

    .local v2, "i$":I
    :goto_0
    if-ge v2, v3, :cond_0

    aget-byte v4, v0, v2

    .line 62
    .local v4, "v":B
    sget-object v5, Lcom/qihoo/appstore/crash/Md5Utils;->HEX_LOWER_CASE:[C

    and-int/lit16 v6, v4, 0xf0

    shr-int/lit8 v6, v6, 0x4

    aget-char v5, v5, v6

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 63
    sget-object v5, Lcom/qihoo/appstore/crash/Md5Utils;->HEX_LOWER_CASE:[C

    and-int/lit8 v6, v4, 0xf

    aget-char v5, v5, v6

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 61
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 65
    .end local v4    # "v":B
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5
.end method

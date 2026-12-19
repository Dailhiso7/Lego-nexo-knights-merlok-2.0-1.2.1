.class public Lcom/lego/android/api/core/CacheUtil;
.super Ljava/lang/Object;
.source "CacheUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getInternalFreeSpace()J
    .locals 8

    .prologue
    .line 38
    new-instance v2, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 39
    .local v2, "statFs":Landroid/os/StatFs;
    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockSize()I

    move-result v3

    int-to-long v6, v3

    mul-long/2addr v4, v6

    const-wide/32 v6, 0x100000

    div-long v0, v4, v6

    .line 40
    .local v0, "Free":J
    return-wide v0
.end method


# virtual methods
.method public setupCache(Landroid/content/Context;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 18
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "http"

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 19
    .local v1, "httpCacheDir":Ljava/io/File;
    const-wide/32 v2, 0xa00000

    .line 21
    .local v2, "httpCacheSize":J
    invoke-static {}, Lcom/lego/android/api/core/CacheUtil;->getInternalFreeSpace()J

    move-result-wide v4

    cmp-long v4, v4, v2

    if-gez v4, :cond_0

    .line 23
    invoke-static {v1, v2, v3}, Landroid/net/http/HttpResponseCache;->install(Ljava/io/File;J)Landroid/net/http/HttpResponseCache;

    .line 34
    .end local v1    # "httpCacheDir":Ljava/io/File;
    .end local v2    # "httpCacheSize":J
    :goto_0
    return-void

    .line 27
    .restart local v1    # "httpCacheDir":Ljava/io/File;
    .restart local v2    # "httpCacheSize":J
    :cond_0
    const-string v4, "LegoHTTPPostHandler"

    const-string v5, "Not enough internal memory to honor Time-To-Live (max age)"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 31
    .end local v1    # "httpCacheDir":Ljava/io/File;
    .end local v2    # "httpCacheSize":J
    :catch_0
    move-exception v0

    .line 32
    .local v0, "e":Ljava/io/IOException;
    const-string v4, "LegoHTTPGetHandler"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "HTTP response cache setup failed:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

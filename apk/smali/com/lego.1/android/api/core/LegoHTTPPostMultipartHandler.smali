.class public Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;
.super Landroid/os/AsyncTask;
.source "LegoHTTPPostMultipartHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Lcom/lego/android/api/core/TransportProgress;",
        "Lcom/lego/android/api/core/TransportResult;",
        ">;"
    }
.end annotation


# instance fields
.field private builder:Ljava/lang/StringBuilder;

.field private ctx:Landroid/content/Context;

.field private errorReader:Ljava/io/BufferedReader;

.field private input:Ljava/io/BufferedReader;

.field private myconnection:Ljava/net/HttpURLConnection;

.field private out:Ljava/io/BufferedOutputStream;

.field private projectFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/lego/android/api/core/ProjectFile;",
            ">;"
        }
    .end annotation
.end field

.field private req:Lcom/lego/android/api/core/IAsyncCaller;

.field private requestUrl:Ljava/lang/String;

.field private uploadFileReader:Ljava/io/FileInputStream;

.field private urlGetVars:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/lego/android/api/core/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .param p1, "request"    # Lcom/lego/android/api/core/IAsyncCaller;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lego/android/api/core/IAsyncCaller;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;",
            "Ljava/util/List",
            "<",
            "Lcom/lego/android/api/core/ProjectFile;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p4, "urlGetVars":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    .local p5, "projectFiles":Ljava/util/List;, "Ljava/util/List<Lcom/lego/android/api/core/ProjectFile;>;"
    const/4 v0, 0x0

    .line 45
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 33
    iput-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    .line 34
    iput-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 35
    iput-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->urlGetVars:Ljava/util/List;

    .line 36
    iput-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->projectFiles:Ljava/util/List;

    .line 37
    iput-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->requestUrl:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 40
    iput-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    .line 41
    iput-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 46
    iput-object p2, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->ctx:Landroid/content/Context;

    .line 47
    iput-object p1, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    .line 48
    iput-object p4, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->urlGetVars:Ljava/util/List;

    .line 49
    iput-object p5, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->projectFiles:Ljava/util/List;

    .line 50
    iput-object p3, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->requestUrl:Ljava/lang/String;

    .line 52
    invoke-static {}, Landroid/net/http/HttpResponseCache;->getInstalled()Landroid/net/http/HttpResponseCache;

    move-result-object v0

    if-nez v0, :cond_0

    .line 54
    iget-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->ctx:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->setupCache(Landroid/content/Context;)V

    .line 56
    :cond_0
    return-void
.end method

.method private static getInternalFreeSpace()J
    .locals 8

    .prologue
    .line 82
    new-instance v2, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 83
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

    .line 84
    .local v0, "Free":J
    return-wide v0
.end method

.method private setupCache(Landroid/content/Context;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 62
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "http"

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    .local v1, "httpCacheDir":Ljava/io/File;
    const-wide/32 v2, 0xa00000

    .line 65
    .local v2, "httpCacheSize":J
    invoke-static {}, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->getInternalFreeSpace()J

    move-result-wide v4

    cmp-long v4, v4, v2

    if-gez v4, :cond_0

    .line 67
    invoke-static {v1, v2, v3}, Landroid/net/http/HttpResponseCache;->install(Ljava/io/File;J)Landroid/net/http/HttpResponseCache;

    .line 78
    .end local v1    # "httpCacheDir":Ljava/io/File;
    .end local v2    # "httpCacheSize":J
    :goto_0
    return-void

    .line 71
    .restart local v1    # "httpCacheDir":Ljava/io/File;
    .restart local v2    # "httpCacheSize":J
    :cond_0
    const-string v4, "LegoHTTPPostHandler"

    const-string v5, "Not enough internal memory to honor Time-To-Live (max age)"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 75
    .end local v1    # "httpCacheDir":Ljava/io/File;
    .end local v2    # "httpCacheSize":J
    :catch_0
    move-exception v0

    .line 76
    .local v0, "e":Ljava/io/IOException;
    const-string v4, "LegoHTTPGetHandler"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "HTTP response cache installation failed:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/String;)Lcom/lego/android/api/core/TransportResult;
    .locals 29
    .param p1, "params"    # [Ljava/lang/String;

    .prologue
    .line 90
    new-instance v23, Lcom/lego/android/api/core/TransportResult;

    invoke-direct/range {v23 .. v23}, Lcom/lego/android/api/core/TransportResult;-><init>()V

    .line 91
    .local v23, "transportResult":Lcom/lego/android/api/core/TransportResult;
    new-instance v22, Lcom/lego/android/api/core/TransportProgress;

    invoke-direct/range {v22 .. v22}, Lcom/lego/android/api/core/TransportProgress;-><init>()V

    .line 93
    .local v22, "transportProgress":Lcom/lego/android/api/core/TransportProgress;
    :try_start_0
    const-string v5, "---------------------------14737809831466499882746641449"

    .line 94
    .local v5, "boundary":Ljava/lang/String;
    const-string v19, "--"

    .line 96
    .local v19, "startBoundary":Ljava/lang/String;
    new-instance v24, Ljava/net/URL;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v25, v0

    invoke-direct/range {v24 .. v25}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 97
    .local v24, "url":Ljava/net/URL;
    invoke-virtual/range {v24 .. v24}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v25

    check-cast v25, Ljava/net/HttpURLConnection;

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    .line 98
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    const/16 v26, 0x1

    invoke-virtual/range {v25 .. v26}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 99
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    const/16 v26, 0x1

    invoke-virtual/range {v25 .. v26}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 100
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    sget v26, Lcom/lego/android/api/core/CoreSettings;->TIME_OUT_CONNECTION:I

    invoke-virtual/range {v25 .. v26}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 101
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    sget v26, Lcom/lego/android/api/core/CoreSettings;->TIME_OUT_SOCKET:I

    invoke-virtual/range {v25 .. v26}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 102
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    const-string v26, "POST"

    invoke-virtual/range {v25 .. v26}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 103
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    const-string v26, "Content-Type"

    new-instance v27, Ljava/lang/StringBuilder;

    const-string v28, "multipart/form-data; boundary="

    invoke-direct/range {v27 .. v28}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v27

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    invoke-virtual/range {v25 .. v27}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v25

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v26, v0

    invoke-virtual/range {v25 .. v26}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 108
    .local v7, "cookie":Ljava/lang/String;
    if-eqz v7, :cond_0

    .line 109
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    const-string v26, "Cookie"

    move-object/from16 v0, v25

    move-object/from16 v1, v26

    invoke-virtual {v0, v1, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    :cond_0
    new-instance v25, Ljava/io/BufferedOutputStream;

    new-instance v26, Ljava/io/DataOutputStream;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 v27, 0x1000

    invoke-direct/range {v25 .. v27}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 115
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->urlGetVars:Ljava/util/List;

    move-object/from16 v25, v0

    invoke-interface/range {v25 .. v25}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v25

    :goto_0
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v26

    if-nez v26, :cond_c

    .line 124
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->projectFiles:Ljava/util/List;

    move-object/from16 v25, v0

    invoke-interface/range {v25 .. v25}, Ljava/util/List;->size()I

    move-result v25

    move/from16 v0, v25

    if-lt v14, v0, :cond_11

    .line 140
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    new-instance v26, Ljava/lang/StringBuilder;

    const-string v27, "\r\n"

    invoke-direct/range {v26 .. v27}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v26

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    move-object/from16 v0, v26

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "--\r\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->getBytes()[B

    move-result-object v26

    invoke-virtual/range {v25 .. v26}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 142
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedOutputStream;->flush()V

    .line 143
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_1

    .line 144
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedOutputStream;->close()V

    .line 146
    :cond_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v25

    const/16 v26, 0xc8

    move/from16 v0, v25

    move/from16 v1, v26

    if-ne v0, v1, :cond_1c

    .line 147
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v25

    if-eqz v25, :cond_6

    .line 150
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v25

    move/from16 v0, v25

    int-to-long v8, v0

    .line 151
    .local v8, "contentLength":J
    const-wide/16 v26, -0x1

    cmp-long v25, v8, v26

    if-eqz v25, :cond_2

    .line 152
    const/16 v25, 0x1

    invoke-static/range {v25 .. v25}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v25

    move-object/from16 v0, v25

    move-object/from16 v1, v22

    iput-object v0, v1, Lcom/lego/android/api/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    .line 153
    move-object/from16 v0, v22

    iput-wide v8, v0, Lcom/lego/android/api/core/TransportProgress;->totalContentLength:J

    .line 154
    const-wide/16 v26, 0x0

    move-wide/from16 v0, v26

    move-object/from16 v2, v22

    iput-wide v0, v2, Lcom/lego/android/api/core/TransportProgress;->recievedContentLength:J

    .line 158
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v25

    const-string v26, "Set-Cookie"

    invoke-interface/range {v25 .. v26}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    .line 159
    .local v10, "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v10, :cond_3

    .line 160
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v25

    :goto_2
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v26

    if-nez v26, :cond_12

    .line 163
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v25

    invoke-virtual/range {v25 .. v25}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 166
    :cond_3
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 167
    .local v6, "buffer":Ljava/io/ByteArrayOutputStream;
    const-wide/16 v26, -0x1

    cmp-long v25, v8, v26

    if-eqz v25, :cond_4

    .line 168
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    .end local v6    # "buffer":Ljava/io/ByteArrayOutputStream;
    long-to-int v0, v8

    move/from16 v25, v0

    move/from16 v0, v25

    invoke-direct {v6, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 172
    .restart local v6    # "buffer":Ljava/io/ByteArrayOutputStream;
    :cond_4
    const/16 v25, 0x2000

    move/from16 v0, v25

    new-array v0, v0, [B

    move-object/from16 v18, v0

    .line 174
    .local v18, "resultByte":[B
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->isCancelled()Z

    move-result v25

    if-nez v25, :cond_5

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v25

    const/16 v26, 0x0

    move-object/from16 v0, v18

    array-length v0, v0

    move/from16 v27, v0

    move-object/from16 v0, v25

    move-object/from16 v1, v18

    move/from16 v2, v26

    move/from16 v3, v27

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v21

    .local v21, "stream":I
    const/16 v25, -0x1

    move/from16 v0, v21

    move/from16 v1, v25

    if-ne v0, v1, :cond_17

    .line 177
    .end local v21    # "stream":I
    :cond_5
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 178
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v25

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->byteResult:[B

    .line 181
    .end local v6    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "contentLength":J
    .end local v10    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v18    # "resultByte":[B
    :cond_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v25

    invoke-virtual/range {v25 .. v25}, Ljava/io/InputStream;->close()V

    .line 182
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 235
    :goto_4
    :try_start_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_7

    .line 236
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/FileInputStream;->close()V

    .line 237
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 239
    :cond_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_8

    .line 240
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedOutputStream;->close()V

    .line 241
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 243
    :cond_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v25, v0

    if-eqz v25, :cond_9

    .line 244
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 246
    :cond_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    if-eqz v25, :cond_a

    .line 247
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedReader;->close()V

    .line 248
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 250
    :cond_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    if-eqz v25, :cond_b

    .line 251
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_b

    .line 259
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v7    # "cookie":Ljava/lang/String;
    .end local v14    # "i":I
    .end local v19    # "startBoundary":Ljava/lang/String;
    .end local v24    # "url":Ljava/net/URL;
    :cond_b
    :goto_5
    return-object v23

    .line 115
    .restart local v5    # "boundary":Ljava/lang/String;
    .restart local v7    # "cookie":Ljava/lang/String;
    .restart local v19    # "startBoundary":Ljava/lang/String;
    .restart local v24    # "url":Ljava/net/URL;
    :cond_c
    :try_start_2
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lorg/apache/http/NameValuePair;

    .line 116
    .local v16, "nvp":Lorg/apache/http/NameValuePair;
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v26

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "\r\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    .line 117
    const-string v27, "Content-Disposition: form-data; name=\""

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-interface/range {v16 .. v16}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "\"\r\n\r\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    .line 118
    invoke-interface/range {v16 .. v16}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "\r\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    .line 116
    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 120
    .local v4, "bodyElement":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/io/BufferedOutputStream;->write([B)V
    :try_end_2
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto/16 :goto_0

    .line 190
    .end local v4    # "bodyElement":Ljava/lang/String;
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v7    # "cookie":Ljava/lang/String;
    .end local v16    # "nvp":Lorg/apache/http/NameValuePair;
    .end local v19    # "startBoundary":Ljava/lang/String;
    .end local v24    # "url":Ljava/net/URL;
    :catch_0
    move-exception v12

    .line 191
    .local v12, "e":Ljava/net/MalformedURLException;
    :try_start_3
    sget-object v25, Lcom/lego/android/api/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 192
    invoke-virtual {v12}, Ljava/net/MalformedURLException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v25

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 235
    :try_start_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_d

    .line 236
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/FileInputStream;->close()V

    .line 237
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 239
    :cond_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_e

    .line 240
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedOutputStream;->close()V

    .line 241
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 243
    :cond_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v25, v0

    if-eqz v25, :cond_f

    .line 244
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 246
    :cond_f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    if-eqz v25, :cond_10

    .line 247
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedReader;->close()V

    .line 248
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 250
    :cond_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    if-eqz v25, :cond_b

    .line 251
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto/16 :goto_5

    .line 254
    :catch_1
    move-exception v12

    .line 255
    .local v12, "e":Ljava/io/IOException;
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_5

    .line 126
    .end local v12    # "e":Ljava/io/IOException;
    .restart local v5    # "boundary":Ljava/lang/String;
    .restart local v7    # "cookie":Ljava/lang/String;
    .restart local v14    # "i":I
    .restart local v19    # "startBoundary":Ljava/lang/String;
    .restart local v24    # "url":Ljava/net/URL;
    :cond_11
    :try_start_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->projectFiles:Ljava/util/List;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/lego/android/api/core/ProjectFile;

    .line 127
    .local v17, "projectFile":Lcom/lego/android/api/core/ProjectFile;
    new-instance v25, Ljava/lang/StringBuilder;

    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v26

    invoke-direct/range {v25 .. v26}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v25

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    const-string v26, "\r\n"

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    .line 128
    const-string v26, "Content-Disposition: form-data; name=\"images"

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    move-object/from16 v0, v25

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v25

    const-string v26, "\"; filename=\""

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    invoke-virtual/range {v17 .. v17}, Lcom/lego/android/api/core/ProjectFile;->getFilename()Ljava/lang/String;

    move-result-object v26

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    const-string v26, "\"\r\n"

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    .line 129
    const-string v26, "Content-Type:"

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    invoke-virtual/range {v17 .. v17}, Lcom/lego/android/api/core/ProjectFile;->getContenttype()Ljava/lang/String;

    move-result-object v26

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    const-string v26, "\r\n"

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    .line 130
    const-string v26, "\r\n"

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    .line 127
    invoke-virtual/range {v25 .. v25}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    .line 132
    .local v20, "str":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->getBytes()[B

    move-result-object v26

    invoke-virtual/range {v25 .. v26}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 133
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v17 .. v17}, Lcom/lego/android/api/core/ProjectFile;->getFiledata()[B

    move-result-object v26

    invoke-virtual/range {v25 .. v26}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 134
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedOutputStream;->flush()V

    .line 137
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    const-string v26, "\r\n"

    invoke-virtual/range {v26 .. v26}, Ljava/lang/String;->getBytes()[B

    move-result-object v26

    invoke-virtual/range {v25 .. v26}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 124
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_1

    .line 160
    .end local v17    # "projectFile":Lcom/lego/android/api/core/ProjectFile;
    .end local v20    # "str":Ljava/lang/String;
    .restart local v8    # "contentLength":J
    .restart local v10    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_12
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 161
    .local v11, "cookieTemp":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v26

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v27, v0

    move-object/from16 v0, v26

    move-object/from16 v1, v27

    invoke-virtual {v0, v1, v11}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_6
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto/16 :goto_2

    .line 193
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v7    # "cookie":Ljava/lang/String;
    .end local v8    # "contentLength":J
    .end local v10    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "cookieTemp":Ljava/lang/String;
    .end local v14    # "i":I
    .end local v19    # "startBoundary":Ljava/lang/String;
    .end local v24    # "url":Ljava/net/URL;
    :catch_2
    move-exception v12

    .line 194
    .local v12, "e":Ljava/net/SocketTimeoutException;
    :try_start_6
    sget-object v25, Lcom/lego/android/api/core/ConnectionErrors;->SocketTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 195
    invoke-virtual {v12}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v25

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 235
    :try_start_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_13

    .line 236
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/FileInputStream;->close()V

    .line 237
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 239
    :cond_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_14

    .line 240
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedOutputStream;->close()V

    .line 241
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 243
    :cond_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v25, v0

    if-eqz v25, :cond_15

    .line 244
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 246
    :cond_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    if-eqz v25, :cond_16

    .line 247
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedReader;->close()V

    .line 248
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 250
    :cond_16
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    if-eqz v25, :cond_b

    .line 251
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    goto/16 :goto_5

    .line 254
    :catch_3
    move-exception v12

    .line 255
    .local v12, "e":Ljava/io/IOException;
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_5

    .line 175
    .end local v12    # "e":Ljava/io/IOException;
    .restart local v5    # "boundary":Ljava/lang/String;
    .restart local v6    # "buffer":Ljava/io/ByteArrayOutputStream;
    .restart local v7    # "cookie":Ljava/lang/String;
    .restart local v8    # "contentLength":J
    .restart local v10    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v14    # "i":I
    .restart local v18    # "resultByte":[B
    .restart local v19    # "startBoundary":Ljava/lang/String;
    .restart local v21    # "stream":I
    .restart local v24    # "url":Ljava/net/URL;
    :cond_17
    const/16 v25, 0x0

    :try_start_8
    move-object/from16 v0, v18

    move/from16 v1, v25

    move/from16 v2, v21

    invoke-virtual {v6, v0, v1, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_8
    .catch Ljava/net/MalformedURLException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_8 .. :try_end_8} :catch_4
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto/16 :goto_3

    .line 196
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v6    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v7    # "cookie":Ljava/lang/String;
    .end local v8    # "contentLength":J
    .end local v10    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v14    # "i":I
    .end local v18    # "resultByte":[B
    .end local v19    # "startBoundary":Ljava/lang/String;
    .end local v21    # "stream":I
    .end local v24    # "url":Ljava/net/URL;
    :catch_4
    move-exception v12

    .line 197
    .local v12, "e":Lorg/apache/http/conn/ConnectTimeoutException;
    :try_start_9
    sget-object v25, Lcom/lego/android/api/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 198
    invoke-virtual {v12}, Lorg/apache/http/conn/ConnectTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v25

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 235
    :try_start_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_18

    .line 236
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/FileInputStream;->close()V

    .line 237
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 239
    :cond_18
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_19

    .line 240
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedOutputStream;->close()V

    .line 241
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 243
    :cond_19
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v25, v0

    if-eqz v25, :cond_1a

    .line 244
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 246
    :cond_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    if-eqz v25, :cond_1b

    .line 247
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedReader;->close()V

    .line 248
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 250
    :cond_1b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    if-eqz v25, :cond_b

    .line 251
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    goto/16 :goto_5

    .line 254
    :catch_5
    move-exception v12

    .line 255
    .local v12, "e":Ljava/io/IOException;
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_5

    .line 186
    .end local v12    # "e":Ljava/io/IOException;
    .restart local v5    # "boundary":Ljava/lang/String;
    .restart local v7    # "cookie":Ljava/lang/String;
    .restart local v14    # "i":I
    .restart local v19    # "startBoundary":Ljava/lang/String;
    .restart local v24    # "url":Ljava/net/URL;
    :cond_1c
    :try_start_b
    sget-object v25, Lcom/lego/android/api/core/ConnectionErrors;->ResponseError:Lcom/lego/android/api/core/ConnectionErrors;

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 187
    new-instance v25, Ljava/lang/StringBuilder;

    const-string v26, "ResponseCode: "

    invoke-direct/range {v25 .. v26}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v26

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v25

    const-string v26, " - Response Message: "

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v26

    invoke-virtual/range {v25 .. v26}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v25

    invoke-virtual/range {v25 .. v25}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_b
    .catch Ljava/net/MalformedURLException; {:try_start_b .. :try_end_b} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_b .. :try_end_b} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_b .. :try_end_b} :catch_4
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto/16 :goto_4

    .line 199
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v7    # "cookie":Ljava/lang/String;
    .end local v14    # "i":I
    .end local v19    # "startBoundary":Ljava/lang/String;
    .end local v24    # "url":Ljava/net/URL;
    :catch_6
    move-exception v12

    .line 200
    .restart local v12    # "e":Ljava/io/IOException;
    :try_start_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v25

    if-eqz v25, :cond_1d

    .line 202
    new-instance v25, Ljava/io/BufferedReader;

    new-instance v26, Ljava/io/InputStreamReader;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v27, 0x2000

    invoke-direct/range {v25 .. v27}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->errorReader:Ljava/io/BufferedReader;

    .line 204
    new-instance v25, Ljava/lang/StringBuilder;

    invoke-direct/range {v25 .. v25}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 206
    :goto_6
    :try_start_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->errorReader:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_8
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    move-result-object v15

    .local v15, "line":Ljava/lang/String;
    if-nez v15, :cond_22

    .line 221
    :goto_7
    :try_start_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->errorReader:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    if-eqz v25, :cond_1d

    .line 222
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->errorReader:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedReader;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_c
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 228
    .end local v15    # "line":Ljava/lang/String;
    :cond_1d
    :goto_8
    :try_start_f
    sget-object v25, Lcom/lego/android/api/core/ConnectionErrors;->ResponseError:Lcom/lego/android/api/core/ConnectionErrors;

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 229
    invoke-virtual {v12}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v25

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;

    .line 230
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    .line 235
    :try_start_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_1e

    .line 236
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/FileInputStream;->close()V

    .line 237
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 239
    :cond_1e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    if-eqz v25, :cond_1f

    .line 240
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedOutputStream;->close()V

    .line 241
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 243
    :cond_1f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v25, v0

    if-eqz v25, :cond_20

    .line 244
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 246
    :cond_20
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    if-eqz v25, :cond_21

    .line 247
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedReader;->close()V

    .line 248
    const/16 v25, 0x0

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 250
    :cond_21
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    if-eqz v25, :cond_b

    .line 251
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_7

    goto/16 :goto_5

    .line 254
    :catch_7
    move-exception v12

    .line 255
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_5

    .line 207
    .restart local v15    # "line":Ljava/lang/String;
    :cond_22
    :try_start_11
    invoke-virtual/range {p0 .. p0}, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->isCancelled()Z

    move-result v25

    if-eqz v25, :cond_24

    .line 208
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    if-eqz v25, :cond_23

    .line 209
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 211
    :cond_23
    new-instance v25, Ljava/lang/StringBuilder;

    invoke-direct/range {v25 .. v25}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_8
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    goto/16 :goto_7

    .line 216
    .end local v15    # "line":Ljava/lang/String;
    :catch_8
    move-exception v13

    .line 217
    .local v13, "e1":Ljava/io/IOException;
    :try_start_12
    sget-object v25, Lcom/lego/android/api/core/ConnectionErrors;->ResponseError:Lcom/lego/android/api/core/ConnectionErrors;

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 218
    invoke-virtual {v13}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v25

    move-object/from16 v0, v25

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 221
    :try_start_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->errorReader:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    if-eqz v25, :cond_1d

    .line 222
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->errorReader:Ljava/io/BufferedReader;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedReader;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_9
    .catchall {:try_start_13 .. :try_end_13} :catchall_1

    goto/16 :goto_8

    .line 223
    :catch_9
    move-exception v25

    goto/16 :goto_8

    .line 214
    .end local v13    # "e1":Ljava/io/IOException;
    .restart local v15    # "line":Ljava/lang/String;
    :cond_24
    :try_start_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_8
    .catchall {:try_start_14 .. :try_end_14} :catchall_0

    goto/16 :goto_6

    .line 219
    .end local v15    # "line":Ljava/lang/String;
    :catchall_0
    move-exception v25

    .line 221
    :try_start_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->errorReader:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    if-eqz v26, :cond_25

    .line 222
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->errorReader:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedReader;->close()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_d
    .catchall {:try_start_15 .. :try_end_15} :catchall_1

    .line 226
    :cond_25
    :goto_9
    :try_start_16
    throw v25
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_1

    .line 231
    .end local v12    # "e":Ljava/io/IOException;
    :catchall_1
    move-exception v25

    .line 235
    :try_start_17
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_26

    .line 236
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/FileInputStream;->close()V

    .line 237
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 239
    :cond_26
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_27

    .line 240
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedOutputStream;->close()V

    .line 241
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 243
    :cond_27
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v26, v0

    if-eqz v26, :cond_28

    .line 244
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 246
    :cond_28
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    if-eqz v26, :cond_29

    .line 247
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedReader;->close()V

    .line 248
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 250
    :cond_29
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    if-eqz v26, :cond_2a

    .line 251
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_a

    .line 258
    :cond_2a
    :goto_a
    throw v25

    .line 254
    :catch_a
    move-exception v12

    .line 255
    .restart local v12    # "e":Ljava/io/IOException;
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_a

    .line 254
    .end local v12    # "e":Ljava/io/IOException;
    .restart local v5    # "boundary":Ljava/lang/String;
    .restart local v7    # "cookie":Ljava/lang/String;
    .restart local v14    # "i":I
    .restart local v19    # "startBoundary":Ljava/lang/String;
    .restart local v24    # "url":Ljava/net/URL;
    :catch_b
    move-exception v12

    .line 255
    .restart local v12    # "e":Ljava/io/IOException;
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_5

    .line 223
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v7    # "cookie":Ljava/lang/String;
    .end local v14    # "i":I
    .end local v19    # "startBoundary":Ljava/lang/String;
    .end local v24    # "url":Ljava/net/URL;
    .restart local v15    # "line":Ljava/lang/String;
    :catch_c
    move-exception v25

    goto/16 :goto_8

    .end local v15    # "line":Ljava/lang/String;
    :catch_d
    move-exception v26

    goto :goto_9
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->doInBackground([Ljava/lang/String;)Lcom/lego/android/api/core/TransportResult;

    move-result-object v0

    return-object v0
.end method

.method protected onCancelled()V
    .locals 1

    .prologue
    .line 309
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    .line 310
    iget-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    if-eqz v0, :cond_0

    .line 311
    iget-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    invoke-interface {v0}, Lcom/lego/android/api/core/IAsyncCaller;->notifyCallerOnRequestCancelled()V

    .line 312
    :cond_0
    return-void
.end method

.method protected onPostExecute(Lcom/lego/android/api/core/TransportResult;)V
    .locals 6
    .param p1, "result"    # Lcom/lego/android/api/core/TransportResult;

    .prologue
    .line 266
    iget-object v3, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    if-eqz v3, :cond_0

    .line 268
    iget-object v3, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    const-string v4, "set-cookie"

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 270
    .local v0, "cookies":Ljava/lang/String;
    iget-object v3, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 271
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    .line 274
    iget-object v3, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->ctx:Landroid/content/Context;

    const-string v4, "COOKIES"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 275
    .local v2, "sharedpreferences":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 277
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v3, "LEGOIDCookies"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 278
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 281
    iget-object v3, p1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    if-eqz v3, :cond_1

    .line 282
    iget-object v3, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    iget-object v4, p1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    iget-object v5, p1, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;

    invoke-interface {v3, v4, v5}, Lcom/lego/android/api/core/IAsyncCaller;->notifyCallerOnConnectionFailure(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V

    .line 288
    .end local v0    # "cookies":Ljava/lang/String;
    .end local v1    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v2    # "sharedpreferences":Landroid/content/SharedPreferences;
    :cond_0
    :goto_0
    return-void

    .line 285
    .restart local v0    # "cookies":Ljava/lang/String;
    .restart local v1    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local v2    # "sharedpreferences":Landroid/content/SharedPreferences;
    :cond_1
    iget-object v3, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    iget-object v4, p1, Lcom/lego/android/api/core/TransportResult;->byteResult:[B

    invoke-interface {v3, v4}, Lcom/lego/android/api/core/IAsyncCaller;->notifyCallerOnPostExecute([B)V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Lcom/lego/android/api/core/TransportResult;

    invoke-virtual {p0, p1}, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->onPostExecute(Lcom/lego/android/api/core/TransportResult;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Lcom/lego/android/api/core/TransportProgress;)V
    .locals 7
    .param p1, "values"    # [Lcom/lego/android/api/core/TransportProgress;

    .prologue
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    .line 292
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 294
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    instance-of v2, v2, Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;

    if-eqz v2, :cond_0

    .line 295
    iget-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    check-cast v1, Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;

    .line 297
    .local v1, "r":Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;
    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/api/core/TransportProgress;->recievedContentLength:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/api/core/TransportProgress;->totalContentLength:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 298
    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/api/core/TransportProgress;->recievedContentLength:J

    long-to-double v2, v2

    aget-object v4, p1, v6

    iget-wide v4, v4, Lcom/lego/android/api/core/TransportProgress;->totalContentLength:J

    long-to-double v4, v4

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    mul-double/2addr v2, v4

    double-to-int v0, v2

    .line 299
    .local v0, "percentage":I
    aget-object v2, p1, v6

    iget-object v2, v2, Lcom/lego/android/api/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    invoke-interface {v1, v2, v0}, Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;->notifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V

    .line 305
    .end local v0    # "percentage":I
    .end local v1    # "r":Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;
    :cond_0
    return-void
.end method

.method protected bridge varargs synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, [Lcom/lego/android/api/core/TransportProgress;

    invoke-virtual {p0, p1}, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->onProgressUpdate([Lcom/lego/android/api/core/TransportProgress;)V

    return-void
.end method

.class public Lcom/lego/android/api/core/LegoHTTPPostHandler;
.super Landroid/os/AsyncTask;
.source "LegoHTTPPostHandler.java"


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

.field private contentType:Ljava/lang/String;

.field private ctx:Landroid/content/Context;

.field private httpURLConnection:Ljava/net/HttpURLConnection;

.field private inStream:Ljava/io/InputStream;

.field private reader:Ljava/io/BufferedReader;

.field private req:Lcom/lego/android/api/core/IAsyncCaller;

.field private requestUrl:Ljava/lang/String;

.field private urlPostVars:Ljava/util/List;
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
.method public constructor <init>(Lcom/lego/android/api/core/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V
    .locals 2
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
            ">;)V"
        }
    .end annotation

    .prologue
    .local p4, "postVars":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    const/4 v1, 0x0

    .line 40
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 30
    iput-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    .line 31
    iput-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->requestUrl:Ljava/lang/String;

    .line 32
    iput-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->urlPostVars:Ljava/util/List;

    .line 41
    iput-object p2, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->ctx:Landroid/content/Context;

    .line 42
    iput-object p1, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    .line 43
    iput-object p3, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->requestUrl:Ljava/lang/String;

    .line 44
    iput-object p4, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->urlPostVars:Ljava/util/List;

    .line 45
    const-string v1, ""

    iput-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->contentType:Ljava/lang/String;

    .line 47
    invoke-static {}, Landroid/net/http/HttpResponseCache;->getInstalled()Landroid/net/http/HttpResponseCache;

    move-result-object v1

    if-nez v1, :cond_0

    .line 49
    new-instance v0, Lcom/lego/android/api/core/CacheUtil;

    invoke-direct {v0}, Lcom/lego/android/api/core/CacheUtil;-><init>()V

    .line 50
    .local v0, "cacheUtil":Lcom/lego/android/api/core/CacheUtil;
    iget-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/lego/android/api/core/CacheUtil;->setupCache(Landroid/content/Context;)V

    .line 52
    .end local v0    # "cacheUtil":Lcom/lego/android/api/core/CacheUtil;
    :cond_0
    return-void
.end method

.method private getQuery(Ljava/util/List;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .prologue
    .line 56
    .local p1, "params":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 57
    .local v2, "result":Ljava/lang/StringBuilder;
    const/4 v0, 0x1

    .line 59
    .local v0, "first":Z
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_0

    .line 70
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 59
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/http/NameValuePair;

    .line 61
    .local v1, "pair":Lorg/apache/http/NameValuePair;
    if-eqz v0, :cond_1

    .line 62
    const/4 v0, 0x0

    .line 66
    :goto_1
    invoke-interface {v1}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-static {v4, v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    const-string v4, "="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    invoke-interface {v1}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-static {v4, v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 64
    :cond_1
    const-string v4, "&"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1
.end method


# virtual methods
.method public SetContentType(Ljava/lang/String;)V
    .locals 0
    .param p1, "contentType"    # Ljava/lang/String;

    .prologue
    .line 75
    iput-object p1, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->contentType:Ljava/lang/String;

    .line 76
    return-void
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Lcom/lego/android/api/core/TransportResult;
    .locals 18
    .param p1, "params"    # [Ljava/lang/String;

    .prologue
    .line 80
    new-instance v13, Lcom/lego/android/api/core/TransportResult;

    invoke-direct {v13}, Lcom/lego/android/api/core/TransportResult;-><init>()V

    .line 81
    .local v13, "transportResult":Lcom/lego/android/api/core/TransportResult;
    new-instance v12, Lcom/lego/android/api/core/TransportProgress;

    invoke-direct {v12}, Lcom/lego/android/api/core/TransportProgress;-><init>()V

    .line 83
    .local v12, "transportProgress":Lcom/lego/android/api/core/TransportProgress;
    :try_start_0
    new-instance v14, Ljava/net/URL;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->requestUrl:Ljava/lang/String;

    invoke-direct {v14, v15}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 85
    .local v14, "urlPathNew":Ljava/net/URL;
    invoke-virtual {v14}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v15

    check-cast v15, Ljava/net/HttpURLConnection;

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    .line 86
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    sget v16, Lcom/lego/android/api/core/CoreSettings;->TIME_OUT_SOCKET:I

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 87
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    sget v16, Lcom/lego/android/api/core/CoreSettings;->TIME_OUT_CONNECTION:I

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 88
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "POST"

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 89
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const/16 v16, 0x1

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 90
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const/16 v16, 0x1

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 93
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 95
    .local v3, "cookie":Ljava/lang/String;
    if-eqz v3, :cond_0

    .line 96
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "Cookie"

    move-object/from16 v0, v16

    invoke-virtual {v15, v0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    :cond_0
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->contentType:Ljava/lang/String;

    const-string v16, ""

    move-object/from16 v0, v16

    if-eq v15, v0, :cond_1

    .line 100
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "Content-Type"

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->contentType:Ljava/lang/String;

    move-object/from16 v17, v0

    invoke-virtual/range {v15 .. v17}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    :cond_1
    new-instance v9, Ljava/io/OutputStreamWriter;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v15

    invoke-direct {v9, v15}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 104
    .local v9, "os":Ljava/io/OutputStreamWriter;
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->urlPostVars:Ljava/util/List;

    move-object/from16 v0, p0

    invoke-direct {v0, v15}, Lcom/lego/android/api/core/LegoHTTPPostHandler;->getQuery(Ljava/util/List;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 105
    invoke-virtual {v9}, Ljava/io/OutputStreamWriter;->flush()V

    .line 107
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v15

    const/16 v16, 0xc8

    move/from16 v0, v16

    if-ne v15, v0, :cond_7

    .line 109
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v15

    if-eqz v15, :cond_6

    .line 112
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v15

    int-to-long v4, v15

    .line 113
    .local v4, "contentLength":J
    const-wide/16 v16, -0x1

    cmp-long v15, v4, v16

    if-eqz v15, :cond_2

    .line 114
    const/4 v15, 0x1

    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    iput-object v15, v12, Lcom/lego/android/api/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    .line 115
    iput-wide v4, v12, Lcom/lego/android/api/core/TransportProgress;->totalContentLength:J

    .line 116
    const-wide/16 v16, 0x0

    move-wide/from16 v0, v16

    iput-wide v0, v12, Lcom/lego/android/api/core/TransportProgress;->recievedContentLength:J

    .line 121
    :cond_2
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v15

    const-string v16, "Set-Cookie"

    invoke-interface/range {v15 .. v16}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 122
    .local v6, "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v6, :cond_3

    .line 123
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_0
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-nez v16, :cond_c

    .line 126
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v15

    invoke-virtual {v15}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 129
    :cond_3
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 130
    .local v2, "buffer":Ljava/io/ByteArrayOutputStream;
    const-wide/16 v16, -0x1

    cmp-long v15, v4, v16

    if-eqz v15, :cond_4

    .line 131
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    .end local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    long-to-int v15, v4

    invoke-direct {v2, v15}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 135
    .restart local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    :cond_4
    const/16 v15, 0x2000

    new-array v10, v15, [B

    .line 137
    .local v10, "resultByte":[B
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/lego/android/api/core/LegoHTTPPostHandler;->isCancelled()Z

    move-result v15

    if-nez v15, :cond_5

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v15

    const/16 v16, 0x0

    array-length v0, v10

    move/from16 v17, v0

    move/from16 v0, v16

    move/from16 v1, v17

    invoke-virtual {v15, v10, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v11

    .local v11, "stream":I
    const/4 v15, -0x1

    if-ne v11, v15, :cond_10

    .line 141
    .end local v11    # "stream":I
    :cond_5
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 142
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/api/core/TransportResult;->byteResult:[B

    .line 145
    .end local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v4    # "contentLength":J
    .end local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "resultByte":[B
    :cond_6
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "set-cookie"

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/api/core/TransportResult;->cookies:Ljava/lang/String;

    .line 147
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 148
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 171
    :cond_7
    :try_start_1
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_8

    .line 172
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 173
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    .line 175
    :cond_8
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    if-eqz v15, :cond_9

    .line 176
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 177
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    .line 180
    :cond_9
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_a

    .line 181
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    .line 183
    :cond_a
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_b

    .line 184
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_9

    .line 192
    .end local v3    # "cookie":Ljava/lang/String;
    .end local v9    # "os":Ljava/io/OutputStreamWriter;
    .end local v14    # "urlPathNew":Ljava/net/URL;
    :cond_b
    :goto_2
    return-object v13

    .line 123
    .restart local v3    # "cookie":Ljava/lang/String;
    .restart local v4    # "contentLength":J
    .restart local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v9    # "os":Ljava/io/OutputStreamWriter;
    .restart local v14    # "urlPathNew":Ljava/net/URL;
    :cond_c
    :try_start_2
    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 124
    .local v7, "cookieTemp":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v16

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v17, v0

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    invoke-virtual {v0, v1, v7}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_0

    .line 151
    .end local v3    # "cookie":Ljava/lang/String;
    .end local v4    # "contentLength":J
    .end local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "cookieTemp":Ljava/lang/String;
    .end local v9    # "os":Ljava/io/OutputStreamWriter;
    .end local v14    # "urlPathNew":Ljava/net/URL;
    :catch_0
    move-exception v8

    .line 152
    .local v8, "e":Ljava/net/MalformedURLException;
    :try_start_3
    sget-object v15, Lcom/lego/android/api/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 153
    const-string v15, "requested url malformed!"

    iput-object v15, v13, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;

    .line 155
    invoke-virtual {v8}, Ljava/net/MalformedURLException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 171
    :try_start_4
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_d

    .line 172
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 173
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    .line 175
    :cond_d
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    if-eqz v15, :cond_e

    .line 176
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 177
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    .line 180
    :cond_e
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_f

    .line 181
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    .line 183
    :cond_f
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_b

    .line 184
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_2

    .line 188
    :catch_1
    move-exception v8

    .line 189
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 138
    .end local v8    # "e":Ljava/io/IOException;
    .restart local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "cookie":Ljava/lang/String;
    .restart local v4    # "contentLength":J
    .restart local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v9    # "os":Ljava/io/OutputStreamWriter;
    .restart local v10    # "resultByte":[B
    .restart local v11    # "stream":I
    .restart local v14    # "urlPathNew":Ljava/net/URL;
    :cond_10
    const/4 v15, 0x0

    :try_start_5
    invoke-virtual {v2, v10, v15, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_5
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_6
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_1

    .line 156
    .end local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "cookie":Ljava/lang/String;
    .end local v4    # "contentLength":J
    .end local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v9    # "os":Ljava/io/OutputStreamWriter;
    .end local v10    # "resultByte":[B
    .end local v11    # "stream":I
    .end local v14    # "urlPathNew":Ljava/net/URL;
    :catch_2
    move-exception v8

    .line 157
    .local v8, "e":Ljava/net/SocketTimeoutException;
    :try_start_6
    sget-object v15, Lcom/lego/android/api/core/ConnectionErrors;->SocketTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 158
    invoke-virtual {v8}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 171
    :try_start_7
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_11

    .line 172
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 173
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    .line 175
    :cond_11
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    if-eqz v15, :cond_12

    .line 176
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 177
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    .line 180
    :cond_12
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_13

    .line 181
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    .line 183
    :cond_13
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_b

    .line 184
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    goto/16 :goto_2

    .line 188
    :catch_3
    move-exception v8

    .line 189
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    .line 160
    .end local v8    # "e":Ljava/io/IOException;
    :catch_4
    move-exception v8

    .line 161
    .local v8, "e":Lorg/apache/http/conn/ConnectTimeoutException;
    :try_start_8
    sget-object v15, Lcom/lego/android/api/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 162
    invoke-virtual {v8}, Lorg/apache/http/conn/ConnectTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 171
    :try_start_9
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_14

    .line 172
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 173
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    .line 175
    :cond_14
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    if-eqz v15, :cond_15

    .line 176
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 177
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    .line 180
    :cond_15
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_16

    .line 181
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    .line 183
    :cond_16
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_b

    .line 184
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_5

    goto/16 :goto_2

    .line 188
    :catch_5
    move-exception v8

    .line 189
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    .line 165
    .end local v8    # "e":Ljava/io/IOException;
    :catch_6
    move-exception v8

    .line 166
    .restart local v8    # "e":Ljava/io/IOException;
    :try_start_a
    sget-object v15, Lcom/lego/android/api/core/ConnectionErrors;->ResponseError:Lcom/lego/android/api/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 167
    invoke-virtual {v8}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 171
    :try_start_b
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_17

    .line 172
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 173
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    .line 175
    :cond_17
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    if-eqz v15, :cond_18

    .line 176
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 177
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    .line 180
    :cond_18
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_19

    .line 181
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    .line 183
    :cond_19
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_b

    .line 184
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_7

    goto/16 :goto_2

    .line 188
    :catch_7
    move-exception v8

    .line 189
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    .line 168
    .end local v8    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v15

    .line 171
    :try_start_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    move-object/from16 v16, v0

    if-eqz v16, :cond_1a

    .line 172
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedReader;->close()V

    .line 173
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostHandler;->reader:Ljava/io/BufferedReader;

    .line 175
    :cond_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    move-object/from16 v16, v0

    if-eqz v16, :cond_1b

    .line 176
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V

    .line 177
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostHandler;->inStream:Ljava/io/InputStream;

    .line 180
    :cond_1b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v16, v0

    if-eqz v16, :cond_1c

    .line 181
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostHandler;->builder:Ljava/lang/StringBuilder;

    .line 183
    :cond_1c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    move-object/from16 v16, v0

    if-eqz v16, :cond_1d

    .line 184
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/core/LegoHTTPPostHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_8

    .line 191
    :cond_1d
    :goto_3
    throw v15

    .line 188
    :catch_8
    move-exception v8

    .line 189
    .restart local v8    # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 188
    .end local v8    # "e":Ljava/io/IOException;
    .restart local v3    # "cookie":Ljava/lang/String;
    .restart local v9    # "os":Ljava/io/OutputStreamWriter;
    .restart local v14    # "urlPathNew":Ljava/net/URL;
    :catch_9
    move-exception v8

    .line 189
    .restart local v8    # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lego/android/api/core/LegoHTTPPostHandler;->doInBackground([Ljava/lang/String;)Lcom/lego/android/api/core/TransportResult;

    move-result-object v0

    return-object v0
.end method

.method protected onCancelled()V
    .locals 1

    .prologue
    .line 197
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    .line 198
    iget-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    invoke-interface {v0}, Lcom/lego/android/api/core/IAsyncCaller;->notifyCallerOnRequestCancelled()V

    .line 200
    :cond_0
    return-void
.end method

.method protected onPostExecute(Lcom/lego/android/api/core/TransportResult;)V
    .locals 5
    .param p1, "result"    # Lcom/lego/android/api/core/TransportResult;

    .prologue
    .line 221
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    if-eqz v2, :cond_0

    .line 227
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->ctx:Landroid/content/Context;

    const-string v3, "COOKIES"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 228
    .local v1, "sharedpreferences":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 230
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "LEGOIDCookies"

    iget-object v3, p1, Lcom/lego/android/api/core/TransportResult;->cookies:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 231
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 234
    iget-object v2, p1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    if-eqz v2, :cond_1

    .line 235
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    iget-object v3, p1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    iget-object v4, p1, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Lcom/lego/android/api/core/IAsyncCaller;->notifyCallerOnConnectionFailure(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V

    .line 241
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v1    # "sharedpreferences":Landroid/content/SharedPreferences;
    :cond_0
    :goto_0
    return-void

    .line 238
    .restart local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local v1    # "sharedpreferences":Landroid/content/SharedPreferences;
    :cond_1
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    iget-object v3, p1, Lcom/lego/android/api/core/TransportResult;->byteResult:[B

    invoke-interface {v2, v3}, Lcom/lego/android/api/core/IAsyncCaller;->notifyCallerOnPostExecute([B)V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Lcom/lego/android/api/core/TransportResult;

    invoke-virtual {p0, p1}, Lcom/lego/android/api/core/LegoHTTPPostHandler;->onPostExecute(Lcom/lego/android/api/core/TransportResult;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Lcom/lego/android/api/core/TransportProgress;)V
    .locals 7
    .param p1, "values"    # [Lcom/lego/android/api/core/TransportProgress;

    .prologue
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    .line 204
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 206
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    instance-of v2, v2, Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;

    if-eqz v2, :cond_0

    .line 207
    iget-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    check-cast v1, Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;

    .line 209
    .local v1, "r":Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;
    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/api/core/TransportProgress;->recievedContentLength:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/api/core/TransportProgress;->totalContentLength:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 210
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

    .line 211
    .local v0, "percentage":I
    aget-object v2, p1, v6

    iget-object v2, v2, Lcom/lego/android/api/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    invoke-interface {v1, v2, v0}, Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;->notifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V

    .line 217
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

    invoke-virtual {p0, p1}, Lcom/lego/android/api/core/LegoHTTPPostHandler;->onProgressUpdate([Lcom/lego/android/api/core/TransportProgress;)V

    return-void
.end method

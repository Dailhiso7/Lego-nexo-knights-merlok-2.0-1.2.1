.class public Lcom/lego/android/sdk/core/LegoHTTPGetHandler;
.super Landroid/os/AsyncTask;
.source "LegoHTTPGetHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Lcom/lego/android/sdk/core/TransportProgress;",
        "Lcom/lego/android/sdk/core/TransportResult;",
        ">;"
    }
.end annotation


# instance fields
.field private builder:Ljava/lang/StringBuilder;

.field private contentType:Ljava/lang/String;

.field private ctx:Landroid/content/Context;

.field private httpURLConnection:Ljava/net/HttpURLConnection;

.field private reader:Ljava/io/BufferedReader;

.field private req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

.field private requestUrl:Ljava/lang/String;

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
.method public constructor <init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .param p1, "request"    # Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p4, "getVars":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    const/4 v1, 0x0

    .line 37
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 27
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    .line 28
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    .line 29
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->urlGetVars:Ljava/util/List;

    .line 38
    iput-object p1, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    .line 39
    iput-object p3, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    .line 40
    iput-object p4, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->urlGetVars:Ljava/util/List;

    .line 41
    const-string v1, ""

    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->contentType:Ljava/lang/String;

    .line 42
    iput-object p2, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->ctx:Landroid/content/Context;

    .line 44
    invoke-static {}, Landroid/net/http/HttpResponseCache;->getInstalled()Landroid/net/http/HttpResponseCache;

    move-result-object v1

    if-nez v1, :cond_0

    .line 46
    new-instance v0, Lcom/lego/android/sdk/core/CacheUtil;

    invoke-direct {v0}, Lcom/lego/android/sdk/core/CacheUtil;-><init>()V

    .line 47
    .local v0, "cacheUtil":Lcom/lego/android/sdk/core/CacheUtil;
    invoke-virtual {v0, p2}, Lcom/lego/android/sdk/core/CacheUtil;->setupCache(Landroid/content/Context;)V

    .line 49
    .end local v0    # "cacheUtil":Lcom/lego/android/sdk/core/CacheUtil;
    :cond_0
    return-void
.end method


# virtual methods
.method public SetContentType(Ljava/lang/String;)V
    .locals 0
    .param p1, "contentType"    # Ljava/lang/String;

    .prologue
    .line 53
    iput-object p1, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->contentType:Ljava/lang/String;

    .line 54
    return-void
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Lcom/lego/android/sdk/core/TransportResult;
    .locals 20
    .param p1, "params"    # [Ljava/lang/String;

    .prologue
    .line 59
    new-instance v13, Lcom/lego/android/sdk/core/TransportResult;

    invoke-direct {v13}, Lcom/lego/android/sdk/core/TransportResult;-><init>()V

    .line 60
    .local v13, "transportResult":Lcom/lego/android/sdk/core/TransportResult;
    new-instance v12, Lcom/lego/android/sdk/core/TransportProgress;

    invoke-direct {v12}, Lcom/lego/android/sdk/core/TransportProgress;-><init>()V

    .line 61
    .local v12, "transportProgress":Lcom/lego/android/sdk/core/TransportProgress;
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->urlGetVars:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    if-lez v15, :cond_0

    .line 63
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    const-string v16, "?"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_7

    .line 64
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, "?"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    .line 69
    :goto_0
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->urlGetVars:Ljava/util/List;

    move-object/from16 v16, v0

    const-string v17, "UTF-8"

    invoke-static/range {v16 .. v17}, Lorg/apache/http/client/utils/URLEncodedUtils;->format(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    .line 73
    :cond_0
    :try_start_0
    new-instance v14, Ljava/net/URL;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    invoke-direct {v14, v15}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 75
    .local v14, "urlPathNew":Ljava/net/URL;
    invoke-virtual {v14}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v15

    check-cast v15, Ljava/net/HttpURLConnection;

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    .line 76
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    sget v16, Lcom/lego/android/sdk/core/CoreSettings;->TIME_OUT_SOCKET:I

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 77
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    sget v16, Lcom/lego/android/sdk/core/CoreSettings;->TIME_OUT_CONNECTION:I

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 80
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->ctx:Landroid/content/Context;

    invoke-static {v15}, Lcom/lego/android/sdk/core/CoreHelper;->helperGetHeaderString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    .line 81
    .local v9, "headerString":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "X-LEGO-LEGOID-SDK"

    move-object/from16 v0, v16

    invoke-virtual {v15, v0, v9}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 86
    .local v3, "cookie":Ljava/lang/String;
    if-eqz v3, :cond_1

    .line 87
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "Cookie"

    move-object/from16 v0, v16

    invoke-virtual {v15, v0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    :cond_1
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "GET"

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 91
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->contentType:Ljava/lang/String;

    const-string v16, ""

    invoke-virtual/range {v15 .. v16}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_2

    .line 92
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "Content-Type"

    const-string v17, "application/json"

    invoke-virtual/range {v15 .. v17}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    :cond_2
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->connect()V

    .line 96
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v15

    const/16 v16, 0xc8

    move/from16 v0, v16

    if-ne v15, v0, :cond_11

    .line 98
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v15

    int-to-long v4, v15

    .line 99
    .local v4, "contentLength":J
    const-wide/16 v16, -0x1

    cmp-long v15, v4, v16

    if-eqz v15, :cond_3

    .line 100
    const/4 v15, 0x1

    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    iput-object v15, v12, Lcom/lego/android/sdk/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    .line 101
    iput-wide v4, v12, Lcom/lego/android/sdk/core/TransportProgress;->totalContentLength:J

    .line 102
    const-wide/16 v16, 0x0

    move-wide/from16 v0, v16

    iput-wide v0, v12, Lcom/lego/android/sdk/core/TransportProgress;->recievedContentLength:J

    .line 105
    :cond_3
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v15

    if-eqz v15, :cond_e

    .line 108
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v15

    const-string v16, "Set-Cookie"

    invoke-interface/range {v15 .. v16}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 109
    .local v6, "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v6, :cond_9

    .line 110
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_1
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 111
    .local v7, "cookieTemp":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v16

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v17, v0

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    invoke-virtual {v0, v1, v7}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 145
    .end local v3    # "cookie":Ljava/lang/String;
    .end local v4    # "contentLength":J
    .end local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "cookieTemp":Ljava/lang/String;
    .end local v9    # "headerString":Ljava/lang/String;
    .end local v14    # "urlPathNew":Ljava/net/URL;
    :catch_0
    move-exception v8

    .line 146
    .local v8, "e":Ljava/net/MalformedURLException;
    :try_start_1
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 147
    const-string v15, "requested url malformed!"

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;

    .line 149
    invoke-virtual {v8}, Ljava/net/MalformedURLException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 167
    :try_start_2
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_4

    .line 168
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 169
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    .line 171
    :cond_4
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_5

    .line 172
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    .line 174
    :cond_5
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 175
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6

    .line 183
    .end local v8    # "e":Ljava/net/MalformedURLException;
    :cond_6
    :goto_2
    return-object v13

    .line 66
    :cond_7
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, "&"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->requestUrl:Ljava/lang/String;

    goto/16 :goto_0

    .line 113
    .restart local v3    # "cookie":Ljava/lang/String;
    .restart local v4    # "contentLength":J
    .restart local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v9    # "headerString":Ljava/lang/String;
    .restart local v14    # "urlPathNew":Ljava/net/URL;
    :cond_8
    :try_start_3
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v15

    invoke-virtual {v15}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 115
    :cond_9
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 116
    .local v2, "buffer":Ljava/io/ByteArrayOutputStream;
    const-wide/16 v16, -0x1

    cmp-long v15, v4, v16

    if-eqz v15, :cond_a

    .line 117
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    .end local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    long-to-int v15, v4

    invoke-direct {v2, v15}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 122
    .restart local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    :cond_a
    const/16 v15, 0x2000

    new-array v10, v15, [B

    .line 124
    .local v10, "resultByte":[B
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->isCancelled()Z

    move-result v15

    if-nez v15, :cond_d

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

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

    if-eq v11, v15, :cond_d

    .line 125
    const/4 v15, 0x0

    invoke-virtual {v2, v10, v15, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 126
    iget-wide v0, v12, Lcom/lego/android/sdk/core/TransportProgress;->recievedContentLength:J

    move-wide/from16 v16, v0

    int-to-long v0, v11

    move-wide/from16 v18, v0

    add-long v16, v16, v18

    move-wide/from16 v0, v16

    iput-wide v0, v12, Lcom/lego/android/sdk/core/TransportProgress;->recievedContentLength:J

    .line 127
    const/4 v15, 0x1

    new-array v15, v15, [Lcom/lego/android/sdk/core/TransportProgress;

    const/16 v16, 0x0

    aput-object v12, v15, v16

    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->publishProgress([Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_9
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    .line 150
    .end local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "cookie":Ljava/lang/String;
    .end local v4    # "contentLength":J
    .end local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v9    # "headerString":Ljava/lang/String;
    .end local v10    # "resultByte":[B
    .end local v11    # "stream":I
    .end local v14    # "urlPathNew":Ljava/net/URL;
    :catch_1
    move-exception v8

    .line 151
    .local v8, "e":Lorg/apache/http/client/ClientProtocolException;
    :try_start_4
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 152
    invoke-virtual {v8}, Lorg/apache/http/client/ClientProtocolException;->getMessage()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 167
    :try_start_5
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_b

    .line 168
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 169
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    .line 171
    :cond_b
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_c

    .line 172
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    .line 174
    :cond_c
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 175
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto/16 :goto_2

    .line 178
    :catch_2
    move-exception v8

    .line 180
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    .line 130
    .end local v8    # "e":Ljava/io/IOException;
    .restart local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "cookie":Ljava/lang/String;
    .restart local v4    # "contentLength":J
    .restart local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v9    # "headerString":Ljava/lang/String;
    .restart local v10    # "resultByte":[B
    .restart local v14    # "urlPathNew":Ljava/net/URL;
    :cond_d
    :try_start_6
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 131
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->byteResult:[B

    .line 133
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 136
    .end local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "resultByte":[B
    :cond_e
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "set-cookie"

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->cookies:Ljava/lang/String;

    .line 138
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_4
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_6 .. :try_end_6} :catch_7
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_9
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 167
    .end local v4    # "contentLength":J
    :goto_4
    :try_start_7
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_f

    .line 168
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 169
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    .line 171
    :cond_f
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_10

    .line 172
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    .line 174
    :cond_10
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 175
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    goto/16 :goto_2

    .line 178
    :catch_3
    move-exception v8

    .line 180
    .restart local v8    # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    .line 141
    .end local v8    # "e":Ljava/io/IOException;
    :cond_11
    :try_start_8
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 142
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "ResponseCode: "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, " - Response Message: "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_8
    .catch Ljava/net/MalformedURLException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_8 .. :try_end_8} :catch_4
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_8 .. :try_end_8} :catch_7
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_9
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_4

    .line 153
    .end local v3    # "cookie":Ljava/lang/String;
    .end local v9    # "headerString":Ljava/lang/String;
    .end local v14    # "urlPathNew":Ljava/net/URL;
    :catch_4
    move-exception v8

    .line 154
    .local v8, "e":Ljava/net/SocketTimeoutException;
    :try_start_9
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->SocketTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 155
    invoke-virtual {v8}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 167
    :try_start_a
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_12

    .line 168
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 169
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    .line 171
    :cond_12
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_13

    .line 172
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    .line 174
    :cond_13
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 175
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    goto/16 :goto_2

    .line 178
    :catch_5
    move-exception v8

    .line 180
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    .line 178
    .local v8, "e":Ljava/net/MalformedURLException;
    :catch_6
    move-exception v8

    .line 180
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    .line 157
    .end local v8    # "e":Ljava/io/IOException;
    :catch_7
    move-exception v8

    .line 158
    .local v8, "e":Lorg/apache/http/conn/ConnectTimeoutException;
    :try_start_b
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 159
    invoke-virtual {v8}, Lorg/apache/http/conn/ConnectTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 167
    :try_start_c
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_14

    .line 168
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 169
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    .line 171
    :cond_14
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_15

    .line 172
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    .line 174
    :cond_15
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 175
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_8

    goto/16 :goto_2

    .line 178
    :catch_8
    move-exception v8

    .line 180
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    .line 161
    .end local v8    # "e":Ljava/io/IOException;
    :catch_9
    move-exception v8

    .line 162
    .restart local v8    # "e":Ljava/io/IOException;
    :try_start_d
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 163
    invoke-virtual {v8}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 167
    :try_start_e
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_16

    .line 168
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 169
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    .line 171
    :cond_16
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_17

    .line 172
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    .line 174
    :cond_17
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 175
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_a

    goto/16 :goto_2

    .line 178
    :catch_a
    move-exception v8

    .line 180
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    .line 166
    .end local v8    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v15

    .line 167
    :try_start_f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    move-object/from16 v16, v0

    if-eqz v16, :cond_18

    .line 168
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedReader;->close()V

    .line 169
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->reader:Ljava/io/BufferedReader;

    .line 171
    :cond_18
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v16, v0

    if-eqz v16, :cond_19

    .line 172
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->builder:Ljava/lang/StringBuilder;

    .line 174
    :cond_19
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    move-object/from16 v16, v0

    if-eqz v16, :cond_1a

    .line 175
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_b

    .line 181
    :cond_1a
    :goto_5
    throw v15

    .line 178
    :catch_b
    move-exception v8

    .line 180
    .restart local v8    # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_5
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 26
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->doInBackground([Ljava/lang/String;)Lcom/lego/android/sdk/core/TransportResult;

    move-result-object v0

    return-object v0
.end method

.method protected onCancelled()V
    .locals 1

    .prologue
    .line 206
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    .line 207
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    invoke-interface {v0}, Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;->onNotifyCallerOnRequestCancelled()V

    .line 209
    :cond_0
    return-void
.end method

.method protected onPostExecute(Lcom/lego/android/sdk/core/TransportResult;)V
    .locals 3
    .param p1, "result"    # Lcom/lego/android/sdk/core/TransportResult;

    .prologue
    .line 214
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 216
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    if-eqz v0, :cond_0

    .line 218
    iget-object v0, p1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    if-eqz v0, :cond_1

    .line 219
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    iget-object v1, p1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    iget-object v2, p1, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;->onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 226
    :cond_0
    :goto_0
    return-void

    .line 223
    :cond_1
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    iget-object v1, p1, Lcom/lego/android/sdk/core/TransportResult;->byteResult:[B

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;->onNotifyCallerOnPostExecute([B)V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 26
    check-cast p1, Lcom/lego/android/sdk/core/TransportResult;

    invoke-virtual {p0, p1}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->onPostExecute(Lcom/lego/android/sdk/core/TransportResult;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Lcom/lego/android/sdk/core/TransportProgress;)V
    .locals 7
    .param p1, "values"    # [Lcom/lego/android/sdk/core/TransportProgress;

    .prologue
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    .line 189
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 191
    iget-object v2, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    instance-of v2, v2, Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;

    if-eqz v2, :cond_0

    .line 192
    iget-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    check-cast v1, Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;

    .line 194
    .local v1, "r":Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;
    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/sdk/core/TransportProgress;->recievedContentLength:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/sdk/core/TransportProgress;->totalContentLength:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 195
    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/sdk/core/TransportProgress;->recievedContentLength:J

    long-to-double v2, v2

    aget-object v4, p1, v6

    iget-wide v4, v4, Lcom/lego/android/sdk/core/TransportProgress;->totalContentLength:J

    long-to-double v4, v4

    div-double/2addr v2, v4

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    mul-double/2addr v2, v4

    double-to-int v0, v2

    .line 196
    .local v0, "percentage":I
    aget-object v2, p1, v6

    iget-object v2, v2, Lcom/lego/android/sdk/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    invoke-interface {v1, v2, v0}, Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;->onNotifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V

    .line 202
    .end local v0    # "percentage":I
    .end local v1    # "r":Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;
    :cond_0
    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 26
    check-cast p1, [Lcom/lego/android/sdk/core/TransportProgress;

    invoke-virtual {p0, p1}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->onProgressUpdate([Lcom/lego/android/sdk/core/TransportProgress;)V

    return-void
.end method

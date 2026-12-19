.class public Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;
.super Landroid/os/AsyncTask;
.source "LegoHTTPPostByteDataHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<[B",
        "Lcom/lego/android/sdk/core/TransportProgress;",
        "Lcom/lego/android/sdk/core/TransportResult;",
        ">;"
    }
.end annotation


# instance fields
.field private builder:Ljava/lang/StringBuilder;

.field private byteData:[B

.field private contentType:Ljava/lang/String;

.field private ctx:Landroid/content/Context;

.field private httpURLConnection:Ljava/net/HttpURLConnection;

.field private inStream:Ljava/io/InputStream;

.field private reader:Ljava/io/BufferedReader;

.field private req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

.field private requestUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;[B)V
    .locals 2
    .param p1, "request"    # Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .param p4, "data"    # [B

    .prologue
    const/4 v1, 0x0

    .line 39
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 29
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    .line 30
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->requestUrl:Ljava/lang/String;

    .line 31
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->byteData:[B

    .line 40
    iput-object p2, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->ctx:Landroid/content/Context;

    .line 41
    iput-object p1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    .line 42
    iput-object p3, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->requestUrl:Ljava/lang/String;

    .line 43
    iput-object p4, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->byteData:[B

    .line 44
    const-string v1, ""

    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->contentType:Ljava/lang/String;

    .line 46
    invoke-static {}, Landroid/net/http/HttpResponseCache;->getInstalled()Landroid/net/http/HttpResponseCache;

    move-result-object v1

    if-nez v1, :cond_0

    .line 48
    new-instance v0, Lcom/lego/android/sdk/core/CacheUtil;

    invoke-direct {v0}, Lcom/lego/android/sdk/core/CacheUtil;-><init>()V

    .line 49
    .local v0, "cacheUtil":Lcom/lego/android/sdk/core/CacheUtil;
    iget-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/CacheUtil;->setupCache(Landroid/content/Context;)V

    .line 51
    .end local v0    # "cacheUtil":Lcom/lego/android/sdk/core/CacheUtil;
    :cond_0
    return-void
.end method


# virtual methods
.method public SetContentType(Ljava/lang/String;)V
    .locals 0
    .param p1, "contentType"    # Ljava/lang/String;

    .prologue
    .line 55
    iput-object p1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->contentType:Ljava/lang/String;

    .line 56
    return-void
.end method

.method protected varargs doInBackground([[B)Lcom/lego/android/sdk/core/TransportResult;
    .locals 18
    .param p1, "params"    # [[B

    .prologue
    .line 62
    new-instance v13, Lcom/lego/android/sdk/core/TransportResult;

    invoke-direct {v13}, Lcom/lego/android/sdk/core/TransportResult;-><init>()V

    .line 63
    .local v13, "transportResult":Lcom/lego/android/sdk/core/TransportResult;
    new-instance v12, Lcom/lego/android/sdk/core/TransportProgress;

    invoke-direct {v12}, Lcom/lego/android/sdk/core/TransportProgress;-><init>()V

    .line 65
    .local v12, "transportProgress":Lcom/lego/android/sdk/core/TransportProgress;
    :try_start_0
    new-instance v14, Ljava/net/URL;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->requestUrl:Ljava/lang/String;

    invoke-direct {v14, v15}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 67
    .local v14, "urlPathNew":Ljava/net/URL;
    invoke-virtual {v14}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v15

    check-cast v15, Ljava/net/HttpURLConnection;

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    .line 68
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    sget v16, Lcom/lego/android/sdk/core/CoreSettings;->TIME_OUT_SOCKET:I

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 69
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    sget v16, Lcom/lego/android/sdk/core/CoreSettings;->TIME_OUT_CONNECTION:I

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 70
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "POST"

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 71
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const/16 v16, 0x1

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 72
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const/16 v16, 0x1

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 75
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 77
    .local v3, "cookie":Ljava/lang/String;
    if-eqz v3, :cond_0

    .line 78
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "Cookie"

    move-object/from16 v0, v16

    invoke-virtual {v15, v0, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    :cond_0
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->contentType:Ljava/lang/String;

    const-string v16, ""

    invoke-virtual/range {v15 .. v16}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_1

    .line 82
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "Content-Type"

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->contentType:Ljava/lang/String;

    move-object/from16 v17, v0

    invoke-virtual/range {v15 .. v17}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    :cond_1
    new-instance v9, Ljava/io/BufferedOutputStream;

    new-instance v15, Ljava/io/DataOutputStream;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v16

    invoke-direct/range {v15 .. v16}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 v16, 0x1000

    move/from16 v0, v16

    invoke-direct {v9, v15, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 86
    .local v9, "out":Ljava/io/BufferedOutputStream;
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->byteData:[B

    invoke-virtual {v9, v15}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 87
    invoke-virtual {v9}, Ljava/io/BufferedOutputStream;->flush()V

    .line 89
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v15

    const/16 v16, 0xc8

    move/from16 v0, v16

    if-ne v15, v0, :cond_12

    .line 91
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v15

    if-eqz v15, :cond_e

    .line 94
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v15

    int-to-long v4, v15

    .line 95
    .local v4, "contentLength":J
    const-wide/16 v16, -0x1

    cmp-long v15, v4, v16

    if-eqz v15, :cond_2

    .line 96
    const/4 v15, 0x1

    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    iput-object v15, v12, Lcom/lego/android/sdk/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    .line 97
    iput-wide v4, v12, Lcom/lego/android/sdk/core/TransportProgress;->totalContentLength:J

    .line 98
    const-wide/16 v16, 0x0

    move-wide/from16 v0, v16

    iput-wide v0, v12, Lcom/lego/android/sdk/core/TransportProgress;->recievedContentLength:J

    .line 101
    :cond_2
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v15

    const-string v16, "Set-Cookie"

    invoke-interface/range {v15 .. v16}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 102
    .local v6, "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v6, :cond_8

    .line 103
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_0
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 104
    .local v7, "cookieTemp":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v16

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v17, v0

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    invoke-virtual {v0, v1, v7}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 138
    .end local v3    # "cookie":Ljava/lang/String;
    .end local v4    # "contentLength":J
    .end local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "cookieTemp":Ljava/lang/String;
    .end local v9    # "out":Ljava/io/BufferedOutputStream;
    .end local v14    # "urlPathNew":Ljava/net/URL;
    :catch_0
    move-exception v8

    .line 139
    .local v8, "e":Ljava/net/MalformedURLException;
    :try_start_1
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 140
    const-string v15, "requested url malformed!"

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;

    .line 142
    invoke-virtual {v8}, Ljava/net/MalformedURLException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 158
    :try_start_2
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_3

    .line 159
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 160
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 162
    :cond_3
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v15, :cond_4

    .line 163
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 164
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 167
    :cond_4
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_5

    .line 168
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 170
    :cond_5
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 171
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6

    .line 179
    .end local v8    # "e":Ljava/net/MalformedURLException;
    :cond_6
    :goto_1
    return-object v13

    .line 106
    .restart local v3    # "cookie":Ljava/lang/String;
    .restart local v4    # "contentLength":J
    .restart local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v9    # "out":Ljava/io/BufferedOutputStream;
    .restart local v14    # "urlPathNew":Ljava/net/URL;
    :cond_7
    :try_start_3
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v15

    invoke-virtual {v15}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 111
    :cond_8
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 112
    .local v2, "buffer":Ljava/io/ByteArrayOutputStream;
    const-wide/16 v16, -0x1

    cmp-long v15, v4, v16

    if-eqz v15, :cond_9

    .line 113
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    .end local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    long-to-int v15, v4

    invoke-direct {v2, v15}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 117
    .restart local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    :cond_9
    const/16 v15, 0x2000

    new-array v10, v15, [B

    .line 119
    .local v10, "resultByte":[B
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->isCancelled()Z

    move-result v15

    if-nez v15, :cond_d

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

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

    .line 120
    const/4 v15, 0x0

    invoke-virtual {v2, v10, v15, v11}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_3
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_7
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    .line 143
    .end local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "cookie":Ljava/lang/String;
    .end local v4    # "contentLength":J
    .end local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v9    # "out":Ljava/io/BufferedOutputStream;
    .end local v10    # "resultByte":[B
    .end local v11    # "stream":I
    .end local v14    # "urlPathNew":Ljava/net/URL;
    :catch_1
    move-exception v8

    .line 144
    .local v8, "e":Ljava/net/SocketTimeoutException;
    :try_start_4
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->SocketTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 145
    invoke-virtual {v8}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 158
    :try_start_5
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_a

    .line 159
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 160
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 162
    :cond_a
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v15, :cond_b

    .line 163
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 164
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 167
    :cond_b
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_c

    .line 168
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 170
    :cond_c
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 171
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto/16 :goto_1

    .line 175
    :catch_2
    move-exception v8

    .line 176
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 123
    .end local v8    # "e":Ljava/io/IOException;
    .restart local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "cookie":Ljava/lang/String;
    .restart local v4    # "contentLength":J
    .restart local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v9    # "out":Ljava/io/BufferedOutputStream;
    .restart local v10    # "resultByte":[B
    .restart local v14    # "urlPathNew":Ljava/net/URL;
    :cond_d
    :try_start_6
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 124
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->byteResult:[B

    .line 127
    .end local v2    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v4    # "contentLength":J
    .end local v6    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "resultByte":[B
    :cond_e
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v16, "set-cookie"

    invoke-virtual/range {v15 .. v16}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->cookies:Ljava/lang/String;

    .line 129
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 130
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_6 .. :try_end_6} :catch_4
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_7
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 158
    :goto_3
    :try_start_7
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_f

    .line 159
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 160
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 162
    :cond_f
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v15, :cond_10

    .line 163
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 164
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 167
    :cond_10
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_11

    .line 168
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 170
    :cond_11
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 171
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    goto/16 :goto_1

    .line 175
    :catch_3
    move-exception v8

    .line 176
    .restart local v8    # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 134
    .end local v8    # "e":Ljava/io/IOException;
    :cond_12
    :try_start_8
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 135
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "ResponseCode: "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, " - Response Message: "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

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
    .catch Ljava/net/SocketTimeoutException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_8 .. :try_end_8} :catch_4
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_7
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_3

    .line 147
    .end local v3    # "cookie":Ljava/lang/String;
    .end local v9    # "out":Ljava/io/BufferedOutputStream;
    .end local v14    # "urlPathNew":Ljava/net/URL;
    :catch_4
    move-exception v8

    .line 148
    .local v8, "e":Lorg/apache/http/conn/ConnectTimeoutException;
    :try_start_9
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 149
    invoke-virtual {v8}, Lorg/apache/http/conn/ConnectTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 158
    :try_start_a
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_13

    .line 159
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 160
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 162
    :cond_13
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v15, :cond_14

    .line 163
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 164
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 167
    :cond_14
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_15

    .line 168
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 170
    :cond_15
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 171
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    goto/16 :goto_1

    .line 175
    :catch_5
    move-exception v8

    .line 176
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 175
    .local v8, "e":Ljava/net/MalformedURLException;
    :catch_6
    move-exception v8

    .line 176
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 152
    .end local v8    # "e":Ljava/io/IOException;
    :catch_7
    move-exception v8

    .line 153
    .restart local v8    # "e":Ljava/io/IOException;
    :try_start_b
    sget-object v15, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 154
    invoke-virtual {v8}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v15

    iput-object v15, v13, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 158
    :try_start_c
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v15, :cond_16

    .line 159
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    .line 160
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 162
    :cond_16
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v15, :cond_17

    .line 163
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 164
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 167
    :cond_17
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v15, :cond_18

    .line 168
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 170
    :cond_18
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_6

    .line 171
    const/4 v15, 0x0

    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_8

    goto/16 :goto_1

    .line 175
    :catch_8
    move-exception v8

    .line 176
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 157
    .end local v8    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v15

    .line 158
    :try_start_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    move-object/from16 v16, v0

    if-eqz v16, :cond_19

    .line 159
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Ljava/io/BufferedReader;->close()V

    .line 160
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 162
    :cond_19
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    move-object/from16 v16, v0

    if-eqz v16, :cond_1a

    .line 163
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V

    .line 164
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 167
    :cond_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v16, v0

    if-eqz v16, :cond_1b

    .line 168
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 170
    :cond_1b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    move-object/from16 v16, v0

    if-eqz v16, :cond_1c

    .line 171
    const/16 v16, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_9

    .line 177
    :cond_1c
    :goto_4
    throw v15

    .line 175
    :catch_9
    move-exception v8

    .line 176
    .restart local v8    # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 26
    check-cast p1, [[B

    invoke-virtual {p0, p1}, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->doInBackground([[B)Lcom/lego/android/sdk/core/TransportResult;

    move-result-object v0

    return-object v0
.end method

.method protected onCancelled()V
    .locals 1

    .prologue
    .line 217
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    .line 218
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    if-eqz v0, :cond_0

    .line 219
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    invoke-interface {v0}, Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;->onNotifyCallerOnRequestCancelled()V

    .line 220
    :cond_0
    return-void
.end method

.method protected onPostExecute(Lcom/lego/android/sdk/core/TransportResult;)V
    .locals 3
    .param p1, "result"    # Lcom/lego/android/sdk/core/TransportResult;

    .prologue
    .line 185
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    if-eqz v0, :cond_0

    .line 187
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 189
    iget-object v0, p1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    if-eqz v0, :cond_1

    .line 190
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    iget-object v1, p1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    iget-object v2, p1, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;->onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 196
    :cond_0
    :goto_0
    return-void

    .line 193
    :cond_1
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    iget-object v1, p1, Lcom/lego/android/sdk/core/TransportResult;->byteResult:[B

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;->onNotifyCallerOnPostExecute([B)V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 26
    check-cast p1, Lcom/lego/android/sdk/core/TransportResult;

    invoke-virtual {p0, p1}, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->onPostExecute(Lcom/lego/android/sdk/core/TransportResult;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Lcom/lego/android/sdk/core/TransportProgress;)V
    .locals 7
    .param p1, "values"    # [Lcom/lego/android/sdk/core/TransportProgress;

    .prologue
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    .line 200
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 202
    iget-object v2, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    instance-of v2, v2, Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;

    if-eqz v2, :cond_0

    .line 203
    iget-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    check-cast v1, Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;

    .line 205
    .local v1, "r":Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;
    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/sdk/core/TransportProgress;->recievedContentLength:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/sdk/core/TransportProgress;->totalContentLength:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 206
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

    .line 207
    .local v0, "percentage":I
    aget-object v2, p1, v6

    iget-object v2, v2, Lcom/lego/android/sdk/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    invoke-interface {v1, v2, v0}, Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;->onNotifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V

    .line 213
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

    invoke-virtual {p0, p1}, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->onProgressUpdate([Lcom/lego/android/sdk/core/TransportProgress;)V

    return-void
.end method

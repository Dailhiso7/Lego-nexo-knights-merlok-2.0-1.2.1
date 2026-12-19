.class public Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;
.super Landroid/os/AsyncTask;
.source "LegoHTTPPostByteDataHandler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<[B",
        "Lcom/lego/android/api/core/TransportProgress;",
        "Lcom/lego/android/api/core/TransportResult;",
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

.field private out:Ljava/io/BufferedOutputStream;

.field private reader:Ljava/io/BufferedReader;

.field private req:Lcom/lego/android/api/core/IAsyncCaller;

.field private requestUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/api/core/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;[B)V
    .locals 2
    .param p1, "request"    # Lcom/lego/android/api/core/IAsyncCaller;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .param p4, "data"    # [B

    .prologue
    const/4 v1, 0x0

    .line 37
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 26
    iput-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    .line 27
    iput-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->requestUrl:Ljava/lang/String;

    .line 28
    iput-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->byteData:[B

    .line 29
    iput-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->out:Ljava/io/BufferedOutputStream;

    .line 38
    iput-object p2, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->ctx:Landroid/content/Context;

    .line 39
    iput-object p1, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    .line 40
    iput-object p3, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->requestUrl:Ljava/lang/String;

    .line 41
    iput-object p4, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->byteData:[B

    .line 42
    const-string v1, ""

    iput-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->contentType:Ljava/lang/String;

    .line 44
    invoke-static {}, Landroid/net/http/HttpResponseCache;->getInstalled()Landroid/net/http/HttpResponseCache;

    move-result-object v1

    if-nez v1, :cond_0

    .line 46
    new-instance v0, Lcom/lego/android/api/core/CacheUtil;

    invoke-direct {v0}, Lcom/lego/android/api/core/CacheUtil;-><init>()V

    .line 47
    .local v0, "cacheUtil":Lcom/lego/android/api/core/CacheUtil;
    iget-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/lego/android/api/core/CacheUtil;->setupCache(Landroid/content/Context;)V

    .line 49
    .end local v0    # "cacheUtil":Lcom/lego/android/api/core/CacheUtil;
    :cond_0
    return-void
.end method


# virtual methods
.method public SetContentType(Ljava/lang/String;)V
    .locals 0
    .param p1, "contentType"    # Ljava/lang/String;

    .prologue
    .line 53
    iput-object p1, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->contentType:Ljava/lang/String;

    .line 54
    return-void
.end method

.method protected varargs doInBackground([[B)Lcom/lego/android/api/core/TransportResult;
    .locals 15
    .param p1, "params"    # [[B

    .prologue
    .line 60
    new-instance v10, Lcom/lego/android/api/core/TransportResult;

    invoke-direct {v10}, Lcom/lego/android/api/core/TransportResult;-><init>()V

    .line 61
    .local v10, "transportResult":Lcom/lego/android/api/core/TransportResult;
    new-instance v9, Lcom/lego/android/api/core/TransportProgress;

    invoke-direct {v9}, Lcom/lego/android/api/core/TransportProgress;-><init>()V

    .line 63
    .local v9, "transportProgress":Lcom/lego/android/api/core/TransportProgress;
    :try_start_0
    new-instance v11, Ljava/net/URL;

    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->requestUrl:Ljava/lang/String;

    invoke-direct {v11, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 65
    .local v11, "urlPathNew":Ljava/net/URL;
    invoke-virtual {v11}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v12

    check-cast v12, Ljava/net/HttpURLConnection;

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    .line 66
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    sget v13, Lcom/lego/android/api/core/CoreSettings;->TIME_OUT_SOCKET:I

    invoke-virtual {v12, v13}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 67
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    sget v13, Lcom/lego/android/api/core/CoreSettings;->TIME_OUT_CONNECTION:I

    invoke-virtual {v12, v13}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 68
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v13, "POST"

    invoke-virtual {v12, v13}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 69
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 70
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 73
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v12

    iget-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->requestUrl:Ljava/lang/String;

    invoke-virtual {v12, v13}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 75
    .local v1, "cookie":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 76
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v13, "Cookie"

    invoke-virtual {v12, v13, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    :cond_0
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->contentType:Ljava/lang/String;

    const-string v13, ""

    if-eq v12, v13, :cond_1

    .line 80
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v13, "Content-Type"

    iget-object v14, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->contentType:Ljava/lang/String;

    invoke-virtual {v12, v13, v14}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    :cond_1
    new-instance v12, Ljava/io/BufferedOutputStream;

    new-instance v13, Ljava/io/DataOutputStream;

    iget-object v14, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 v14, 0x1000

    invoke-direct {v12, v13, v14}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->out:Ljava/io/BufferedOutputStream;

    .line 84
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->out:Ljava/io/BufferedOutputStream;

    iget-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->byteData:[B

    invoke-virtual {v12, v13}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 85
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->out:Ljava/io/BufferedOutputStream;

    invoke-virtual {v12}, Ljava/io/BufferedOutputStream;->flush()V

    .line 87
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v12

    const/16 v13, 0xc8

    if-ne v12, v13, :cond_13

    .line 89
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12

    if-eqz v12, :cond_6

    .line 92
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v12

    int-to-long v2, v12

    .line 93
    .local v2, "contentLength":J
    const-wide/16 v12, -0x1

    cmp-long v12, v2, v12

    if-eqz v12, :cond_2

    .line 94
    const/4 v12, 0x1

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    iput-object v12, v9, Lcom/lego/android/api/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    .line 95
    iput-wide v2, v9, Lcom/lego/android/api/core/TransportProgress;->totalContentLength:J

    .line 96
    const-wide/16 v12, 0x0

    iput-wide v12, v9, Lcom/lego/android/api/core/TransportProgress;->recievedContentLength:J

    .line 99
    :cond_2
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v12

    const-string v13, "Set-Cookie"

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 100
    .local v4, "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v4, :cond_3

    .line 101
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_b

    .line 104
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v12

    invoke-virtual {v12}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 109
    :cond_3
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 110
    .local v0, "buffer":Ljava/io/ByteArrayOutputStream;
    const-wide/16 v12, -0x1

    cmp-long v12, v2, v12

    if-eqz v12, :cond_4

    .line 111
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .end local v0    # "buffer":Ljava/io/ByteArrayOutputStream;
    long-to-int v12, v2

    invoke-direct {v0, v12}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 115
    .restart local v0    # "buffer":Ljava/io/ByteArrayOutputStream;
    :cond_4
    const/16 v12, 0x2000

    new-array v7, v12, [B

    .line 117
    .local v7, "resultByte":[B
    :goto_1
    invoke-virtual {p0}, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->isCancelled()Z

    move-result v12

    if-nez v12, :cond_5

    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12

    const/4 v13, 0x0

    array-length v14, v7

    invoke-virtual {v12, v7, v13, v14}, Ljava/io/InputStream;->read([BII)I

    move-result v8

    .local v8, "stream":I
    const/4 v12, -0x1

    if-ne v8, v12, :cond_f

    .line 121
    .end local v8    # "stream":I
    :cond_5
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 122
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v12

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->byteResult:[B

    .line 125
    .end local v0    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "contentLength":J
    .end local v4    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "resultByte":[B
    :cond_6
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    const-string v13, "set-cookie"

    invoke-virtual {v12, v13}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->cookies:Ljava/lang/String;

    .line 127
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12

    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 128
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    :goto_2
    :try_start_1
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v12, :cond_7

    .line 157
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v12}, Ljava/io/BufferedReader;->close()V

    .line 158
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 160
    :cond_7
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v12, :cond_8

    .line 161
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 162
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 165
    :cond_8
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v12, :cond_9

    .line 166
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 168
    :cond_9
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v12, :cond_a

    .line 169
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_9

    .line 177
    .end local v1    # "cookie":Ljava/lang/String;
    .end local v11    # "urlPathNew":Ljava/net/URL;
    :cond_a
    :goto_3
    return-object v10

    .line 101
    .restart local v1    # "cookie":Ljava/lang/String;
    .restart local v2    # "contentLength":J
    .restart local v4    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v11    # "urlPathNew":Ljava/net/URL;
    :cond_b
    :try_start_2
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 102
    .local v5, "cookieTemp":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v13

    iget-object v14, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->requestUrl:Ljava/lang/String;

    invoke-virtual {v13, v14, v5}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_0

    .line 136
    .end local v1    # "cookie":Ljava/lang/String;
    .end local v2    # "contentLength":J
    .end local v4    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v5    # "cookieTemp":Ljava/lang/String;
    .end local v11    # "urlPathNew":Ljava/net/URL;
    :catch_0
    move-exception v6

    .line 137
    .local v6, "e":Ljava/net/MalformedURLException;
    :try_start_3
    sget-object v12, Lcom/lego/android/api/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 138
    const-string v12, "requested url malformed!"

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;

    .line 140
    invoke-virtual {v6}, Ljava/net/MalformedURLException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 156
    :try_start_4
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v12, :cond_c

    .line 157
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v12}, Ljava/io/BufferedReader;->close()V

    .line 158
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 160
    :cond_c
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v12, :cond_d

    .line 161
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 162
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 165
    :cond_d
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v12, :cond_e

    .line 166
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 168
    :cond_e
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v12, :cond_a

    .line 169
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_3

    .line 173
    :catch_1
    move-exception v6

    .line 174
    .local v6, "e":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 118
    .end local v6    # "e":Ljava/io/IOException;
    .restart local v0    # "buffer":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "cookie":Ljava/lang/String;
    .restart local v2    # "contentLength":J
    .restart local v4    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v7    # "resultByte":[B
    .restart local v8    # "stream":I
    .restart local v11    # "urlPathNew":Ljava/net/URL;
    :cond_f
    const/4 v12, 0x0

    :try_start_5
    invoke-virtual {v0, v7, v12, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_5
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_6
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_1

    .line 141
    .end local v0    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "cookie":Ljava/lang/String;
    .end local v2    # "contentLength":J
    .end local v4    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "resultByte":[B
    .end local v8    # "stream":I
    .end local v11    # "urlPathNew":Ljava/net/URL;
    :catch_2
    move-exception v6

    .line 142
    .local v6, "e":Ljava/net/SocketTimeoutException;
    :try_start_6
    sget-object v12, Lcom/lego/android/api/core/ConnectionErrors;->SocketTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 143
    invoke-virtual {v6}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 156
    :try_start_7
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v12, :cond_10

    .line 157
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v12}, Ljava/io/BufferedReader;->close()V

    .line 158
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 160
    :cond_10
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v12, :cond_11

    .line 161
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 162
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 165
    :cond_11
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v12, :cond_12

    .line 166
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 168
    :cond_12
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v12, :cond_a

    .line 169
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    goto/16 :goto_3

    .line 173
    :catch_3
    move-exception v6

    .line 174
    .local v6, "e":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_3

    .line 132
    .end local v6    # "e":Ljava/io/IOException;
    .restart local v1    # "cookie":Ljava/lang/String;
    .restart local v11    # "urlPathNew":Ljava/net/URL;
    :cond_13
    :try_start_8
    sget-object v12, Lcom/lego/android/api/core/ConnectionErrors;->ResponseError:Lcom/lego/android/api/core/ConnectionErrors;

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 133
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "ResponseCode: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " - Response Message: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_8
    .catch Ljava/net/MalformedURLException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_8 .. :try_end_8} :catch_4
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto/16 :goto_2

    .line 145
    .end local v1    # "cookie":Ljava/lang/String;
    .end local v11    # "urlPathNew":Ljava/net/URL;
    :catch_4
    move-exception v6

    .line 146
    .local v6, "e":Lorg/apache/http/conn/ConnectTimeoutException;
    :try_start_9
    sget-object v12, Lcom/lego/android/api/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 147
    invoke-virtual {v6}, Lorg/apache/http/conn/ConnectTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 156
    :try_start_a
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v12, :cond_14

    .line 157
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v12}, Ljava/io/BufferedReader;->close()V

    .line 158
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 160
    :cond_14
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v12, :cond_15

    .line 161
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 162
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 165
    :cond_15
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v12, :cond_16

    .line 166
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 168
    :cond_16
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v12, :cond_a

    .line 169
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    goto/16 :goto_3

    .line 173
    :catch_5
    move-exception v6

    .line 174
    .local v6, "e":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_3

    .line 150
    .end local v6    # "e":Ljava/io/IOException;
    :catch_6
    move-exception v6

    .line 151
    .restart local v6    # "e":Ljava/io/IOException;
    :try_start_b
    sget-object v12, Lcom/lego/android/api/core/ConnectionErrors;->ResponseError:Lcom/lego/android/api/core/ConnectionErrors;

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    .line 152
    invoke-virtual {v6}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v10, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 156
    :try_start_c
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v12, :cond_17

    .line 157
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v12}, Ljava/io/BufferedReader;->close()V

    .line 158
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 160
    :cond_17
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v12, :cond_18

    .line 161
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v12}, Ljava/io/InputStream;->close()V

    .line 162
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 165
    :cond_18
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v12, :cond_19

    .line 166
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 168
    :cond_19
    iget-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v12, :cond_a

    .line 169
    const/4 v12, 0x0

    iput-object v12, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_7

    goto/16 :goto_3

    .line 173
    :catch_7
    move-exception v6

    .line 174
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_3

    .line 153
    .end local v6    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v12

    .line 156
    :try_start_d
    iget-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    if-eqz v13, :cond_1a

    .line 157
    iget-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v13}, Ljava/io/BufferedReader;->close()V

    .line 158
    const/4 v13, 0x0

    iput-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->reader:Ljava/io/BufferedReader;

    .line 160
    :cond_1a
    iget-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    if-eqz v13, :cond_1b

    .line 161
    iget-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    invoke-virtual {v13}, Ljava/io/InputStream;->close()V

    .line 162
    const/4 v13, 0x0

    iput-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->inStream:Ljava/io/InputStream;

    .line 165
    :cond_1b
    iget-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    if-eqz v13, :cond_1c

    .line 166
    const/4 v13, 0x0

    iput-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->builder:Ljava/lang/StringBuilder;

    .line 168
    :cond_1c
    iget-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;

    if-eqz v13, :cond_1d

    .line 169
    const/4 v13, 0x0

    iput-object v13, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->httpURLConnection:Ljava/net/HttpURLConnection;
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_8

    .line 176
    :cond_1d
    :goto_4
    throw v12

    .line 173
    :catch_8
    move-exception v6

    .line 174
    .restart local v6    # "e":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4

    .line 173
    .end local v6    # "e":Ljava/io/IOException;
    .restart local v1    # "cookie":Ljava/lang/String;
    .restart local v11    # "urlPathNew":Ljava/net/URL;
    :catch_9
    move-exception v6

    .line 174
    .restart local v6    # "e":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_3
.end method

.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [[B

    invoke-virtual {p0, p1}, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->doInBackground([[B)Lcom/lego/android/api/core/TransportResult;

    move-result-object v0

    return-object v0
.end method

.method protected onCancelled()V
    .locals 1

    .prologue
    .line 221
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    .line 222
    iget-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    if-eqz v0, :cond_0

    .line 223
    iget-object v0, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    invoke-interface {v0}, Lcom/lego/android/api/core/IAsyncCaller;->notifyCallerOnRequestCancelled()V

    .line 224
    :cond_0
    return-void
.end method

.method protected onPostExecute(Lcom/lego/android/api/core/TransportResult;)V
    .locals 5
    .param p1, "result"    # Lcom/lego/android/api/core/TransportResult;

    .prologue
    .line 183
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    if-eqz v2, :cond_0

    .line 186
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->ctx:Landroid/content/Context;

    const-string v3, "COOKIES"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 187
    .local v1, "sharedpreferences":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 189
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "LEGOIDCookies"

    iget-object v3, p1, Lcom/lego/android/api/core/TransportResult;->cookies:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 190
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 193
    iget-object v2, p1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    if-eqz v2, :cond_1

    .line 194
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    iget-object v3, p1, Lcom/lego/android/api/core/TransportResult;->error:Lcom/lego/android/api/core/ConnectionErrors;

    iget-object v4, p1, Lcom/lego/android/api/core/TransportResult;->errorMessage:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Lcom/lego/android/api/core/IAsyncCaller;->notifyCallerOnConnectionFailure(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V

    .line 200
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v1    # "sharedpreferences":Landroid/content/SharedPreferences;
    :cond_0
    :goto_0
    return-void

    .line 197
    .restart local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    .restart local v1    # "sharedpreferences":Landroid/content/SharedPreferences;
    :cond_1
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    iget-object v3, p1, Lcom/lego/android/api/core/TransportResult;->byteResult:[B

    invoke-interface {v2, v3}, Lcom/lego/android/api/core/IAsyncCaller;->notifyCallerOnPostExecute([B)V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Lcom/lego/android/api/core/TransportResult;

    invoke-virtual {p0, p1}, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->onPostExecute(Lcom/lego/android/api/core/TransportResult;)V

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
    iget-object v2, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

    instance-of v2, v2, Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;

    if-eqz v2, :cond_0

    .line 207
    iget-object v1, p0, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->req:Lcom/lego/android/api/core/IAsyncCaller;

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

    invoke-virtual {p0, p1}, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->onProgressUpdate([Lcom/lego/android/api/core/TransportProgress;)V

    return-void
.end method

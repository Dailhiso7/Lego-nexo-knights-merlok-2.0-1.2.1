.class public Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;
.super Landroid/os/AsyncTask;
.source "LegoHTTPPostMultipartHandler.java"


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

.field private ctx:Landroid/content/Context;

.field private input:Ljava/io/BufferedReader;

.field private myconnection:Ljava/net/HttpURLConnection;

.field private out:Ljava/io/BufferedOutputStream;

.field private projectFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/lego/android/sdk/core/ProjectFile;",
            ">;"
        }
    .end annotation
.end field

.field private req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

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
.method public constructor <init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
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
            ">;",
            "Ljava/util/List",
            "<",
            "Lcom/lego/android/sdk/core/ProjectFile;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p4, "urlGetVars":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    .local p5, "projectFiles":Ljava/util/List;, "Ljava/util/List<Lcom/lego/android/sdk/core/ProjectFile;>;"
    const/4 v1, 0x0

    .line 37
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 26
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    .line 27
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 28
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->urlGetVars:Ljava/util/List;

    .line 29
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->projectFiles:Ljava/util/List;

    .line 30
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->requestUrl:Ljava/lang/String;

    .line 32
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 33
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    .line 34
    iput-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 38
    iput-object p2, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->ctx:Landroid/content/Context;

    .line 39
    iput-object p1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    .line 40
    iput-object p4, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->urlGetVars:Ljava/util/List;

    .line 41
    iput-object p5, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->projectFiles:Ljava/util/List;

    .line 42
    iput-object p3, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->requestUrl:Ljava/lang/String;

    .line 44
    invoke-static {}, Landroid/net/http/HttpResponseCache;->getInstalled()Landroid/net/http/HttpResponseCache;

    move-result-object v1

    if-nez v1, :cond_0

    .line 46
    new-instance v0, Lcom/lego/android/sdk/core/CacheUtil;

    invoke-direct {v0}, Lcom/lego/android/sdk/core/CacheUtil;-><init>()V

    .line 47
    .local v0, "cacheUtil":Lcom/lego/android/sdk/core/CacheUtil;
    iget-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/CacheUtil;->setupCache(Landroid/content/Context;)V

    .line 49
    .end local v0    # "cacheUtil":Lcom/lego/android/sdk/core/CacheUtil;
    :cond_0
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/String;)Lcom/lego/android/sdk/core/TransportResult;
    .locals 30
    .param p1, "params"    # [Ljava/lang/String;

    .prologue
    .line 54
    new-instance v24, Lcom/lego/android/sdk/core/TransportResult;

    invoke-direct/range {v24 .. v24}, Lcom/lego/android/sdk/core/TransportResult;-><init>()V

    .line 55
    .local v24, "transportResult":Lcom/lego/android/sdk/core/TransportResult;
    new-instance v23, Lcom/lego/android/sdk/core/TransportProgress;

    invoke-direct/range {v23 .. v23}, Lcom/lego/android/sdk/core/TransportProgress;-><init>()V

    .line 57
    .local v23, "transportProgress":Lcom/lego/android/sdk/core/TransportProgress;
    :try_start_0
    const-string v5, "---------------------------14737809831466499882746641449"

    .line 58
    .local v5, "boundary":Ljava/lang/String;
    const-string v20, "--"

    .line 60
    .local v20, "startBoundary":Ljava/lang/String;
    new-instance v25, Ljava/net/URL;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v26, v0

    invoke-direct/range {v25 .. v26}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 61
    .local v25, "url":Ljava/net/URL;
    invoke-virtual/range {v25 .. v25}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v26

    check-cast v26, Ljava/net/HttpURLConnection;

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    .line 62
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    const/16 v27, 0x1

    invoke-virtual/range {v26 .. v27}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 63
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    const/16 v27, 0x1

    invoke-virtual/range {v26 .. v27}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 64
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    sget v27, Lcom/lego/android/sdk/core/CoreSettings;->TIME_OUT_CONNECTION:I

    invoke-virtual/range {v26 .. v27}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 65
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    sget v27, Lcom/lego/android/sdk/core/CoreSettings;->TIME_OUT_SOCKET:I

    invoke-virtual/range {v26 .. v27}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 66
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    const-string v27, "POST"

    invoke-virtual/range {v26 .. v27}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 67
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    const-string v27, "Content-Type"

    new-instance v28, Ljava/lang/StringBuilder;

    invoke-direct/range {v28 .. v28}, Ljava/lang/StringBuilder;-><init>()V

    const-string v29, "multipart/form-data; boundary="

    invoke-virtual/range {v28 .. v29}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v28

    move-object/from16 v0, v28

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v28

    invoke-virtual/range {v28 .. v28}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v28

    invoke-virtual/range {v26 .. v28}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v26

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v27, v0

    invoke-virtual/range {v26 .. v27}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 72
    .local v7, "cookie":Ljava/lang/String;
    if-eqz v7, :cond_0

    .line 73
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    const-string v27, "Cookie"

    move-object/from16 v0, v26

    move-object/from16 v1, v27

    invoke-virtual {v0, v1, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    :cond_0
    new-instance v26, Ljava/io/BufferedOutputStream;

    new-instance v27, Ljava/io/DataOutputStream;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v28, v0

    invoke-virtual/range {v28 .. v28}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v28

    invoke-direct/range {v27 .. v28}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 v28, 0x1000

    invoke-direct/range {v26 .. v28}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 79
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->urlGetVars:Ljava/util/List;

    move-object/from16 v26, v0

    invoke-interface/range {v26 .. v26}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_0
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v27

    if-eqz v27, :cond_6

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lorg/apache/http/NameValuePair;

    .line 80
    .local v17, "nvp":Lorg/apache/http/NameValuePair;
    new-instance v27, Ljava/lang/StringBuilder;

    invoke-direct/range {v27 .. v27}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v27

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    move-object/from16 v0, v27

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    const-string v28, "\r\nContent-Disposition: form-data; name=\""

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    .line 81
    invoke-interface/range {v17 .. v17}, Lorg/apache/http/NameValuePair;->getName()Ljava/lang/String;

    move-result-object v28

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    const-string v28, "\"\r\n\r\n"

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    .line 82
    invoke-interface/range {v17 .. v17}, Lorg/apache/http/NameValuePair;->getValue()Ljava/lang/String;

    move-result-object v28

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    const-string v28, "\r\n"

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 84
    .local v4, "bodyElement":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v27, v0

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v28

    invoke-virtual/range {v27 .. v28}, Ljava/io/BufferedOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_0

    .line 156
    .end local v4    # "bodyElement":Ljava/lang/String;
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v7    # "cookie":Ljava/lang/String;
    .end local v17    # "nvp":Lorg/apache/http/NameValuePair;
    .end local v20    # "startBoundary":Ljava/lang/String;
    .end local v25    # "url":Ljava/net/URL;
    :catch_0
    move-exception v12

    .line 157
    .local v12, "e":Ljava/net/MalformedURLException;
    :try_start_1
    sget-object v26, Lcom/lego/android/sdk/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 158
    invoke-virtual {v12}, Ljava/net/MalformedURLException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 201
    :try_start_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_1

    .line 202
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/FileInputStream;->close()V

    .line 203
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 205
    :cond_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_2

    .line 206
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedOutputStream;->close()V

    .line 207
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 209
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v26, v0

    if-eqz v26, :cond_3

    .line 210
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 212
    :cond_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    if-eqz v26, :cond_4

    .line 213
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedReader;->close()V

    .line 214
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 216
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    if-eqz v26, :cond_5

    .line 217
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_8

    .line 225
    .end local v12    # "e":Ljava/net/MalformedURLException;
    :cond_5
    :goto_1
    return-object v24

    .line 88
    .restart local v5    # "boundary":Ljava/lang/String;
    .restart local v7    # "cookie":Ljava/lang/String;
    .restart local v20    # "startBoundary":Ljava/lang/String;
    .restart local v25    # "url":Ljava/net/URL;
    :cond_6
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_2
    :try_start_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->projectFiles:Ljava/util/List;

    move-object/from16 v26, v0

    invoke-interface/range {v26 .. v26}, Ljava/util/List;->size()I

    move-result v26

    move/from16 v0, v26

    if-ge v15, v0, :cond_7

    .line 90
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->projectFiles:Ljava/util/List;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/lego/android/sdk/core/ProjectFile;

    .line 91
    .local v18, "projectFile":Lcom/lego/android/sdk/core/ProjectFile;
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v26

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    move-object/from16 v0, v26

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "\r\nContent-Disposition: form-data; name=\"images"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    move-object/from16 v0, v26

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "\"; filename=\""

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    .line 92
    invoke-virtual/range {v18 .. v18}, Lcom/lego/android/sdk/core/ProjectFile;->getFilename()Ljava/lang/String;

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "\"\r\nContent-Type:"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    .line 93
    invoke-virtual/range {v18 .. v18}, Lcom/lego/android/sdk/core/ProjectFile;->getContenttype()Ljava/lang/String;

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, "\r\n\r\n"

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    .line 96
    .local v21, "str":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->getBytes()[B

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 97
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v18 .. v18}, Lcom/lego/android/sdk/core/ProjectFile;->getFiledata()[B

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 98
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedOutputStream;->flush()V

    .line 101
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    const-string v27, "\r\n"

    invoke-virtual/range {v27 .. v27}, Ljava/lang/String;->getBytes()[B

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 88
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_2

    .line 104
    .end local v18    # "projectFile":Lcom/lego/android/sdk/core/ProjectFile;
    .end local v21    # "str":Ljava/lang/String;
    :cond_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    new-instance v27, Ljava/lang/StringBuilder;

    invoke-direct/range {v27 .. v27}, Ljava/lang/StringBuilder;-><init>()V

    const-string v28, "\r\n"

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    move-object/from16 v0, v27

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    move-object/from16 v0, v27

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    const-string v28, "--\r\n"

    invoke-virtual/range {v27 .. v28}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/String;->getBytes()[B

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 106
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedOutputStream;->flush()V

    .line 107
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_8

    .line 108
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedOutputStream;->close()V

    .line 110
    :cond_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v26

    const/16 v27, 0xc8

    move/from16 v0, v26

    move/from16 v1, v27

    if-ne v0, v1, :cond_1b

    .line 111
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v26

    if-eqz v26, :cond_16

    .line 114
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v26

    move/from16 v0, v26

    int-to-long v8, v0

    .line 115
    .local v8, "contentLength":J
    const-wide/16 v26, -0x1

    cmp-long v26, v8, v26

    if-eqz v26, :cond_9

    .line 116
    const/16 v26, 0x1

    invoke-static/range {v26 .. v26}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v26

    move-object/from16 v0, v26

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    .line 117
    move-object/from16 v0, v23

    iput-wide v8, v0, Lcom/lego/android/sdk/core/TransportProgress;->totalContentLength:J

    .line 118
    const-wide/16 v26, 0x0

    move-wide/from16 v0, v26

    move-object/from16 v2, v23

    iput-wide v0, v2, Lcom/lego/android/sdk/core/TransportProgress;->recievedContentLength:J

    .line 122
    :cond_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v26

    const-string v27, "Set-Cookie"

    invoke-interface/range {v26 .. v27}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    .line 123
    .local v10, "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v10, :cond_f

    .line 124
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_3
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v27

    if-eqz v27, :cond_e

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 125
    .local v11, "cookieTemp":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v27

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->requestUrl:Ljava/lang/String;

    move-object/from16 v28, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v28

    invoke-virtual {v0, v1, v11}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_6
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    .line 159
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v7    # "cookie":Ljava/lang/String;
    .end local v8    # "contentLength":J
    .end local v10    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "cookieTemp":Ljava/lang/String;
    .end local v15    # "i":I
    .end local v20    # "startBoundary":Ljava/lang/String;
    .end local v25    # "url":Ljava/net/URL;
    :catch_1
    move-exception v12

    .line 160
    .local v12, "e":Ljava/net/SocketTimeoutException;
    :try_start_4
    sget-object v26, Lcom/lego/android/sdk/core/ConnectionErrors;->SocketTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 161
    invoke-virtual {v12}, Ljava/net/SocketTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 201
    :try_start_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_a

    .line 202
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/FileInputStream;->close()V

    .line 203
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 205
    :cond_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_b

    .line 206
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedOutputStream;->close()V

    .line 207
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 209
    :cond_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v26, v0

    if-eqz v26, :cond_c

    .line 210
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 212
    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    if-eqz v26, :cond_d

    .line 213
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedReader;->close()V

    .line 214
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 216
    :cond_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    if-eqz v26, :cond_5

    .line 217
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto/16 :goto_1

    .line 220
    :catch_2
    move-exception v12

    .line 221
    .local v12, "e":Ljava/io/IOException;
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 127
    .end local v12    # "e":Ljava/io/IOException;
    .restart local v5    # "boundary":Ljava/lang/String;
    .restart local v7    # "cookie":Ljava/lang/String;
    .restart local v8    # "contentLength":J
    .restart local v10    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v15    # "i":I
    .restart local v20    # "startBoundary":Ljava/lang/String;
    .restart local v25    # "url":Ljava/net/URL;
    :cond_e
    :try_start_6
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 130
    :cond_f
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 131
    .local v6, "buffer":Ljava/io/ByteArrayOutputStream;
    const-wide/16 v26, -0x1

    cmp-long v26, v8, v26

    if-eqz v26, :cond_10

    .line 132
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    .end local v6    # "buffer":Ljava/io/ByteArrayOutputStream;
    long-to-int v0, v8

    move/from16 v26, v0

    move/from16 v0, v26

    invoke-direct {v6, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 136
    .restart local v6    # "buffer":Ljava/io/ByteArrayOutputStream;
    :cond_10
    const/16 v26, 0x2000

    move/from16 v0, v26

    new-array v0, v0, [B

    move-object/from16 v19, v0

    .line 138
    .local v19, "resultByte":[B
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->isCancelled()Z

    move-result v26

    if-nez v26, :cond_15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v26

    const/16 v27, 0x0

    move-object/from16 v0, v19

    array-length v0, v0

    move/from16 v28, v0

    move-object/from16 v0, v26

    move-object/from16 v1, v19

    move/from16 v2, v27

    move/from16 v3, v28

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v22

    .local v22, "stream":I
    const/16 v26, -0x1

    move/from16 v0, v22

    move/from16 v1, v26

    if-eq v0, v1, :cond_15

    .line 139
    const/16 v26, 0x0

    move-object/from16 v0, v19

    move/from16 v1, v26

    move/from16 v2, v22

    invoke-virtual {v6, v0, v1, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_6
    .catch Ljava/net/MalformedURLException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_4

    .line 162
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v6    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v7    # "cookie":Ljava/lang/String;
    .end local v8    # "contentLength":J
    .end local v10    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v15    # "i":I
    .end local v19    # "resultByte":[B
    .end local v20    # "startBoundary":Ljava/lang/String;
    .end local v22    # "stream":I
    .end local v25    # "url":Ljava/net/URL;
    :catch_3
    move-exception v12

    .line 163
    .local v12, "e":Lorg/apache/http/conn/ConnectTimeoutException;
    :try_start_7
    sget-object v26, Lcom/lego/android/sdk/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 164
    invoke-virtual {v12}, Lorg/apache/http/conn/ConnectTimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 201
    :try_start_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_11

    .line 202
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/FileInputStream;->close()V

    .line 203
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 205
    :cond_11
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_12

    .line 206
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedOutputStream;->close()V

    .line 207
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 209
    :cond_12
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v26, v0

    if-eqz v26, :cond_13

    .line 210
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 212
    :cond_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    if-eqz v26, :cond_14

    .line 213
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedReader;->close()V

    .line 214
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 216
    :cond_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    if-eqz v26, :cond_5

    .line 217
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4

    goto/16 :goto_1

    .line 220
    :catch_4
    move-exception v12

    .line 221
    .local v12, "e":Ljava/io/IOException;
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 141
    .end local v12    # "e":Ljava/io/IOException;
    .restart local v5    # "boundary":Ljava/lang/String;
    .restart local v6    # "buffer":Ljava/io/ByteArrayOutputStream;
    .restart local v7    # "cookie":Ljava/lang/String;
    .restart local v8    # "contentLength":J
    .restart local v10    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v15    # "i":I
    .restart local v19    # "resultByte":[B
    .restart local v20    # "startBoundary":Ljava/lang/String;
    .restart local v25    # "url":Ljava/net/URL;
    :cond_15
    :try_start_9
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 142
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v26

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->byteResult:[B

    .line 145
    .end local v6    # "buffer":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "contentLength":J
    .end local v10    # "cookieList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v19    # "resultByte":[B
    :cond_16
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    const-string v27, "set-cookie"

    invoke-virtual/range {v26 .. v27}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->cookies:Ljava/lang/String;

    .line 147
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/io/InputStream;->close()V

    .line 148
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catch Ljava/net/MalformedURLException; {:try_start_9 .. :try_end_9} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 201
    :goto_5
    :try_start_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_17

    .line 202
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/FileInputStream;->close()V

    .line 203
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 205
    :cond_17
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_18

    .line 206
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedOutputStream;->close()V

    .line 207
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 209
    :cond_18
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v26, v0

    if-eqz v26, :cond_19

    .line 210
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 212
    :cond_19
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    if-eqz v26, :cond_1a

    .line 213
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedReader;->close()V

    .line 214
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 216
    :cond_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    if-eqz v26, :cond_5

    .line 217
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    goto/16 :goto_1

    .line 220
    :catch_5
    move-exception v12

    .line 221
    .restart local v12    # "e":Ljava/io/IOException;
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 152
    .end local v12    # "e":Ljava/io/IOException;
    :cond_1b
    :try_start_b
    sget-object v26, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 153
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    const-string v27, "ResponseCode: "

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v27

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v26

    const-string v27, " - Response Message: "

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v27

    invoke-virtual/range {v26 .. v27}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v26

    invoke-virtual/range {v26 .. v26}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_b
    .catch Ljava/net/MalformedURLException; {:try_start_b .. :try_end_b} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_b .. :try_end_b} :catch_1
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_b .. :try_end_b} :catch_3
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_6
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto/16 :goto_5

    .line 165
    .end local v5    # "boundary":Ljava/lang/String;
    .end local v7    # "cookie":Ljava/lang/String;
    .end local v15    # "i":I
    .end local v20    # "startBoundary":Ljava/lang/String;
    .end local v25    # "url":Ljava/net/URL;
    :catch_6
    move-exception v12

    .line 166
    .restart local v12    # "e":Ljava/io/IOException;
    :try_start_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v26

    if-eqz v26, :cond_1e

    .line 168
    new-instance v14, Ljava/io/BufferedReader;

    new-instance v26, Ljava/io/InputStreamReader;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v27

    invoke-direct/range {v26 .. v27}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v27, 0x2000

    move-object/from16 v0, v26

    move/from16 v1, v27

    invoke-direct {v14, v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 170
    .local v14, "errorReader":Ljava/io/BufferedReader;
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 172
    :goto_6
    :try_start_d
    invoke-virtual {v14}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v16

    .local v16, "line":Ljava/lang/String;
    if-eqz v16, :cond_1d

    .line 173
    invoke-virtual/range {p0 .. p0}, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->isCancelled()Z

    move-result v26

    if-eqz v26, :cond_23

    .line 174
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    if-eqz v26, :cond_1c

    .line 175
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 177
    :cond_1c
    new-instance v26, Ljava/lang/StringBuilder;

    invoke-direct/range {v26 .. v26}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_9
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 187
    :cond_1d
    if-eqz v14, :cond_1e

    .line 188
    :try_start_e
    invoke-virtual {v14}, Ljava/io/BufferedReader;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_c
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 194
    .end local v14    # "errorReader":Ljava/io/BufferedReader;
    .end local v16    # "line":Ljava/lang/String;
    :cond_1e
    :goto_7
    :try_start_f
    sget-object v26, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 195
    invoke-virtual {v12}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;

    .line 196
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    .line 201
    :try_start_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_1f

    .line 202
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/FileInputStream;->close()V

    .line 203
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 205
    :cond_1f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    if-eqz v26, :cond_20

    .line 206
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedOutputStream;->close()V

    .line 207
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 209
    :cond_20
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v26, v0

    if-eqz v26, :cond_21

    .line 210
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 212
    :cond_21
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    if-eqz v26, :cond_22

    .line 213
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedReader;->close()V

    .line 214
    const/16 v26, 0x0

    move-object/from16 v0, v26

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 216
    :cond_22
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    if-eqz v26, :cond_5

    .line 217
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v26, v0

    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_7

    goto/16 :goto_1

    .line 220
    :catch_7
    move-exception v12

    .line 221
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 220
    .local v12, "e":Ljava/net/MalformedURLException;
    :catch_8
    move-exception v12

    .line 221
    .local v12, "e":Ljava/io/IOException;
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1

    .line 180
    .restart local v14    # "errorReader":Ljava/io/BufferedReader;
    .restart local v16    # "line":Ljava/lang/String;
    :cond_23
    :try_start_11
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v26, v0

    move-object/from16 v0, v26

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_9
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    goto/16 :goto_6

    .line 182
    .end local v16    # "line":Ljava/lang/String;
    :catch_9
    move-exception v13

    .line 183
    .local v13, "e1":Ljava/io/IOException;
    :try_start_12
    sget-object v26, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 184
    invoke-virtual {v13}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v26

    move-object/from16 v0, v26

    move-object/from16 v1, v24

    iput-object v0, v1, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 187
    if-eqz v14, :cond_1e

    .line 188
    :try_start_13
    invoke-virtual {v14}, Ljava/io/BufferedReader;->close()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_a
    .catchall {:try_start_13 .. :try_end_13} :catchall_1

    goto/16 :goto_7

    .line 189
    :catch_a
    move-exception v26

    goto/16 :goto_7

    .line 186
    .end local v13    # "e1":Ljava/io/IOException;
    :catchall_0
    move-exception v26

    .line 187
    if-eqz v14, :cond_24

    .line 188
    :try_start_14
    invoke-virtual {v14}, Ljava/io/BufferedReader;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_d
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    .line 191
    :cond_24
    :goto_8
    :try_start_15
    throw v26
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_1

    .line 200
    .end local v12    # "e":Ljava/io/IOException;
    .end local v14    # "errorReader":Ljava/io/BufferedReader;
    :catchall_1
    move-exception v26

    .line 201
    :try_start_16
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v27, v0

    if-eqz v27, :cond_25

    .line 202
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Ljava/io/FileInputStream;->close()V

    .line 203
    const/16 v27, 0x0

    move-object/from16 v0, v27

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->uploadFileReader:Ljava/io/FileInputStream;

    .line 205
    :cond_25
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v27, v0

    if-eqz v27, :cond_26

    .line 206
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Ljava/io/BufferedOutputStream;->close()V

    .line 207
    const/16 v27, 0x0

    move-object/from16 v0, v27

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->out:Ljava/io/BufferedOutputStream;

    .line 209
    :cond_26
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    move-object/from16 v27, v0

    if-eqz v27, :cond_27

    .line 210
    const/16 v27, 0x0

    move-object/from16 v0, v27

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->builder:Ljava/lang/StringBuilder;

    .line 212
    :cond_27
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v27, v0

    if-eqz v27, :cond_28

    .line 213
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Ljava/io/BufferedReader;->close()V

    .line 214
    const/16 v27, 0x0

    move-object/from16 v0, v27

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->input:Ljava/io/BufferedReader;

    .line 216
    :cond_28
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v27, v0

    if-eqz v27, :cond_29

    .line 217
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_b

    .line 222
    :cond_29
    :goto_9
    throw v26

    .line 220
    :catch_b
    move-exception v12

    .line 221
    .restart local v12    # "e":Ljava/io/IOException;
    invoke-virtual {v12}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_9

    .line 189
    .restart local v14    # "errorReader":Ljava/io/BufferedReader;
    .restart local v16    # "line":Ljava/lang/String;
    :catch_c
    move-exception v26

    goto/16 :goto_7

    .end local v16    # "line":Ljava/lang/String;
    :catch_d
    move-exception v27

    goto :goto_8
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 25
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->doInBackground([Ljava/lang/String;)Lcom/lego/android/sdk/core/TransportResult;

    move-result-object v0

    return-object v0
.end method

.method protected onCancelled()V
    .locals 1

    .prologue
    .line 267
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    .line 268
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    if-eqz v0, :cond_0

    .line 269
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    invoke-interface {v0}, Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;->onNotifyCallerOnRequestCancelled()V

    .line 270
    :cond_0
    return-void
.end method

.method protected onPostExecute(Lcom/lego/android/sdk/core/TransportResult;)V
    .locals 3
    .param p1, "result"    # Lcom/lego/android/sdk/core/TransportResult;

    .prologue
    .line 232
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    if-eqz v0, :cond_0

    .line 234
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 235
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->myconnection:Ljava/net/HttpURLConnection;

    .line 237
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 239
    iget-object v0, p1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    if-eqz v0, :cond_1

    .line 240
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    iget-object v1, p1, Lcom/lego/android/sdk/core/TransportResult;->error:Lcom/lego/android/sdk/core/ConnectionErrors;

    iget-object v2, p1, Lcom/lego/android/sdk/core/TransportResult;->errorMessage:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;->onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 246
    :cond_0
    :goto_0
    return-void

    .line 243
    :cond_1
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    iget-object v1, p1, Lcom/lego/android/sdk/core/TransportResult;->byteResult:[B

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;->onNotifyCallerOnPostExecute([B)V

    goto :goto_0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 25
    check-cast p1, Lcom/lego/android/sdk/core/TransportResult;

    invoke-virtual {p0, p1}, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->onPostExecute(Lcom/lego/android/sdk/core/TransportResult;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Lcom/lego/android/sdk/core/TransportProgress;)V
    .locals 7
    .param p1, "values"    # [Lcom/lego/android/sdk/core/TransportProgress;

    .prologue
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    .line 250
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 252
    iget-object v2, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    instance-of v2, v2, Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;

    if-eqz v2, :cond_0

    .line 253
    iget-object v1, p0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->req:Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;

    check-cast v1, Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;

    .line 255
    .local v1, "r":Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;
    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/sdk/core/TransportProgress;->recievedContentLength:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    aget-object v2, p1, v6

    iget-wide v2, v2, Lcom/lego/android/sdk/core/TransportProgress;->totalContentLength:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 256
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

    .line 257
    .local v0, "percentage":I
    aget-object v2, p1, v6

    iget-object v2, v2, Lcom/lego/android/sdk/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    invoke-interface {v1, v2, v0}, Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;->onNotifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V

    .line 263
    .end local v0    # "percentage":I
    .end local v1    # "r":Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;
    :cond_0
    return-void
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 25
    check-cast p1, [Lcom/lego/android/sdk/core/TransportProgress;

    invoke-virtual {p0, p1}, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->onProgressUpdate([Lcom/lego/android/sdk/core/TransportProgress;)V

    return-void
.end method

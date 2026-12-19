.class Lcom/qihoo/appstore/crash/MultipartUtility;
.super Ljava/lang/Object;
.source "MultipartUtility.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qihoo/appstore/crash/MultipartUtility$UploadCallback;
    }
.end annotation


# instance fields
.field private httpConn:Ljava/net/HttpURLConnection;

.field private listener:Lcom/qihoo/appstore/crash/MultipartUtility$UploadCallback;

.field private outputStream:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/qihoo/appstore/crash/MultipartUtility$UploadCallback;)V
    .locals 4
    .param p1, "requestURL"    # Ljava/lang/String;
    .param p2, "listener"    # Lcom/qihoo/appstore/crash/MultipartUtility$UploadCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p2, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->listener:Lcom/qihoo/appstore/crash/MultipartUtility$UploadCallback;

    .line 17
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 18
    .local v0, "url":Ljava/net/URL;
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    iput-object v1, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    .line 19
    iget-object v1, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 20
    iget-object v1, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 21
    iget-object v1, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 22
    iget-object v1, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    const-string v2, "http.useragent"

    const-string v3, "http.agent"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    iget-object v1, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    const-string v2, "User-Agent"

    const-string v3, "http.agent"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    iget-object v1, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    iput-object v1, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->outputStream:Ljava/io/OutputStream;

    .line 25
    return-void
.end method


# virtual methods
.method finish()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 51
    const/4 v4, 0x0

    .line 53
    .local v4, "response":Ljava/lang/String;
    iget-object v6, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    .line 54
    .local v5, "status":I
    const/16 v6, 0xc8

    if-ne v5, v6, :cond_4

    const/4 v3, 0x1

    .line 55
    .local v3, "isSuccess":Z
    :goto_0
    if-eqz v3, :cond_2

    .line 56
    iget-object v6, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 57
    .local v1, "in":Ljava/io/InputStream;
    iget-object v6, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v0

    .line 58
    .local v0, "encoding":Ljava/lang/String;
    if-nez v0, :cond_0

    const-string v0, "UTF-8"

    .line 60
    :cond_0
    const-string v6, "gzip"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 61
    new-instance v2, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v2, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .end local v1    # "in":Ljava/io/InputStream;
    .local v2, "in":Ljava/io/InputStream;
    move-object v1, v2

    .line 64
    .end local v2    # "in":Ljava/io/InputStream;
    .restart local v1    # "in":Ljava/io/InputStream;
    :cond_1
    iget-object v6, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->httpConn:Ljava/net/HttpURLConnection;

    const-string v7, "charset"

    invoke-virtual {v6, v7}, Ljava/net/HttpURLConnection;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/qihoo/appstore/updatelib/IOUtils;->toString(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 67
    .end local v0    # "encoding":Ljava/lang/String;
    .end local v1    # "in":Ljava/io/InputStream;
    :cond_2
    iget-object v6, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->listener:Lcom/qihoo/appstore/crash/MultipartUtility$UploadCallback;

    if-eqz v6, :cond_3

    .line 68
    iget-object v6, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->listener:Lcom/qihoo/appstore/crash/MultipartUtility$UploadCallback;

    invoke-interface {v6, v4, v3}, Lcom/qihoo/appstore/crash/MultipartUtility$UploadCallback;->onFinish(Ljava/lang/String;Z)V

    .line 70
    :cond_3
    return-void

    .line 54
    .end local v3    # "isSuccess":Z
    :cond_4
    const/4 v3, 0x0

    goto :goto_0
.end method

.method upload(Ljava/io/File;Ljava/lang/String;)V
    .locals 7
    .param p1, "file"    # Ljava/io/File;
    .param p2, "key"    # Ljava/lang/String;

    .prologue
    .line 29
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 30
    const/4 v2, 0x0

    .line 32
    .local v2, "in":Ljava/io/BufferedInputStream;
    :try_start_0
    iget-object v5, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/OutputStream;->write([B)V

    .line 33
    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    .end local v2    # "in":Ljava/io/BufferedInputStream;
    .local v3, "in":Ljava/io/BufferedInputStream;
    const/16 v5, 0x2000

    :try_start_1
    new-array v0, v5, [B

    .line 36
    .local v0, "buffer":[B
    :goto_0
    invoke-virtual {v3, v0}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v4

    .local v4, "read":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    .line 37
    iget-object v5, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->outputStream:Ljava/io/OutputStream;

    const/4 v6, 0x0

    invoke-virtual {v5, v0, v6, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 39
    .end local v0    # "buffer":[B
    .end local v4    # "read":I
    :catch_0
    move-exception v1

    move-object v2, v3

    .line 40
    .end local v3    # "in":Ljava/io/BufferedInputStream;
    .local v1, "e":Ljava/io/FileNotFoundException;
    .restart local v2    # "in":Ljava/io/BufferedInputStream;
    :goto_1
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 44
    invoke-static {v2}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 45
    iget-object v5, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->outputStream:Ljava/io/OutputStream;

    invoke-static {v5}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 48
    .end local v1    # "e":Ljava/io/FileNotFoundException;
    .end local v2    # "in":Ljava/io/BufferedInputStream;
    :cond_0
    :goto_2
    return-void

    .line 44
    .restart local v0    # "buffer":[B
    .restart local v3    # "in":Ljava/io/BufferedInputStream;
    .restart local v4    # "read":I
    :cond_1
    invoke-static {v3}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 45
    iget-object v5, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->outputStream:Ljava/io/OutputStream;

    invoke-static {v5}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_2

    .line 41
    .end local v0    # "buffer":[B
    .end local v3    # "in":Ljava/io/BufferedInputStream;
    .end local v4    # "read":I
    .restart local v2    # "in":Ljava/io/BufferedInputStream;
    :catch_1
    move-exception v1

    .line 42
    .local v1, "e":Ljava/io/IOException;
    :goto_3
    :try_start_3
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 44
    invoke-static {v2}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 45
    iget-object v5, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->outputStream:Ljava/io/OutputStream;

    invoke-static {v5}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_2

    .line 44
    .end local v1    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v5

    :goto_4
    invoke-static {v2}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 45
    iget-object v6, p0, Lcom/qihoo/appstore/crash/MultipartUtility;->outputStream:Ljava/io/OutputStream;

    invoke-static {v6}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw v5

    .line 44
    .end local v2    # "in":Ljava/io/BufferedInputStream;
    .restart local v3    # "in":Ljava/io/BufferedInputStream;
    :catchall_1
    move-exception v5

    move-object v2, v3

    .end local v3    # "in":Ljava/io/BufferedInputStream;
    .restart local v2    # "in":Ljava/io/BufferedInputStream;
    goto :goto_4

    .line 41
    .end local v2    # "in":Ljava/io/BufferedInputStream;
    .restart local v3    # "in":Ljava/io/BufferedInputStream;
    :catch_2
    move-exception v1

    move-object v2, v3

    .end local v3    # "in":Ljava/io/BufferedInputStream;
    .restart local v2    # "in":Ljava/io/BufferedInputStream;
    goto :goto_3

    .line 39
    :catch_3
    move-exception v1

    goto :goto_1
.end method

.class public Lcom/qihoo/appstore/updatelib/HttpHelper;
.super Ljava/lang/Object;
.source "HttpHelper.java"


# static fields
.field private static final DEFAULT_TIMEOUT:I = 0xea60

.field private static final HTTP_REQUESTED_RANGE_NOT_SATISFIABLE:I = 0x1a0

.field private static final IS_DEBUG:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "requestUrl"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x0

    .line 95
    invoke-static {p1}, Lcom/qihoo/appstore/updatelib/HttpHelper;->getUrlConnection(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 97
    .local v0, "conn":Ljava/net/HttpURLConnection;
    if-eqz v0, :cond_0

    .line 100
    :try_start_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    .line 102
    .local v5, "responseCode":I
    const/16 v7, 0xc8

    if-eq v7, v5, :cond_1

    .line 103
    new-instance v7, Ljava/io/IOException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "The status code of http is not SC_OK(200):"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ",\r\n\turl="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v7

    .line 116
    .end local v5    # "responseCode":I
    :catch_0
    move-exception v1

    .line 124
    :cond_0
    :goto_0
    return-object v6

    .line 107
    .restart local v5    # "responseCode":I
    :cond_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 108
    .local v3, "in":Ljava/io/InputStream;
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v2

    .line 109
    .local v2, "encoding":Ljava/lang/String;
    if-nez v2, :cond_2

    const-string v2, "UTF-8"

    .line 111
    :cond_2
    const-string v7, "gzip"

    invoke-virtual {v2, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 112
    new-instance v4, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v4, v3}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .end local v3    # "in":Ljava/io/InputStream;
    .local v4, "in":Ljava/io/InputStream;
    move-object v3, v4

    .line 115
    .end local v4    # "in":Ljava/io/InputStream;
    .restart local v3    # "in":Ljava/io/InputStream;
    :cond_3
    const-string v7, "charset"

    invoke-virtual {v0, v7}, Ljava/net/HttpURLConnection;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Lcom/qihoo/appstore/updatelib/IOUtils;->toString(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v6

    goto :goto_0
.end method

.method public static get(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;Lcom/qihoo/appstore/updatelib/ProgressListener;)Ljava/lang/String;
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "requestUrl"    # Ljava/lang/String;
    .param p2, "dstFile"    # Ljava/io/File;
    .param p3, "listener"    # Lcom/qihoo/appstore/updatelib/ProgressListener;

    .prologue
    const-wide/16 v6, 0x0

    const/4 v3, 0x0

    const/16 v8, 0xc8

    .line 129
    invoke-static {p1}, Lcom/qihoo/appstore/updatelib/HttpHelper;->getUrlConnection(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 130
    .local v0, "conn":Ljava/net/HttpURLConnection;
    if-eqz p3, :cond_0

    .line 131
    const-wide/16 v4, 0x64

    invoke-interface {p3, v6, v7, v4, v5}, Lcom/qihoo/appstore/updatelib/ProgressListener;->onProgressChanged(JJ)V

    .line 134
    :cond_0
    if-eqz v0, :cond_4

    .line 137
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v4, v4, v6

    if-lez v4, :cond_1

    .line 138
    const-string v4, "RANGE"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "bytes="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 146
    .local v2, "responseCode":I
    const/16 v4, 0x1a0

    if-ne v2, v4, :cond_3

    .line 147
    if-eqz p2, :cond_2

    .line 148
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 150
    :cond_2
    const/4 v2, -0x1

    .line 151
    invoke-static {p1}, Lcom/qihoo/appstore/updatelib/HttpHelper;->getUrlConnection(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 152
    if-eqz v0, :cond_3

    .line 153
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 157
    :cond_3
    if-eq v2, v8, :cond_5

    const/16 v4, 0xce

    if-eq v2, v4, :cond_5

    .line 158
    new-instance v4, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "The status code of http is not SC_OK(200) or PARTIAL_CONTENT(206):"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",\r\n\turl="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 174
    .end local v2    # "responseCode":I
    :catch_0
    move-exception v1

    .line 182
    :cond_4
    :goto_0
    return-object v3

    .line 163
    .restart local v2    # "responseCode":I
    :cond_5
    if-ne v2, v8, :cond_6

    .line 164
    if-eqz p2, :cond_6

    .line 165
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 169
    :cond_6
    invoke-static {v0, p2, p3}, Lcom/qihoo/appstore/updatelib/HttpHelper;->transferData(Ljava/net/HttpURLConnection;Ljava/io/File;Lcom/qihoo/appstore/updatelib/ProgressListener;)V

    .line 171
    if-eqz p2, :cond_4

    .line 172
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    goto :goto_0
.end method

.method private static getProxy()Ljava/net/Proxy;
    .locals 5

    .prologue
    .line 248
    invoke-static {}, Landroid/net/Proxy;->getDefaultHost()Ljava/lang/String;

    move-result-object v0

    .line 249
    .local v0, "host":Ljava/lang/String;
    invoke-static {}, Landroid/net/Proxy;->getDefaultPort()I

    move-result v1

    .line 250
    .local v1, "port":I
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    if-gtz v1, :cond_1

    .line 251
    :cond_0
    const/4 v3, 0x0

    .line 254
    :goto_0
    return-object v3

    .line 253
    :cond_1
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-direct {v2, v0, v1}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    .line 254
    .local v2, "sa":Ljava/net/SocketAddress;
    new-instance v3, Ljava/net/Proxy;

    sget-object v4, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    invoke-direct {v3, v4, v2}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    goto :goto_0
.end method

.method static getReslUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "requestUrl"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 63
    invoke-static {p1}, Lcom/qihoo/appstore/updatelib/HttpHelper;->getUrlConnection(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 65
    .local v0, "conn":Ljava/net/HttpURLConnection;
    if-eqz v0, :cond_2

    .line 67
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 71
    :try_start_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    .line 79
    .local v3, "responseCode":I
    const/16 v4, 0x12e

    if-eq v4, v3, :cond_1

    .line 91
    .end local v3    # "responseCode":I
    .end local p1    # "requestUrl":Ljava/lang/String;
    :cond_0
    :goto_0
    return-object p1

    .line 72
    .restart local p1    # "requestUrl":Ljava/lang/String;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/io/IOException;
    move-object p1, v2

    .line 76
    goto :goto_0

    .line 83
    .end local v1    # "e":Ljava/io/IOException;
    .restart local v3    # "responseCode":I
    :cond_1
    const-string v4, "Location"

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 84
    .local v2, "location":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    move-object p1, v2

    .line 88
    goto :goto_0

    .end local v2    # "location":Ljava/lang/String;
    .end local v3    # "responseCode":I
    :cond_2
    move-object p1, v2

    .line 91
    goto :goto_0
.end method

.method private static getUrlConnection(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 7
    .param p0, "requestUrl"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    .line 29
    :try_start_0
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .local v3, "url":Ljava/net/URL;
    :try_start_1
    invoke-static {}, Lcom/qihoo/appstore/updatelib/HttpHelper;->getProxy()Ljava/net/Proxy;

    move-result-object v2

    .line 40
    .local v2, "mProxy":Ljava/net/Proxy;
    if-eqz v2, :cond_1

    .line 41
    invoke-virtual {v3, v2}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 45
    .local v0, "conn":Ljava/net/HttpURLConnection;
    :goto_0
    const v5, 0xea60

    invoke-virtual {v0, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 46
    const v5, 0xea60

    invoke-virtual {v0, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 47
    const-string v5, "Accept-Encoding"

    const-string v6, "gzip"

    invoke-virtual {v0, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 49
    const-string v5, "User-Agent"

    invoke-virtual {v0, v5}, Ljava/net/HttpURLConnection;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_0

    .line 50
    const-string v5, "User-Agent"

    const-string v6, "http.agent"

    invoke-static {v6}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    .end local v0    # "conn":Ljava/net/HttpURLConnection;
    .end local v2    # "mProxy":Ljava/net/Proxy;
    .end local v3    # "url":Ljava/net/URL;
    :cond_0
    :goto_1
    return-object v0

    .line 30
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/net/MalformedURLException;
    move-object v0, v4

    .line 34
    goto :goto_1

    .line 43
    .end local v1    # "e":Ljava/net/MalformedURLException;
    .restart local v2    # "mProxy":Ljava/net/Proxy;
    .restart local v3    # "url":Ljava/net/URL;
    :cond_1
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .restart local v0    # "conn":Ljava/net/HttpURLConnection;
    goto :goto_0

    .line 52
    .end local v0    # "conn":Ljava/net/HttpURLConnection;
    .end local v2    # "mProxy":Ljava/net/Proxy;
    :catch_1
    move-exception v1

    .local v1, "e":Ljava/io/IOException;
    move-object v0, v4

    .line 56
    goto :goto_1
.end method

.method private static transferData(Ljava/net/HttpURLConnection;Ljava/io/File;Lcom/qihoo/appstore/updatelib/ProgressListener;)V
    .locals 22
    .param p0, "conn"    # Ljava/net/HttpURLConnection;
    .param p1, "dstFile"    # Ljava/io/File;
    .param p2, "listener"    # Lcom/qihoo/appstore/updatelib/ProgressListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 188
    const/4 v14, 0x0

    .line 190
    .local v14, "isApk":Z
    invoke-virtual/range {p0 .. p0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v12

    .line 191
    .local v12, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    if-eqz v12, :cond_1

    .line 192
    invoke-interface {v12}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v18

    invoke-interface/range {v18 .. v18}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .local v13, "i$":Ljava/util/Iterator;
    :cond_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_1

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 193
    .local v9, "header":Ljava/lang/String;
    if-eqz v9, :cond_0

    const-string v18, "text"

    move-object/from16 v0, v18

    invoke-virtual {v9, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_0

    .line 194
    const/4 v14, 0x1

    .line 200
    .end local v9    # "header":Ljava/lang/String;
    .end local v13    # "i$":Ljava/util/Iterator;
    :cond_1
    const/4 v4, 0x0

    .line 201
    .local v4, "bin":Ljava/io/BufferedInputStream;
    const/4 v6, 0x0

    .line 203
    .local v6, "bout":Ljava/io/BufferedOutputStream;
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v18

    if-eqz v18, :cond_5

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v10

    .line 204
    .local v10, "hasRead":J
    :goto_0
    invoke-virtual/range {p0 .. p0}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v18

    move/from16 v0, v18

    int-to-long v0, v0

    move-wide/from16 v18, v0

    add-long v16, v10, v18

    .line 206
    .local v16, "total":J
    if-eqz p2, :cond_2

    .line 207
    move-object/from16 v0, p2

    move-wide/from16 v1, v16

    invoke-interface {v0, v10, v11, v1, v2}, Lcom/qihoo/appstore/updatelib/ProgressListener;->onProgressChanged(JJ)V

    .line 210
    :cond_2
    new-instance v7, Ljava/io/BufferedOutputStream;

    new-instance v18, Ljava/io/FileOutputStream;

    const/16 v19, 0x1

    move-object/from16 v0, v18

    move-object/from16 v1, p1

    move/from16 v2, v19

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    move-object/from16 v0, v18

    invoke-direct {v7, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 211
    .end local v6    # "bout":Ljava/io/BufferedOutputStream;
    .local v7, "bout":Ljava/io/BufferedOutputStream;
    :try_start_1
    new-instance v5, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p0 .. p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-direct {v5, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 212
    .end local v4    # "bin":Ljava/io/BufferedInputStream;
    .local v5, "bin":Ljava/io/BufferedInputStream;
    const/16 v18, 0x2000

    :try_start_2
    move/from16 v0, v18

    new-array v8, v0, [B

    .line 215
    .local v8, "buffer":[B
    :cond_3
    :goto_1
    invoke-virtual {v5, v8}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v15

    .local v15, "read":I
    const/16 v18, -0x1

    move/from16 v0, v18

    if-eq v15, v0, :cond_6

    .line 216
    const/16 v18, 0x0

    move/from16 v0, v18

    invoke-virtual {v7, v8, v0, v15}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 217
    int-to-long v0, v15

    move-wide/from16 v18, v0

    add-long v10, v10, v18

    .line 218
    if-eqz p2, :cond_3

    .line 219
    move-object/from16 v0, p2

    move-wide/from16 v1, v16

    invoke-interface {v0, v10, v11, v1, v2}, Lcom/qihoo/appstore/updatelib/ProgressListener;->onProgressChanged(JJ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 230
    .end local v8    # "buffer":[B
    .end local v15    # "read":I
    :catchall_0
    move-exception v18

    move-object v6, v7

    .end local v7    # "bout":Ljava/io/BufferedOutputStream;
    .restart local v6    # "bout":Ljava/io/BufferedOutputStream;
    move-object v4, v5

    .line 231
    .end local v5    # "bin":Ljava/io/BufferedInputStream;
    .end local v10    # "hasRead":J
    .end local v16    # "total":J
    .restart local v4    # "bin":Ljava/io/BufferedInputStream;
    :goto_2
    if-eqz v6, :cond_4

    .line 232
    :try_start_3
    invoke-virtual {v6}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 239
    :cond_4
    invoke-static {v6}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 242
    :goto_3
    invoke-static {v4}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw v18

    .line 203
    :cond_5
    const-wide/16 v10, 0x0

    goto :goto_0

    .line 222
    .end local v4    # "bin":Ljava/io/BufferedInputStream;
    .end local v6    # "bout":Ljava/io/BufferedOutputStream;
    .restart local v5    # "bin":Ljava/io/BufferedInputStream;
    .restart local v7    # "bout":Ljava/io/BufferedOutputStream;
    .restart local v8    # "buffer":[B
    .restart local v10    # "hasRead":J
    .restart local v15    # "read":I
    .restart local v16    # "total":J
    :cond_6
    :try_start_4
    invoke-virtual {v7}, Ljava/io/BufferedOutputStream;->flush()V

    .line 224
    if-eqz v14, :cond_7

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v18

    const-wide/16 v20, 0x1400

    cmp-long v18, v18, v20

    if-gez v18, :cond_7

    .line 226
    new-instance v18, Ljava/io/IOException;

    const-string v19, "\u670d\u52a1\u5668\u8fd4\u56de\u7684\u4e0d\u662f\u4e00\u4e2aapk\u6587\u4ef6"

    invoke-direct/range {v18 .. v19}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v18
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 231
    :cond_7
    if-eqz v7, :cond_8

    .line 232
    :try_start_5
    invoke-virtual {v7}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 239
    :cond_8
    invoke-static {v7}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 242
    :goto_4
    invoke-static {v5}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 244
    return-void

    .line 234
    :catch_0
    move-exception v18

    .line 239
    invoke-static {v7}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_4

    :catchall_1
    move-exception v18

    invoke-static {v7}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw v18

    .line 234
    .end local v5    # "bin":Ljava/io/BufferedInputStream;
    .end local v7    # "bout":Ljava/io/BufferedOutputStream;
    .end local v8    # "buffer":[B
    .end local v10    # "hasRead":J
    .end local v15    # "read":I
    .end local v16    # "total":J
    .restart local v4    # "bin":Ljava/io/BufferedInputStream;
    .restart local v6    # "bout":Ljava/io/BufferedOutputStream;
    :catch_1
    move-exception v19

    .line 239
    invoke-static {v6}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_3

    :catchall_2
    move-exception v18

    invoke-static {v6}, Lcom/qihoo/appstore/updatelib/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw v18

    .line 230
    :catchall_3
    move-exception v18

    goto :goto_2

    .end local v6    # "bout":Ljava/io/BufferedOutputStream;
    .restart local v7    # "bout":Ljava/io/BufferedOutputStream;
    .restart local v10    # "hasRead":J
    .restart local v16    # "total":J
    :catchall_4
    move-exception v18

    move-object v6, v7

    .end local v7    # "bout":Ljava/io/BufferedOutputStream;
    .restart local v6    # "bout":Ljava/io/BufferedOutputStream;
    goto :goto_2
.end method

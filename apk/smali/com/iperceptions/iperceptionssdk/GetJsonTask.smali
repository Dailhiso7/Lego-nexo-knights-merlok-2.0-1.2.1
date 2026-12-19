.class Lcom/iperceptions/iperceptionssdk/GetJsonTask;
.super Landroid/os/AsyncTask;
.source "GetJsonTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private options:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet",
            "<",
            "Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/EnumSet;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet",
            "<",
            "Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 23
    .local p1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;>;"
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 24
    if-nez p1, :cond_0

    .line 25
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->DEFAULT:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    invoke-static {v0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p1

    .line 27
    :cond_0
    iput-object p1, p0, Lcom/iperceptions/iperceptionssdk/GetJsonTask;->options:Ljava/util/EnumSet;

    .line 28
    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 19
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/iperceptions/iperceptionssdk/GetJsonTask;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "param"    # [Ljava/lang/String;

    .prologue
    .line 33
    array-length v9, p1

    const/4 v10, 0x2

    if-ne v9, v10, :cond_3

    .line 34
    const/4 v6, 0x0

    .line 36
    .local v6, "url":Ljava/net/URL;
    const/4 v9, 0x0

    :try_start_0
    aget-object v9, p1, v9

    const-string v10, "//"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 38
    const/4 v9, 0x0

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "https:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/4 v11, 0x0

    aget-object v11, p1, v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, p1, v9

    .line 40
    :cond_0
    new-instance v7, Ljava/net/URL;

    const/4 v9, 0x0

    aget-object v9, p1, v9

    invoke-direct {v7, v9}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v6    # "url":Ljava/net/URL;
    .local v7, "url":Ljava/net/URL;
    move-object v6, v7

    .line 46
    .end local v7    # "url":Ljava/net/URL;
    .restart local v6    # "url":Ljava/net/URL;
    :goto_0
    const/4 v8, 0x0

    .line 48
    .local v8, "urlConnection":Ljava/net/HttpURLConnection;
    :try_start_1
    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v9

    move-object v0, v9

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v8, v0

    .line 49
    const/16 v9, 0x1388

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 50
    const/4 v9, 0x1

    aget-object v9, p1, v9

    const-string v10, "withHeaders"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 51
    const-string v9, "Accept"

    const-string v10, "application/json"

    invoke-virtual {v8, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    const-string v9, "Content-Type"

    const-string v10, "application/json; charset=UTF-8"

    invoke-virtual {v8, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    const-string v9, "SecurityToken"

    .line 56
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getInstance()Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-result-object v10

    iget-object v10, v10, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->apiToken:Ljava/lang/String;

    .line 55
    invoke-virtual {v8, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    const-string v9, "Version"

    .line 58
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getSdkVersion()Ljava/lang/String;

    move-result-object v10

    .line 57
    invoke-virtual {v8, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    :cond_1
    new-instance v3, Ljava/io/BufferedInputStream;

    .line 61
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v3, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 62
    .local v3, "is":Ljava/io/InputStream;
    new-instance v4, Ljava/io/InputStreamReader;

    const-string v9, "UTF-8"

    invoke-direct {v4, v3, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 63
    .local v4, "isr":Ljava/io/InputStreamReader;
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 64
    .local v1, "br":Ljava/io/BufferedReader;
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    .line 65
    .local v5, "response":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 66
    invoke-virtual {v4}, Ljava/io/InputStreamReader;->close()V

    .line 67
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 74
    if-eqz v8, :cond_2

    .line 75
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 79
    .end local v1    # "br":Ljava/io/BufferedReader;
    .end local v3    # "is":Ljava/io/InputStream;
    .end local v4    # "isr":Ljava/io/InputStreamReader;
    .end local v5    # "response":Ljava/lang/String;
    .end local v6    # "url":Ljava/net/URL;
    .end local v8    # "urlConnection":Ljava/net/HttpURLConnection;
    :cond_2
    :goto_1
    return-object v5

    .line 41
    .restart local v6    # "url":Ljava/net/URL;
    :catch_0
    move-exception v2

    .line 42
    .local v2, "e":Ljava/net/MalformedURLException;
    const-string v9, "iPerceptions SDK"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Url Error : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v2}, Ljava/net/MalformedURLException;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 70
    .end local v2    # "e":Ljava/net/MalformedURLException;
    .restart local v8    # "urlConnection":Ljava/net/HttpURLConnection;
    :catch_1
    move-exception v2

    .line 71
    .local v2, "e":Ljava/io/IOException;
    :try_start_2
    const-string v9, "iPerceptions SDK"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Network error : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 74
    if-eqz v8, :cond_3

    .line 75
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 79
    .end local v2    # "e":Ljava/io/IOException;
    .end local v6    # "url":Ljava/net/URL;
    .end local v8    # "urlConnection":Ljava/net/HttpURLConnection;
    :cond_3
    const-string v5, ""

    goto :goto_1

    .line 74
    .restart local v6    # "url":Ljava/net/URL;
    .restart local v8    # "urlConnection":Ljava/net/HttpURLConnection;
    :catchall_0
    move-exception v9

    if-eqz v8, :cond_4

    .line 75
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    throw v9
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 19
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/iperceptions/iperceptionssdk/GetJsonTask;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 10
    .param p1, "result"    # Ljava/lang/String;

    .prologue
    .line 91
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 93
    const-string v6, "ipDef"

    invoke-virtual {p1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 94
    const-string v5, "var ipDef = "

    .line 95
    .local v5, "toBeRemoved":Ljava/lang/String;
    invoke-virtual {p1, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 96
    .local v4, "startPosition":I
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {p1, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 101
    .end local v4    # "startPosition":I
    .end local v5    # "toBeRemoved":Ljava/lang/String;
    :cond_0
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 102
    .local v3, "json":Lorg/json/JSONObject;
    const-string v6, "IsCollectionEvoLive"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 103
    const-string v6, "IsCollectionEvoLive"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 104
    .local v0, "collectionIsLive":Z
    if-eqz v0, :cond_1

    .line 105
    new-instance v6, Lcom/iperceptions/iperceptionssdk/GetJsonTask;

    iget-object v7, p0, Lcom/iperceptions/iperceptionssdk/GetJsonTask;->options:Ljava/util/EnumSet;

    invoke-direct {v6, v7}, Lcom/iperceptions/iperceptionssdk/GetJsonTask;-><init>(Ljava/util/EnumSet;)V

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    const-string v9, "http://api.iperceptions.com/InviteTriggers"

    aput-object v9, v7, v8

    const/4 v8, 0x1

    const-string v9, "withHeaders"

    aput-object v9, v7, v8

    invoke-virtual {v6, v7}, Lcom/iperceptions/iperceptionssdk/GetJsonTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 132
    .end local v0    # "collectionIsLive":Z
    .end local v3    # "json":Lorg/json/JSONObject;
    :cond_1
    :goto_0
    return-void

    .line 109
    .restart local v3    # "json":Lorg/json/JSONObject;
    :cond_2
    const-string v6, "DataUrl"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 110
    const-string v6, "DataUrl"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 111
    .local v1, "dataUrl":Ljava/lang/String;
    const-string v6, "http"

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 112
    new-instance v6, Lcom/iperceptions/iperceptionssdk/GetJsonTask;

    iget-object v7, p0, Lcom/iperceptions/iperceptionssdk/GetJsonTask;->options:Ljava/util/EnumSet;

    invoke-direct {v6, v7}, Lcom/iperceptions/iperceptionssdk/GetJsonTask;-><init>(Ljava/util/EnumSet;)V

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v1, v7, v8

    const/4 v8, 0x1

    const-string v9, ""

    aput-object v9, v7, v8

    invoke-virtual {v6, v7}, Lcom/iperceptions/iperceptionssdk/GetJsonTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 124
    .end local v1    # "dataUrl":Ljava/lang/String;
    .end local v3    # "json":Lorg/json/JSONObject;
    :catch_0
    move-exception v2

    .line 125
    .local v2, "e":Lorg/json/JSONException;
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    .line 126
    const-string v6, "iPerceptions SDK"

    const-string v7, "Parse Invitation Triggers Failed"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 115
    .end local v2    # "e":Lorg/json/JSONException;
    .restart local v3    # "json":Lorg/json/JSONObject;
    :cond_3
    :try_start_1
    const-string v6, "Invites"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 118
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getInstance()Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-result-object v6

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->jsonTriggers:Ljava/lang/String;

    .line 119
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getInstance()Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-result-object v6

    iget-object v6, v6, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    const-string v7, "iPerceptions_JsonTriggers"

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lcom/iperceptions/iperceptionssdk/Config;->setPreferenceJsonTriggers(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getInstance()Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-result-object v6

    iget-object v7, p0, Lcom/iperceptions/iperceptionssdk/GetJsonTask;->options:Ljava/util/EnumSet;

    invoke-virtual {v6, v3, v7}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->evaluateProjectTriggers(Lorg/json/JSONObject;Ljava/util/EnumSet;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 127
    .end local v3    # "json":Lorg/json/JSONObject;
    :catch_1
    move-exception v2

    .line 128
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 129
    const-string v6, "iPerceptions SDK"

    const-string v7, "Get Invitation Triggers Failed"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method protected bridge synthetic onProgressUpdate([Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 19
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/iperceptions/iperceptionssdk/GetJsonTask;->onProgressUpdate([Ljava/lang/Void;)V

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Void;)V
    .locals 1
    .param p1, "value"    # [Ljava/lang/Void;

    .prologue
    .line 84
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    invoke-super {p0, v0}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 85
    return-void
.end method

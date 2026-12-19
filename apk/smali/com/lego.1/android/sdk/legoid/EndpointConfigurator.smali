.class public Lcom/lego/android/sdk/legoid/EndpointConfigurator;
.super Ljava/lang/Object;
.source "EndpointConfigurator.java"

# interfaces
.implements Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;


# instance fields
.field private context:Landroid/content/Context;

.field private handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

.field private observer:Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;

.field private serviceUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p1, "obs"    # Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "serviceUrl"    # Ljava/lang/String;

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->observer:Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;

    .line 36
    iput-object p2, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->context:Landroid/content/Context;

    .line 37
    iput-object p3, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->serviceUrl:Ljava/lang/String;

    .line 40
    invoke-static {p2}, Landroid/webkit/CookieSyncManager;->createInstance(Landroid/content/Context;)Landroid/webkit/CookieSyncManager;

    .line 41
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieSyncManager;->startSync()V

    .line 42
    return-void
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 87
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->cancel(Z)Z

    .line 89
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 5

    .prologue
    .line 49
    sget-object v0, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 51
    .local v0, "experience":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    .line 53
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->serviceUrl:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->serviceUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->serviceUrl:Ljava/lang/String;

    .line 63
    :cond_0
    :goto_0
    new-instance v1, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    iget-object v2, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->serviceUrl:Ljava/lang/String;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;-><init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v1, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    .line 64
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 65
    return-void

    .line 59
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->serviceUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->serviceUrl:Ljava/lang/String;

    goto :goto_0
.end method

.method public onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "errorDetails"    # Ljava/lang/String;

    .prologue
    .line 72
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->observer:Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;->onEndpointConfiguratorRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 73
    return-void
.end method

.method public onNotifyCallerOnPostExecute([B)V
    .locals 9
    .param p1, "arg0"    # [B

    .prologue
    .line 93
    const/4 v5, 0x0

    .line 95
    .local v5, "str":Ljava/lang/String;
    :try_start_0
    new-instance v6, Ljava/lang/String;

    const-string v7, "UTF-8"

    invoke-direct {v6, p1, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v5    # "str":Ljava/lang/String;
    .local v6, "str":Ljava/lang/String;
    move-object v5, v6

    .line 100
    .end local v6    # "str":Ljava/lang/String;
    .restart local v5    # "str":Ljava/lang/String;
    :goto_0
    const/4 v3, 0x0

    .line 102
    .local v3, "jsonobject":Lorg/json/JSONObject;
    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    .end local v3    # "jsonobject":Lorg/json/JSONObject;
    .local v4, "jsonobject":Lorg/json/JSONObject;
    move-object v3, v4

    .line 107
    .end local v4    # "jsonobject":Lorg/json/JSONObject;
    .restart local v3    # "jsonobject":Lorg/json/JSONObject;
    :goto_1
    if-eqz v3, :cond_0

    .line 109
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v7

    invoke-virtual {v7, v5}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->setupHashMapsFromJsonString(Ljava/lang/String;)V

    .line 110
    invoke-static {}, Lcom/lego/android/sdk/core/CoreSettings;->getInstance()Lcom/lego/android/sdk/core/CoreSettings;

    move-result-object v7

    invoke-virtual {v7}, Lcom/lego/android/sdk/core/CoreSettings;->setEndpointIsReady()V

    .line 111
    iget-object v7, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->observer:Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;

    invoke-interface {v7}, Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;->onEndpointConfiguratorComplete()V

    .line 117
    :goto_2
    return-void

    .line 96
    .end local v3    # "jsonobject":Lorg/json/JSONObject;
    :catch_0
    move-exception v1

    .line 97
    .local v1, "e1":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0

    .line 103
    .end local v1    # "e1":Ljava/io/UnsupportedEncodingException;
    .restart local v3    # "jsonobject":Lorg/json/JSONObject;
    :catch_1
    move-exception v0

    .line 104
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_1

    .line 114
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "LegoIDEdpointConfigurator: Could not parse string "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 115
    .local v2, "errString":Ljava/lang/String;
    iget-object v7, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->observer:Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;

    invoke-interface {v7, v2}, Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;->onEndpointConfiguratorFailed(Ljava/lang/String;)V

    goto :goto_2
.end method

.method public onNotifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 80
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->observer:Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;->onEndpointConfiguratorRequestCancelled(Ljava/lang/Boolean;)V

    .line 81
    return-void
.end method

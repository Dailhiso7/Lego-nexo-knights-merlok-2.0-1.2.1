.class public Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;
.super Ljava/lang/Object;
.source "LegoIdEndpointConfigurator.java"

# interfaces
.implements Lcom/lego/android/api/core/IAsyncCaller;


# instance fields
.field private context:Landroid/content/Context;

.field private handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

.field private observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;

.field private serviceUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p1, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "serviceUrl"    # Ljava/lang/String;

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;

    .line 35
    iput-object p2, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->context:Landroid/content/Context;

    .line 36
    iput-object p3, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->serviceUrl:Ljava/lang/String;

    .line 39
    invoke-static {p2}, Landroid/webkit/CookieSyncManager;->createInstance(Landroid/content/Context;)Landroid/webkit/CookieSyncManager;

    .line 40
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieSyncManager;->startSync()V

    .line 41
    return-void
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 86
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/api/core/LegoHTTPGetHandler;->cancel(Z)Z

    .line 88
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 5

    .prologue
    .line 48
    sget-object v0, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 50
    .local v0, "experience":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 52
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->serviceUrl:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 54
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->serviceUrl:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "&experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->serviceUrl:Ljava/lang/String;

    .line 62
    :cond_0
    :goto_0
    new-instance v1, Lcom/lego/android/api/core/LegoHTTPGetHandler;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->serviceUrl:Ljava/lang/String;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/lego/android/api/core/LegoHTTPGetHandler;-><init>(Lcom/lego/android/api/core/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    .line 63
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/lego/android/api/core/LegoHTTPGetHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 64
    return-void

    .line 58
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->serviceUrl:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "?experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->serviceUrl:Ljava/lang/String;

    goto :goto_0
.end method

.method public notifyCallerOnConnectionFailure(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "errorDetails"    # Ljava/lang/String;

    .prologue
    .line 71
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;->onLegoIdEndpointConfiguratorRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V

    .line 72
    return-void
.end method

.method public notifyCallerOnPostExecute([B)V
    .locals 10
    .param p1, "arg0"    # [B

    .prologue
    .line 92
    const/4 v6, 0x0

    .line 94
    .local v6, "str":Ljava/lang/String;
    :try_start_0
    new-instance v7, Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-direct {v7, p1, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v6    # "str":Ljava/lang/String;
    .local v7, "str":Ljava/lang/String;
    move-object v6, v7

    .line 99
    .end local v7    # "str":Ljava/lang/String;
    .restart local v6    # "str":Ljava/lang/String;
    :goto_0
    const/4 v4, 0x0

    .line 101
    .local v4, "jsonobject":Lorg/json/JSONObject;
    :try_start_1
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    .end local v4    # "jsonobject":Lorg/json/JSONObject;
    .local v5, "jsonobject":Lorg/json/JSONObject;
    move-object v4, v5

    .line 106
    .end local v5    # "jsonobject":Lorg/json/JSONObject;
    .restart local v4    # "jsonobject":Lorg/json/JSONObject;
    :goto_1
    if-eqz v4, :cond_0

    .line 108
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v2

    .line 109
    .local v2, "endpointEntries":Lcom/lego/android/api/legoid/LegoIdEndpointEntries;
    invoke-virtual {v2, v6}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->setupHashMapsFromJsonString(Ljava/lang/String;)V

    .line 110
    invoke-static {}, Lcom/lego/android/api/core/CoreSettings;->getInstance()Lcom/lego/android/api/core/CoreSettings;

    move-result-object v8

    invoke-virtual {v8}, Lcom/lego/android/api/core/CoreSettings;->setEndpointIsReady()V

    .line 111
    iget-object v8, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;

    invoke-interface {v8}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;->LEGOIdEndpointconfiguratorIsReady()V

    .line 117
    .end local v2    # "endpointEntries":Lcom/lego/android/api/legoid/LegoIdEndpointEntries;
    :goto_2
    return-void

    .line 95
    .end local v4    # "jsonobject":Lorg/json/JSONObject;
    :catch_0
    move-exception v1

    .line 96
    .local v1, "e1":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0

    .line 102
    .end local v1    # "e1":Ljava/io/UnsupportedEncodingException;
    .restart local v4    # "jsonobject":Lorg/json/JSONObject;
    :catch_1
    move-exception v0

    .line 103
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_1

    .line 114
    .end local v0    # "e":Lorg/json/JSONException;
    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "LegoIDEdpointConfigurator: Could not parse string "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 115
    .local v3, "errString":Ljava/lang/String;
    iget-object v8, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;

    invoke-interface {v8, v3}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;->LEGOIdEndpointconfiguratorFailed(Ljava/lang/String;)V

    goto :goto_2
.end method

.method public notifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 79
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;->onLegoIdEndpointConfiguratorRequestCancelled(Ljava/lang/Boolean;)V

    .line 80
    return-void
.end method

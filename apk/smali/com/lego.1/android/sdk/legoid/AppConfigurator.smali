.class public Lcom/lego/android/sdk/legoid/AppConfigurator;
.super Ljava/lang/Object;
.source "AppConfigurator.java"

# interfaces
.implements Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;
.implements Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;


# instance fields
.field private context:Landroid/content/Context;

.field private handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

.field private obs:Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;

.field private serviceUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p1, "obs"    # Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "appConfigurationUrl"    # Ljava/lang/String;

    .prologue
    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;

    .line 47
    iput-object p2, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->context:Landroid/content/Context;

    .line 48
    iput-object p3, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->serviceUrl:Ljava/lang/String;

    .line 51
    invoke-static {p2}, Landroid/webkit/CookieSyncManager;->createInstance(Landroid/content/Context;)Landroid/webkit/CookieSyncManager;

    .line 52
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieSyncManager;->startSync()V

    .line 53
    return-void
.end method

.method private handleAppConfigurationRequest([B)V
    .locals 6
    .param p1, "request"    # [B

    .prologue
    .line 193
    const/4 v2, 0x0

    .line 195
    .local v2, "str":Ljava/lang/String;
    :try_start_0
    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v3, p1, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v2    # "str":Ljava/lang/String;
    .local v3, "str":Ljava/lang/String;
    move-object v2, v3

    .line 200
    .end local v3    # "str":Ljava/lang/String;
    .restart local v2    # "str":Ljava/lang/String;
    :goto_0
    if-eqz v2, :cond_0

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 201
    invoke-static {}, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->getInstance()Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->setupAppConfigurationHashMap(Ljava/lang/String;)V

    .line 206
    :goto_1
    return-void

    .line 196
    :catch_0
    move-exception v0

    .line 197
    .local v0, "e1":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0

    .line 203
    .end local v0    # "e1":Ljava/io/UnsupportedEncodingException;
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "AppConfigurator: Could not parse string "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 204
    .local v1, "errString":Ljava/lang/String;
    iget-object v4, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;

    invoke-interface {v4, v1}, Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;->onAppConfiguratorFailed(Ljava/lang/String;)V

    goto :goto_1
.end method

.method private handleLegoEndpointSetup()V
    .locals 6

    .prologue
    .line 210
    invoke-static {}, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->getInstance()Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;

    move-result-object v5

    invoke-virtual {v5}, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->getLegoIdEndpoints()Ljava/util/HashMap;

    move-result-object v4

    .line 212
    .local v4, "legoIdEndpoint":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v4, :cond_0

    const-string v5, "legoidconfiguration"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 213
    const-string v5, "legoidconfiguration"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 214
    .local v1, "endpointUrl":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->getInstance()Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;

    move-result-object v5

    invoke-virtual {v5}, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->getExperience()Ljava/lang/String;

    move-result-object v3

    .line 216
    .local v3, "experience":Ljava/lang/String;
    sput-object v3, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 218
    new-instance v0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;

    iget-object v5, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->context:Landroid/content/Context;

    invoke-direct {v0, p0, v5, v1}, Lcom/lego/android/sdk/legoid/EndpointConfigurator;-><init>(Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;Landroid/content/Context;Ljava/lang/String;)V

    .line 219
    .local v0, "endpointConfigurator":Lcom/lego/android/sdk/legoid/EndpointConfigurator;
    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->executeRequest()V

    .line 225
    .end local v0    # "endpointConfigurator":Lcom/lego/android/sdk/legoid/EndpointConfigurator;
    .end local v1    # "endpointUrl":Ljava/lang/String;
    .end local v3    # "experience":Ljava/lang/String;
    :goto_0
    return-void

    .line 221
    :cond_0
    const-string v2, "AppConfigurator: Could not find the url to LegoId Endpoint configurator"

    .line 222
    .local v2, "errString":Ljava/lang/String;
    iget-object v5, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;

    invoke-interface {v5, v2}, Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;->onAppConfiguratorFailed(Ljava/lang/String;)V

    goto :goto_0
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 78
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->cancel(Z)Z

    .line 80
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 4

    .prologue
    .line 87
    new-instance v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    iget-object v1, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->serviceUrl:Ljava/lang/String;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;-><init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v0, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    .line 88
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 89
    return-void
.end method

.method public onEndpointConfiguratorComplete()V
    .locals 1

    .prologue
    .line 94
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;

    invoke-interface {v0}, Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;->onApConfiguratorComplete()V

    .line 113
    return-void
.end method

.method public onEndpointConfiguratorFailed(Ljava/lang/String;)V
    .locals 3
    .param p1, "error"    # Ljava/lang/String;

    .prologue
    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AppConfigurator: Could not setup LegoId Endpoint configurator. Error =  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 118
    .local v0, "errString":Ljava/lang/String;
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;

    invoke-interface {v1, v0}, Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;->onAppConfiguratorFailed(Ljava/lang/String;)V

    .line 119
    return-void
.end method

.method public onEndpointConfiguratorRequestCancelled(Ljava/lang/Boolean;)V
    .locals 1
    .param p1, "success"    # Ljava/lang/Boolean;

    .prologue
    .line 128
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;

    invoke-interface {v0, p1}, Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;->onAppConfiguratorRequestCancelled(Ljava/lang/Boolean;)V

    .line 129
    return-void
.end method

.method public onEndpointConfiguratorRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 3
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "errorMessage"    # Ljava/lang/String;

    .prologue
    .line 123
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AppConfigurator, LegoId Endpoint error = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;->onAppConfiguratorRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 124
    return-void
.end method

.method public onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 3
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "errorDetails"    # Ljava/lang/String;

    .prologue
    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AppConfigurator: Connection failure = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 65
    .local v0, "errString":Ljava/lang/String;
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;

    invoke-interface {v1, p1, v0}, Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;->onAppConfiguratorRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 66
    return-void
.end method

.method public onNotifyCallerOnPostExecute([B)V
    .locals 0
    .param p1, "returnValues"    # [B

    .prologue
    .line 58
    invoke-direct {p0, p1}, Lcom/lego/android/sdk/legoid/AppConfigurator;->handleAppConfigurationRequest([B)V

    .line 59
    invoke-direct {p0}, Lcom/lego/android/sdk/legoid/AppConfigurator;->handleLegoEndpointSetup()V

    .line 60
    return-void
.end method

.method public onNotifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 70
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/AppConfigurator;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/legoid/Interfaces/IAppConfigurator;->onAppConfiguratorRequestCancelled(Ljava/lang/Boolean;)V

    .line 71
    return-void
.end method

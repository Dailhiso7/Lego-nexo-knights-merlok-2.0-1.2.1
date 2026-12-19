.class public Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;
.super Ljava/lang/Object;
.source "LegoAppConfiguratorEntries.java"


# static fields
.field private static _instance:Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;


# instance fields
.field private commonConfigurations:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private configurationEndpoints:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private experience:Ljava/lang/String;

.field private killSwitch:Z

.field private minimumVersion:Ljava/lang/String;

.field private tracking:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->commonConfigurations:Ljava/util/HashMap;

    .line 24
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->configurationEndpoints:Ljava/util/HashMap;

    .line 25
    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;
    .locals 2

    .prologue
    .line 28
    const-class v1, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->_instance:Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;

    if-nez v0, :cond_0

    .line 29
    new-instance v0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;

    invoke-direct {v0}, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;-><init>()V

    sput-object v0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->_instance:Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;

    .line 32
    :cond_0
    sget-object v0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->_instance:Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    .line 28
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private setEntryInCommonConfigurations(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    .line 188
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .local v3, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    move-object v1, p2

    .line 190
    check-cast v1, Lorg/json/JSONObject;

    .line 193
    .local v1, "jsonObject":Lorg/json/JSONObject;
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 194
    .local v2, "keys":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 195
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 197
    .local v4, "subkey":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 198
    :catch_0
    move-exception v0

    .line 199
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    .line 203
    .end local v0    # "e":Lorg/json/JSONException;
    .end local v4    # "subkey":Ljava/lang/String;
    :cond_0
    iget-object v5, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->commonConfigurations:Ljava/util/HashMap;

    invoke-virtual {v5, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    return-void
.end method

.method private setEntryInConfigurationEndpoint(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 184
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->configurationEndpoints:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    return-void
.end method


# virtual methods
.method public getAppDialogValues()Ljava/util/HashMap;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 125
    :try_start_0
    iget-object v7, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->commonConfigurations:Ljava/util/HashMap;

    const-string v8, "appdialogue"

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 127
    iget-object v7, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->commonConfigurations:Ljava/util/HashMap;

    const-string v8, "appdialogue"

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/HashMap;

    .line 129
    .local v5, "legoIdCommonConfiguration":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v7, "customvalues"

    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 131
    .local v1, "appDialogue":Lorg/json/JSONObject;
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 133
    .local v3, "appDialoguekeys":Ljava/util/Iterator;
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 135
    .local v2, "appDialogueHashMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 136
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 137
    .local v0, "appDialogKey":Ljava/lang/String;
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v0, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 142
    .end local v0    # "appDialogKey":Ljava/lang/String;
    .end local v1    # "appDialogue":Lorg/json/JSONObject;
    .end local v2    # "appDialogueHashMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v3    # "appDialoguekeys":Ljava/util/Iterator;
    .end local v5    # "legoIdCommonConfiguration":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    :catch_0
    move-exception v4

    .local v4, "ex":Lorg/json/JSONException;
    move-object v2, v6

    .line 145
    .end local v4    # "ex":Lorg/json/JSONException;
    :cond_0
    :goto_1
    return-object v2

    :cond_1
    move-object v2, v6

    goto :goto_1
.end method

.method public getCommonConfigurations()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .prologue
    .line 89
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->commonConfigurations:Ljava/util/HashMap;

    return-object v0
.end method

.method public getConfigurationEndpoints()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 82
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->configurationEndpoints:Ljava/util/HashMap;

    return-object v0
.end method

.method public getEntryInConfigurationEndpoints(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 152
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->configurationEndpoints:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getExperience()Ljava/lang/String;
    .locals 1

    .prologue
    .line 159
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->experience:Ljava/lang/String;

    return-object v0
.end method

.method public getLegoIdEndpoints()Ljava/util/HashMap;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 99
    :try_start_0
    iget-object v7, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->commonConfigurations:Ljava/util/HashMap;

    const-string v8, "legoid"

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 100
    iget-object v7, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->commonConfigurations:Ljava/util/HashMap;

    const-string v8, "legoid"

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    .line 102
    .local v1, "legoIdCommonConfiguration":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const-string v7, "endpoints"

    invoke-virtual {v1, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 104
    .local v2, "legoIdEndpoints":Lorg/json/JSONObject;
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    .line 106
    .local v5, "legoIdKeys":Ljava/util/Iterator;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 108
    .local v3, "legoIdHashMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 109
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 110
    .local v4, "legoIdKey":Ljava/lang/String;
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 115
    .end local v1    # "legoIdCommonConfiguration":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v2    # "legoIdEndpoints":Lorg/json/JSONObject;
    .end local v3    # "legoIdHashMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "legoIdKey":Ljava/lang/String;
    .end local v5    # "legoIdKeys":Ljava/util/Iterator;
    :catch_0
    move-exception v0

    .local v0, "ex":Lorg/json/JSONException;
    move-object v3, v6

    .line 119
    .end local v0    # "ex":Lorg/json/JSONException;
    :cond_0
    :goto_1
    return-object v3

    :cond_1
    move-object v3, v6

    goto :goto_1
.end method

.method public getMinimumVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 166
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->minimumVersion:Ljava/lang/String;

    return-object v0
.end method

.method public isKillSwitch()Z
    .locals 1

    .prologue
    .line 173
    iget-boolean v0, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->killSwitch:Z

    return v0
.end method

.method public isTracking()Z
    .locals 1

    .prologue
    .line 180
    iget-boolean v0, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->tracking:Z

    return v0
.end method

.method public setupAppConfigurationHashMap(Ljava/lang/String;)V
    .locals 12
    .param p1, "jsonString"    # Ljava/lang/String;

    .prologue
    .line 40
    :try_start_0
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 41
    .local v8, "jsonobject":Lorg/json/JSONObject;
    const-string v11, "configuration"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 43
    .local v2, "configuration":Lorg/json/JSONObject;
    const-string v11, "experience"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->experience:Ljava/lang/String;

    .line 44
    const-string v11, "minimumversion"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->minimumVersion:Ljava/lang/String;

    .line 46
    const-string v11, "killswitch"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 47
    .local v9, "ks":Ljava/lang/String;
    const-string v11, "0"

    invoke-virtual {v9, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 48
    const/4 v11, 0x0

    iput-boolean v11, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->killSwitch:Z

    .line 52
    :goto_0
    const-string v11, "tracking"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 53
    .local v10, "track":Ljava/lang/String;
    const-string v11, "0"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 54
    const/4 v11, 0x0

    iput-boolean v11, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->tracking:Z

    .line 58
    :goto_1
    const-string v11, "commonconfigurations"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 59
    .local v1, "commonConfigurationsJson":Lorg/json/JSONObject;
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 61
    .local v0, "commonConfigurationKeys":Ljava/util/Iterator;
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    .line 62
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 63
    .local v5, "configurationKey":Ljava/lang/String;
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    invoke-direct {p0, v5, v11}, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->setEntryInCommonConfigurations(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 73
    .end local v0    # "commonConfigurationKeys":Ljava/util/Iterator;
    .end local v1    # "commonConfigurationsJson":Lorg/json/JSONObject;
    .end local v2    # "configuration":Lorg/json/JSONObject;
    .end local v5    # "configurationKey":Ljava/lang/String;
    .end local v8    # "jsonobject":Lorg/json/JSONObject;
    .end local v9    # "ks":Ljava/lang/String;
    .end local v10    # "track":Ljava/lang/String;
    :catch_0
    move-exception v6

    .line 74
    .local v6, "e":Lorg/json/JSONException;
    invoke-virtual {v6}, Lorg/json/JSONException;->printStackTrace()V

    .line 76
    .end local v6    # "e":Lorg/json/JSONException;
    :cond_0
    return-void

    .line 50
    .restart local v2    # "configuration":Lorg/json/JSONObject;
    .restart local v8    # "jsonobject":Lorg/json/JSONObject;
    .restart local v9    # "ks":Ljava/lang/String;
    :cond_1
    const/4 v11, 0x1

    :try_start_1
    iput-boolean v11, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->killSwitch:Z

    goto :goto_0

    .line 56
    .restart local v10    # "track":Ljava/lang/String;
    :cond_2
    const/4 v11, 0x1

    iput-boolean v11, p0, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->tracking:Z

    goto :goto_1

    .line 66
    .restart local v0    # "commonConfigurationKeys":Ljava/util/Iterator;
    .restart local v1    # "commonConfigurationsJson":Lorg/json/JSONObject;
    :cond_3
    const-string v11, "endpoints"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 67
    .local v4, "configurationEndpoints":Lorg/json/JSONObject;
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 69
    .local v3, "configurationEndpointKeys":Ljava/util/Iterator;
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 70
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 71
    .local v7, "endpointKey":Ljava/lang/String;
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v7, v11}, Lcom/lego/android/sdk/core/LegoAppConfiguratorEntries;->setEntryInConfigurationEndpoint(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3
.end method

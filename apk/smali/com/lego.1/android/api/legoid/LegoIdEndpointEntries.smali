.class public Lcom/lego/android/api/legoid/LegoIdEndpointEntries;
.super Ljava/lang/Object;
.source "LegoIdEndpointEntries.java"


# static fields
.field private static _instance:Lcom/lego/android/api/legoid/LegoIdEndpointEntries;


# instance fields
.field private _cookies:Ljava/util/HashMap;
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

.field private _resources:Ljava/util/HashMap;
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

.field private _texts:Ljava/util/HashMap;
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


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_cookies:Ljava/util/HashMap;

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_resources:Ljava/util/HashMap;

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_texts:Ljava/util/HashMap;

    .line 28
    return-void
.end method

.method public static getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;
    .locals 1

    .prologue
    .line 32
    sget-object v0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_instance:Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    invoke-direct {v0}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;-><init>()V

    sput-object v0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_instance:Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    .line 37
    :cond_0
    sget-object v0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_instance:Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    return-object v0
.end method

.method private setEntryInCookieHashMap(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 50
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_cookies:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    return-void
.end method

.method private setEntryInResourcesHashMap(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 63
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_resources:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    return-void
.end method

.method private setEntryInTextsHashMap(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .prologue
    .line 68
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .local v3, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    move-object v1, p2

    .line 70
    check-cast v1, Lorg/json/JSONObject;

    .line 73
    .local v1, "jsonObject":Lorg/json/JSONObject;
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 74
    .local v2, "keys":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_0

    .line 87
    iget-object v5, p0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_texts:Ljava/util/HashMap;

    invoke-virtual {v5, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    return-void

    .line 76
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 79
    .local v4, "subkey":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 81
    :catch_0
    move-exception v0

    .line 83
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0
.end method


# virtual methods
.method public returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "entryKey"    # Ljava/lang/String;

    .prologue
    .line 45
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_cookies:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "entryKey"    # Ljava/lang/String;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_resources:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public returnTextsAsHashMap()Ljava/util/HashMap;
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
    .line 95
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->_texts:Ljava/util/HashMap;

    return-object v0
.end method

.method public setupHashMapsFromJsonString(Ljava/lang/String;)V
    .locals 12
    .param p1, "jsonString"    # Ljava/lang/String;

    .prologue
    .line 106
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 108
    .local v4, "jsonobject":Lorg/json/JSONObject;
    const-string v11, "Cookies"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 109
    .local v2, "cookiesJson":Lorg/json/JSONObject;
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 111
    .local v1, "cookieKeys":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_0

    .line 117
    const-string v11, "Resources"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 118
    .local v6, "resourcesJson":Lorg/json/JSONObject;
    invoke-virtual {v6}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    .line 120
    .local v7, "resourcesKeys":Ljava/util/Iterator;
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_1

    .line 126
    const-string v11, "Texts"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 127
    .local v9, "textsJsonObject":Lorg/json/JSONObject;
    invoke-virtual {v9}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v10

    .line 129
    .local v10, "textsKeys":Ljava/util/Iterator;
    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_2

    .line 141
    .end local v1    # "cookieKeys":Ljava/util/Iterator;
    .end local v2    # "cookiesJson":Lorg/json/JSONObject;
    .end local v4    # "jsonobject":Lorg/json/JSONObject;
    .end local v6    # "resourcesJson":Lorg/json/JSONObject;
    .end local v7    # "resourcesKeys":Ljava/util/Iterator;
    .end local v9    # "textsJsonObject":Lorg/json/JSONObject;
    .end local v10    # "textsKeys":Ljava/util/Iterator;
    :goto_3
    return-void

    .line 113
    .restart local v1    # "cookieKeys":Ljava/util/Iterator;
    .restart local v2    # "cookiesJson":Lorg/json/JSONObject;
    .restart local v4    # "jsonobject":Lorg/json/JSONObject;
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 114
    .local v0, "cookieKey":Ljava/lang/String;
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v0, v11}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->setEntryInCookieHashMap(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 136
    .end local v0    # "cookieKey":Ljava/lang/String;
    .end local v1    # "cookieKeys":Ljava/util/Iterator;
    .end local v2    # "cookiesJson":Lorg/json/JSONObject;
    .end local v4    # "jsonobject":Lorg/json/JSONObject;
    :catch_0
    move-exception v3

    .line 138
    .local v3, "e":Lorg/json/JSONException;
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_3

    .line 122
    .end local v3    # "e":Lorg/json/JSONException;
    .restart local v1    # "cookieKeys":Ljava/util/Iterator;
    .restart local v2    # "cookiesJson":Lorg/json/JSONObject;
    .restart local v4    # "jsonobject":Lorg/json/JSONObject;
    .restart local v6    # "resourcesJson":Lorg/json/JSONObject;
    .restart local v7    # "resourcesKeys":Ljava/util/Iterator;
    :cond_1
    :try_start_1
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 123
    .local v5, "resourceKey":Ljava/lang/String;
    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v5, v11}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->setEntryInResourcesHashMap(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 131
    .end local v5    # "resourceKey":Ljava/lang/String;
    .restart local v9    # "textsJsonObject":Lorg/json/JSONObject;
    .restart local v10    # "textsKeys":Ljava/util/Iterator;
    :cond_2
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 132
    .local v8, "textKey":Ljava/lang/String;
    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    invoke-direct {p0, v8, v11}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->setEntryInTextsHashMap(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2
.end method

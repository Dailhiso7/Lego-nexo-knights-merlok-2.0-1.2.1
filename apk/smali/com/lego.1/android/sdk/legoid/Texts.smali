.class public Lcom/lego/android/sdk/legoid/Texts;
.super Ljava/lang/Object;
.source "Texts.java"


# instance fields
.field private _observer:Lcom/lego/android/sdk/legoid/Interfaces/ITexts;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/legoid/Interfaces/ITexts;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/sdk/legoid/Interfaces/ITexts;

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/Texts;->_observer:Lcom/lego/android/sdk/legoid/Interfaces/ITexts;

    .line 22
    return-void
.end method


# virtual methods
.method public executeRequest()V
    .locals 3

    .prologue
    .line 29
    invoke-static {}, Lcom/lego/android/sdk/core/CoreSettings;->getInstance()Lcom/lego/android/sdk/core/CoreSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/sdk/core/CoreSettings;->isEndpointReady()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 31
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnTextsAsHashMap()Ljava/util/HashMap;

    move-result-object v0

    .line 32
    .local v0, "hashmap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/Texts;->_observer:Lcom/lego/android/sdk/legoid/Interfaces/ITexts;

    invoke-interface {v1, v0}, Lcom/lego/android/sdk/legoid/Interfaces/ITexts;->onLEGOIdGetTextsComplete(Ljava/util/HashMap;)V

    .line 39
    .end local v0    # "hashmap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_0
    return-void

    .line 36
    :cond_0
    const-string v1, "Texts"

    const-string v2, "Endpoint is not ready"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/Texts;->_observer:Lcom/lego/android/sdk/legoid/Interfaces/ITexts;

    const-string v2, "LegoIdGetTextsFailed - Endpoint is not ready"

    invoke-interface {v1, v2}, Lcom/lego/android/sdk/legoid/Interfaces/ITexts;->onLEGOIdGetTextsFailed(Ljava/lang/String;)V

    goto :goto_0
.end method

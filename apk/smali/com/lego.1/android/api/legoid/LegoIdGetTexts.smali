.class public Lcom/lego/android/api/legoid/LegoIdGetTexts;
.super Ljava/lang/Object;
.source "LegoIdGetTexts.java"


# instance fields
.field private _observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetTexts;


# direct methods
.method public constructor <init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetTexts;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetTexts;

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdGetTexts;->_observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetTexts;

    .line 24
    return-void
.end method


# virtual methods
.method public executeRequest()V
    .locals 3

    .prologue
    .line 31
    invoke-static {}, Lcom/lego/android/api/core/CoreSettings;->getInstance()Lcom/lego/android/api/core/CoreSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/api/core/CoreSettings;->isEndpointReady()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 33
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnTextsAsHashMap()Ljava/util/HashMap;

    move-result-object v0

    .line 34
    .local v0, "hashmap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGetTexts;->_observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetTexts;

    invoke-interface {v1, v0}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetTexts;->LEGOIdGetTextsIsReady(Ljava/util/HashMap;)V

    .line 41
    .end local v0    # "hashmap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    :goto_0
    return-void

    .line 38
    :cond_0
    const-string v1, "LegoIdGetTexts"

    const-string v2, "Endpoint is not ready"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGetTexts;->_observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetTexts;

    const-string v2, "LegoIdGetTextsFailed - Endpoint is not ready"

    invoke-interface {v1, v2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetTexts;->LEGOIdGetTextsFailed(Ljava/lang/String;)V

    goto :goto_0
.end method

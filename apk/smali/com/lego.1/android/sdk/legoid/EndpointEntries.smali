.class public Lcom/lego/android/sdk/legoid/EndpointEntries;
.super Ljava/lang/Object;
.source "EndpointEntries.java"


# instance fields
.field observer:Lcom/lego/android/sdk/legoid/Interfaces/IEndpointEntries;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/legoid/Interfaces/IEndpointEntries;)V
    .locals 0
    .param p1, "observer"    # Lcom/lego/android/sdk/legoid/Interfaces/IEndpointEntries;

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/EndpointEntries;->observer:Lcom/lego/android/sdk/legoid/Interfaces/IEndpointEntries;

    .line 16
    return-void
.end method


# virtual methods
.method public getBasePathAccountAPI()V
    .locals 3

    .prologue
    .line 23
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v1

    const-string v2, "AccountAPIBaseUrl"

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 25
    .local v0, "basePathApi":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 26
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/EndpointEntries;->observer:Lcom/lego/android/sdk/legoid/Interfaces/IEndpointEntries;

    invoke-interface {v1, v0}, Lcom/lego/android/sdk/legoid/Interfaces/IEndpointEntries;->onEndpointEntriesAccountAPIComplete(Ljava/lang/String;)V

    .line 30
    :goto_0
    return-void

    .line 28
    :cond_0
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/EndpointEntries;->observer:Lcom/lego/android/sdk/legoid/Interfaces/IEndpointEntries;

    const-string v2, ""

    invoke-interface {v1, v2}, Lcom/lego/android/sdk/legoid/Interfaces/IEndpointEntries;->onEndpointEntriesAccountAPIComplete(Ljava/lang/String;)V

    goto :goto_0
.end method

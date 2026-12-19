.class public Lcom/lego/android/sdk/legoid/SessionID;
.super Ljava/lang/Object;
.source "SessionID.java"


# instance fields
.field private observer:Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/SessionID;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;

    .line 21
    return-void
.end method


# virtual methods
.method public executeRequest()V
    .locals 11

    .prologue
    .line 28
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v8

    const-string v9, "SessionIdentityCookieName"

    invoke-virtual {v8, v9}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 29
    .local v5, "sessionIdentityCookieName":Ljava/lang/String;
    const/4 v3, 0x0

    .line 30
    .local v3, "identificationNr":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v8

    const-string v9, "CurrentUserEndpoint"

    invoke-virtual {v8, v9}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 31
    .local v2, "currentUserUrl":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v8

    invoke-virtual {v8, v2}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 33
    .local v1, "cookies":Ljava/lang/String;
    if-eqz v1, :cond_4

    .line 35
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_2

    .line 37
    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 38
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v8

    const-string v9, "SessionVersionCookieName"

    invoke-virtual {v8, v9}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 40
    .local v6, "sessionVersionCookieName":Ljava/lang/String;
    const-string v8, ";"

    invoke-static {v8}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v7

    .line 42
    .local v7, "x":[Ljava/lang/String;
    array-length v9, v7

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v9, :cond_1

    aget-object v0, v7, v8

    .line 43
    .local v0, "aX":Ljava/lang/String;
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 45
    const-string v10, ""

    invoke-virtual {v0, v6, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 46
    const-string v10, "=|\\;"

    invoke-virtual {v3, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 47
    .local v4, "result":[Ljava/lang/String;
    const/4 v10, 0x1

    aget-object v10, v4, v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 42
    .end local v4    # "result":[Ljava/lang/String;
    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 52
    .end local v0    # "aX":Ljava/lang/String;
    .end local v6    # "sessionVersionCookieName":Ljava/lang/String;
    .end local v7    # "x":[Ljava/lang/String;
    :cond_1
    if-eqz v3, :cond_3

    .line 53
    iget-object v8, p0, Lcom/lego/android/sdk/legoid/SessionID;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;

    invoke-interface {v8, v3}, Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;->onLEGOIdSessionIDComplete(Ljava/lang/String;)V

    .line 61
    :cond_2
    :goto_1
    return-void

    .line 55
    :cond_3
    iget-object v8, p0, Lcom/lego/android/sdk/legoid/SessionID;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;

    invoke-interface {v8}, Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;->onLEGOIdSessionNoSessionID()V

    goto :goto_1

    .line 59
    :cond_4
    iget-object v8, p0, Lcom/lego/android/sdk/legoid/SessionID;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;

    invoke-interface {v8}, Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;->onLEGOIdSessionNoSessionID()V

    goto :goto_1
.end method

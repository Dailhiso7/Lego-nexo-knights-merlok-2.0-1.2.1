.class public Lcom/lego/android/api/legoid/LegoIdSessionID;
.super Ljava/lang/Object;
.source "LegoIdSessionID.java"


# instance fields
.field private context:Landroid/content/Context;

.field private observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetSessionID;


# direct methods
.method public constructor <init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetSessionID;Landroid/content/Context;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetSessionID;
    .param p2, "ctx"    # Landroid/content/Context;

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdSessionID;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetSessionID;

    .line 18
    iput-object p2, p0, Lcom/lego/android/api/legoid/LegoIdSessionID;->context:Landroid/content/Context;

    .line 19
    return-void
.end method


# virtual methods
.method public executeRequest()V
    .locals 10

    .prologue
    .line 23
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v8

    const-string v9, "SessionIdentityCookieName"

    invoke-virtual {v8, v9}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 24
    .local v5, "sessionIdentityCookieName":Ljava/lang/String;
    const/4 v3, 0x0

    .line 25
    .local v3, "identificationNr":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v8

    const-string v9, "CurrentUserEndpoint"

    invoke-virtual {v8, v9}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 26
    .local v1, "currentUserUrl":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v8

    invoke-virtual {v8, v1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 28
    .local v0, "cookies":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_1

    .line 30
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 32
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v8

    const-string v9, "SessionVersionCookieName"

    invoke-virtual {v8, v9}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 34
    .local v6, "sessionVersionCookieName":Ljava/lang/String;
    const/4 v7, 0x0

    .line 35
    .local v7, "x":[Ljava/lang/String;
    const-string v8, ";"

    invoke-static {v8}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v7

    .line 37
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v8, v7

    if-lt v2, v8, :cond_2

    .line 48
    .end local v2    # "i":I
    .end local v6    # "sessionVersionCookieName":Ljava/lang/String;
    .end local v7    # "x":[Ljava/lang/String;
    :cond_0
    if-eqz v3, :cond_4

    .line 49
    iget-object v8, p0, Lcom/lego/android/api/legoid/LegoIdSessionID;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetSessionID;

    invoke-interface {v8, v3}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetSessionID;->LEGOIdSessionID(Ljava/lang/String;)V

    .line 56
    :cond_1
    :goto_1
    return-void

    .line 39
    .restart local v2    # "i":I
    .restart local v6    # "sessionVersionCookieName":Ljava/lang/String;
    .restart local v7    # "x":[Ljava/lang/String;
    :cond_2
    aget-object v8, v7, v2

    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 41
    aget-object v8, v7, v2

    const-string v9, ""

    invoke-virtual {v8, v6, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 42
    const-string v8, "=|\\;"

    invoke-virtual {v3, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 43
    .local v4, "result":[Ljava/lang/String;
    const/4 v8, 0x1

    aget-object v8, v4, v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 37
    .end local v4    # "result":[Ljava/lang/String;
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 52
    .end local v2    # "i":I
    .end local v6    # "sessionVersionCookieName":Ljava/lang/String;
    .end local v7    # "x":[Ljava/lang/String;
    :cond_4
    iget-object v8, p0, Lcom/lego/android/api/legoid/LegoIdSessionID;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetSessionID;

    invoke-interface {v8}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetSessionID;->LEGOIdNoSessionID()V

    goto :goto_1
.end method

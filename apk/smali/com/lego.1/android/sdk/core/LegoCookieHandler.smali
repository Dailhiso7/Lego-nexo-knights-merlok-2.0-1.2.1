.class public Lcom/lego/android/sdk/core/LegoCookieHandler;
.super Ljava/lang/Object;
.source "LegoCookieHandler.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clearCookies(Landroid/content/Context;)V
    .locals 2
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    .line 11
    invoke-static {p1}, Landroid/webkit/CookieSyncManager;->createInstance(Landroid/content/Context;)Landroid/webkit/CookieSyncManager;

    .line 12
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    .line 13
    .local v0, "cookieManager":Landroid/webkit/CookieManager;
    invoke-virtual {v0}, Landroid/webkit/CookieManager;->removeAllCookie()V

    .line 14
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 15
    return-void
.end method

.method public getCookies()Ljava/lang/String;
    .locals 4

    .prologue
    .line 19
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v2

    const-string v3, "CurrentUserEndpoint"

    invoke-virtual {v2, v3}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 20
    .local v1, "currentUserUrl":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 22
    .local v0, "cookies":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 23
    const-string v0, ""

    .line 26
    :cond_0
    return-object v0
.end method

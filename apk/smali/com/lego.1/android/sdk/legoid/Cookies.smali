.class public Lcom/lego/android/sdk/legoid/Cookies;
.super Ljava/lang/Object;
.source "Cookies.java"


# instance fields
.field private observer:Lcom/lego/android/sdk/legoid/Interfaces/ICookies;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/lego/android/sdk/legoid/Interfaces/ICookies;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/sdk/legoid/Interfaces/ICookies;

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/Cookies;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ICookies;

    .line 15
    return-void
.end method

.method public static deleteAll(Landroid/content/Context;)V
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 39
    new-instance v0, Lcom/lego/android/sdk/core/LegoCookieHandler;

    invoke-direct {v0}, Lcom/lego/android/sdk/core/LegoCookieHandler;-><init>()V

    .line 40
    .local v0, "legoCookieHander":Lcom/lego/android/sdk/core/LegoCookieHandler;
    invoke-virtual {v0, p0}, Lcom/lego/android/sdk/core/LegoCookieHandler;->clearCookies(Landroid/content/Context;)V

    .line 41
    return-void
.end method


# virtual methods
.method public getAll()V
    .locals 3

    .prologue
    .line 24
    new-instance v1, Lcom/lego/android/sdk/core/LegoCookieHandler;

    invoke-direct {v1}, Lcom/lego/android/sdk/core/LegoCookieHandler;-><init>()V

    .line 26
    .local v1, "legoCookieHander":Lcom/lego/android/sdk/core/LegoCookieHandler;
    invoke-virtual {v1}, Lcom/lego/android/sdk/core/LegoCookieHandler;->getCookies()Ljava/lang/String;

    move-result-object v0

    .line 27
    .local v0, "cookieValue":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 28
    iget-object v2, p0, Lcom/lego/android/sdk/legoid/Cookies;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ICookies;

    invoke-interface {v2}, Lcom/lego/android/sdk/legoid/Interfaces/ICookies;->onLEGOIdCookiesNoCookieValue()V

    .line 31
    :goto_0
    return-void

    .line 30
    :cond_0
    iget-object v2, p0, Lcom/lego/android/sdk/legoid/Cookies;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ICookies;

    invoke-interface {v2, v0}, Lcom/lego/android/sdk/legoid/Interfaces/ICookies;->onLEGOICookiesComplete(Ljava/lang/String;)V

    goto :goto_0
.end method

.class public final Lcom/lego/android/api/legoid/LegoIdDeleteCookies;
.super Ljava/lang/Object;
.source "LegoIdDeleteCookies.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deleteAll(Landroid/content/Context;)V
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 12
    new-instance v0, Lcom/lego/android/api/core/LegoCookieHandler;

    invoke-direct {v0}, Lcom/lego/android/api/core/LegoCookieHandler;-><init>()V

    .line 13
    .local v0, "legoCookieHander":Lcom/lego/android/api/core/LegoCookieHandler;
    invoke-virtual {v0, p0}, Lcom/lego/android/api/core/LegoCookieHandler;->clearCookies(Landroid/content/Context;)V

    .line 14
    return-void
.end method

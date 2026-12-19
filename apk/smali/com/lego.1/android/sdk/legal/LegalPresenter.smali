.class public Lcom/lego/android/sdk/legal/LegalPresenter;
.super Ljava/lang/Object;
.source "LegalPresenter.java"


# instance fields
.field private ctx:Landroid/content/Context;

.field private legalLanguages:Lcom/lego/android/sdk/legal/Language;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/lego/android/sdk/legal/Language;)V
    .locals 0
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "legalLanguages"    # Lcom/lego/android/sdk/legal/Language;

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->ctx:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->legalLanguages:Lcom/lego/android/sdk/legal/Language;

    .line 31
    return-void
.end method


# virtual methods
.method public presentCookiePolicy(Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;)V
    .locals 3
    .param p1, "obs"    # Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;

    .prologue
    .line 49
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsCookiePolicy(Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;)V

    .line 50
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->ctx:Landroid/content/Context;

    const-class v2, Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 51
    .local v0, "myIntent":Landroid/content/Intent;
    const-string v1, "workKey"

    const-string v2, "cookiePolicy"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 52
    const-string v1, "language"

    iget-object v2, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->legalLanguages:Lcom/lego/android/sdk/legal/Language;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 53
    iget-object v1, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 54
    return-void
.end method

.method public presentParentalGate(Lcom/lego/android/sdk/legal/interfaces/IParentalGate;)V
    .locals 3
    .param p1, "obs"    # Lcom/lego/android/sdk/legal/interfaces/IParentalGate;

    .prologue
    .line 71
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsParentalGate(Lcom/lego/android/sdk/legal/interfaces/IParentalGate;)V

    .line 72
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->ctx:Landroid/content/Context;

    const-class v2, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 73
    .local v0, "myIntent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 74
    return-void
.end method

.method public presentPrivacyPolicy(Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;)V
    .locals 3
    .param p1, "obs"    # Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;

    .prologue
    .line 38
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsPrivacyPolicy(Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;)V

    .line 39
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->ctx:Landroid/content/Context;

    const-class v2, Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 40
    .local v0, "myIntent":Landroid/content/Intent;
    const-string v1, "workKey"

    const-string v2, "privacyPolicy"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 41
    const-string v1, "language"

    iget-object v2, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->legalLanguages:Lcom/lego/android/sdk/legal/Language;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 42
    iget-object v1, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 43
    return-void
.end method

.method public presentTermsOfUseForLEGOApps(Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;)V
    .locals 3
    .param p1, "obs"    # Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;

    .prologue
    .line 60
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsTermsOfUse(Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;)V

    .line 61
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->ctx:Landroid/content/Context;

    const-class v2, Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 62
    .local v0, "myIntent":Landroid/content/Intent;
    const-string v1, "workKey"

    const-string v2, "TermsOfUseForLEGOApps"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 63
    const-string v1, "language"

    iget-object v2, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->legalLanguages:Lcom/lego/android/sdk/legal/Language;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 64
    iget-object v1, p0, Lcom/lego/android/sdk/legal/LegalPresenter;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 65
    return-void
.end method

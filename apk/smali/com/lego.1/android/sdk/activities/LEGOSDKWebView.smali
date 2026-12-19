.class public Lcom/lego/android/sdk/activities/LEGOSDKWebView;
.super Landroid/app/Activity;
.source "LEGOSDKWebView.java"

# interfaces
.implements Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;
    }
.end annotation


# instance fields
.field private URL:Ljava/lang/String;

.field private WORKKEY_COOKIEPOLICY:Ljava/lang/String;

.field private WORKKEY_GENERICWEBVIEW:Ljava/lang/String;

.field private WORKKEY_LOGIN:Ljava/lang/String;

.field private WORKKEY_PRIVACYPOLICY:Ljava/lang/String;

.field private WORKKEY_REGISTER:Ljava/lang/String;

.field private WORKKEY_TERMSOFUSE:Ljava/lang/String;

.field private actionBar:Landroid/app/ActionBar;

.field private ctx:Landroid/content/Context;

.field private legalLanguages:Lcom/lego/android/sdk/legal/Language;

.field private menu:Landroid/view/Menu;

.field private pb:Landroid/widget/ProgressBar;

.field private timerCancelQueryJavascript:Ljava/util/Timer;

.field private timerQueryJavascript:Ljava/util/Timer;

.field private workKey:Ljava/lang/String;

.field private wwLEGO:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 42
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 54
    const-string v0, "login"

    iput-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_LOGIN:Ljava/lang/String;

    .line 55
    const-string v0, "register"

    iput-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_REGISTER:Ljava/lang/String;

    .line 56
    const-string v0, "cookiePolicy"

    iput-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_COOKIEPOLICY:Ljava/lang/String;

    .line 57
    const-string v0, "privacyPolicy"

    iput-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_PRIVACYPOLICY:Ljava/lang/String;

    .line 58
    const-string v0, "TermsOfUseForLEGOApps"

    iput-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_TERMSOFUSE:Ljava/lang/String;

    .line 59
    const-string v0, "showGenericWebview"

    iput-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_GENERICWEBVIEW:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V
    .locals 0
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerActionRemoveSpinner()V

    return-void
.end method

.method static synthetic access$100(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V
    .locals 0
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerActionCancelSpinner()V

    return-void
.end method

.method static synthetic access$1000(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_COOKIEPOLICY:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Landroid/view/Menu;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->menu:Landroid/view/Menu;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_GENERICWEBVIEW:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_LOGIN:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Landroid/webkit/WebView;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$600(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V
    .locals 0
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->checkLogin()V

    return-void
.end method

.method static synthetic access$700(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_REGISTER:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_PRIVACYPOLICY:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$900(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_TERMSOFUSE:Ljava/lang/String;

    return-object v0
.end method

.method private beginWaitAnimationTimers()V
    .locals 8

    .prologue
    const-wide/16 v6, 0xbb8

    const-wide/16 v2, 0x32

    .line 187
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerQueryJavascript:Ljava/util/Timer;

    .line 188
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerQueryJavascript:Ljava/util/Timer;

    new-instance v1, Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;

    invoke-direct {v1, p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;-><init>(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V

    move-wide v4, v2

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    .line 200
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerCancelQueryJavascript:Ljava/util/Timer;

    .line 201
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerCancelQueryJavascript:Ljava/util/Timer;

    new-instance v1, Lcom/lego/android/sdk/activities/LEGOSDKWebView$2;

    invoke-direct {v1, p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView$2;-><init>(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V

    move-wide v2, v6

    move-wide v4, v6

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    .line 211
    return-void
.end method

.method private checkLogin()V
    .locals 2

    .prologue
    .line 307
    new-instance v0, Lcom/lego/android/sdk/legoid/CurrentUser;

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->ctx:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/lego/android/sdk/legoid/CurrentUser;-><init>(Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;Landroid/content/Context;)V

    .line 308
    .local v0, "currentUser":Lcom/lego/android/sdk/legoid/CurrentUser;
    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/CurrentUser;->executeRequest()V

    .line 309
    return-void
.end method

.method private handleMenuCloseOrBackButtonPressed()V
    .locals 2

    .prologue
    .line 215
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_LOGIN:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 216
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsLogin()Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/sdk/legoid/Interfaces/ILogin;->onLEGOIdLoginDismissed()V

    .line 233
    :cond_0
    :goto_0
    return-void

    .line 218
    :cond_1
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_REGISTER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 219
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsRegister()Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/sdk/legoid/Interfaces/IRegister;->onLEGOIdRegisterDismissed()V

    goto :goto_0

    .line 221
    :cond_2
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_GENERICWEBVIEW:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 222
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsGenericWebview()Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;->onLEGOIdGenericWebviewDismissed()V

    goto :goto_0

    .line 224
    :cond_3
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_PRIVACYPOLICY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 225
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsPrivacyPolicy()Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;->onPrivacyPolicyDismissed()V

    goto :goto_0

    .line 227
    :cond_4
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_COOKIEPOLICY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 228
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsCookiePolicy()Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;->onCookiePolicyDismissed()V

    goto :goto_0

    .line 230
    :cond_5
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_TERMSOFUSE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 231
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsTermsOfUse()Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;->onTermsOfUseDismissed()V

    goto :goto_0
.end method

.method private setupWebView()Landroid/webkit/WebView;
    .locals 8
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetJavaScriptEnabled"
        }
    .end annotation

    .prologue
    const/4 v7, -0x1

    const/4 v6, 0x1

    .line 261
    new-instance v3, Landroid/webkit/WebView;

    iget-object v4, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    .line 262
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    const-string v4, "android"

    invoke-virtual {v3, p0, v4}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 263
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v3, v6}, Landroid/webkit/WebView;->setInitialScale(I)V

    .line 264
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 265
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 266
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 269
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 270
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/data/data/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->ctx:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/databases"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/webkit/WebSettings;->setDatabasePath(Ljava/lang/String;)V

    .line 271
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 273
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    const/high16 v4, 0x2000000

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setScrollBarStyle(I)V

    .line 274
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    new-instance v4, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;-><init>(Lcom/lego/android/sdk/activities/LEGOSDKWebView;Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;)V

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 276
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 277
    .local v2, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v3, v2}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    const/16 v4, 0x82

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->requestFocus(I)Z

    .line 280
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    new-instance v4, Lcom/lego/android/sdk/activities/LEGOSDKWebView$3;

    invoke-direct {v4, p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView$3;-><init>(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 296
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/lego/android/sdk/core/CoreHelper;->helperGetHeaderString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 298
    .local v0, "headerString":Ljava/lang/String;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 299
    .local v1, "headers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v3, "X-LEGO-LEGOID-SDK"

    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    iget-object v4, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->URL:Ljava/lang/String;

    invoke-virtual {v3, v4, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    .line 303
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    return-object v3
.end method

.method private showGenericWebView(Ljava/lang/String;)V
    .locals 2
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 180
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->pb:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 181
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->beginWaitAnimationTimers()V

    .line 182
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 183
    return-void
.end method

.method private startCookiePolicyFlow()V
    .locals 6

    .prologue
    .line 162
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 163
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->legalLanguages:Lcom/lego/android/sdk/legal/Language;

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->ctx:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->LEGOSDKLegalGetLegalHtmlInLanguage(Lcom/lego/android/sdk/legal/Language;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 164
    .local v2, "htmlString":Ljava/lang/String;
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    const-string v1, ""

    const-string v3, "text/html"

    const-string v4, "UTF-8"

    const-string v5, ""

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    return-void
.end method

.method private startLoginFlow()V
    .locals 2

    .prologue
    .line 152
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->pb:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 153
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->beginWaitAnimationTimers()V

    .line 154
    return-void
.end method

.method private startPrivacyPolicyFlow()V
    .locals 6

    .prologue
    .line 168
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 169
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->legalLanguages:Lcom/lego/android/sdk/legal/Language;

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->ctx:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->LEGOSDKLegalGetLegalHtmlInLanguage(Lcom/lego/android/sdk/legal/Language;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 170
    .local v2, "htmlString":Ljava/lang/String;
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    const-string v1, ""

    const-string v3, "text/html"

    const-string v4, "UTF-8"

    const-string v5, ""

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    return-void
.end method

.method private startRegisterFlow()V
    .locals 2

    .prologue
    .line 157
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->pb:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 158
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->beginWaitAnimationTimers()V

    .line 159
    return-void
.end method

.method private startTermsOfUseForLEGOAppsFlow()V
    .locals 6

    .prologue
    .line 174
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 175
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->legalLanguages:Lcom/lego/android/sdk/legal/Language;

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->ctx:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->LEGOSDKLegalGetLegalHtmlInLanguage(Lcom/lego/android/sdk/legal/Language;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 176
    .local v2, "htmlString":Ljava/lang/String;
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    const-string v1, ""

    const-string v3, "text/html"

    const-string v4, "UTF-8"

    const-string v5, ""

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    return-void
.end method

.method private timerActionCancelSpinner()V
    .locals 6

    .prologue
    const/16 v5, 0x8

    .line 240
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerQueryJavascript:Ljava/util/Timer;

    if-eqz v1, :cond_0

    .line 241
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerQueryJavascript:Ljava/util/Timer;

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    .line 242
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerQueryJavascript:Ljava/util/Timer;

    invoke-virtual {v1}, Ljava/util/Timer;->purge()I

    .line 245
    :cond_0
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerCancelQueryJavascript:Ljava/util/Timer;

    if-eqz v1, :cond_1

    .line 246
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerCancelQueryJavascript:Ljava/util/Timer;

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    .line 247
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerCancelQueryJavascript:Ljava/util/Timer;

    invoke-virtual {v1}, Ljava/util/Timer;->purge()I

    .line 250
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->pb:Landroid/widget/ProgressBar;

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Timer"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "test OBJECT"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->pb:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 253
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "progressBarWaitSpinner"

    const-string v3, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 254
    .local v0, "progressBarWaitSpinnerID":I
    invoke-virtual {p0, v0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 255
    return-void
.end method

.method private timerActionRemoveSpinner()V
    .locals 2

    .prologue
    .line 236
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    const-string v1, "javascript:android.onLEGOWebViewPageFinishLoad(isReadyForIOS())"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 237
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 63
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 65
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "activity_legosdkwebview"

    const-string v7, "layout"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 66
    .local v2, "resourceID":I
    invoke-virtual {p0, v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->setContentView(I)V

    .line 68
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 69
    .local v0, "intent":Landroid/content/Intent;
    const-string v5, "path"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->URL:Ljava/lang/String;

    .line 70
    iput-object p0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->ctx:Landroid/content/Context;

    .line 71
    const-string v5, "workKey"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    .line 72
    const-string v5, "language"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v5

    check-cast v5, Lcom/lego/android/sdk/legal/Language;

    iput-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->legalLanguages:Lcom/lego/android/sdk/legal/Language;

    .line 74
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getActionBar()Landroid/app/ActionBar;

    move-result-object v5

    iput-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->actionBar:Landroid/app/ActionBar;

    .line 76
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "LEGOSDKWebViewWrapper"

    const-string v7, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 77
    .local v4, "rootLayoutID":I
    invoke-virtual {p0, v4}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout;

    .line 78
    .local v3, "rootLayout":Landroid/widget/RelativeLayout;
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->setupWebView()Landroid/webkit/WebView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 80
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "progressBarWaitSpinner"

    const-string v7, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 81
    .local v1, "progressBarID":I
    invoke-virtual {p0, v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ProgressBar;

    iput-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->pb:Landroid/widget/ProgressBar;

    .line 82
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->pb:Landroid/widget/ProgressBar;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 83
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->pb:Landroid/widget/ProgressBar;

    invoke-virtual {v5}, Landroid/widget/ProgressBar;->bringToFront()V

    .line 85
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->actionBar:Landroid/app/ActionBar;

    if-eqz v5, :cond_0

    .line 86
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->actionBar:Landroid/app/ActionBar;

    const-string v6, "LEGO\u00ae"

    invoke-virtual {v5, v6}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 90
    :cond_0
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v6, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_LOGIN:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 91
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->startLoginFlow()V

    .line 108
    :cond_1
    :goto_0
    return-void

    .line 93
    :cond_2
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v6, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_REGISTER:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 94
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->startRegisterFlow()V

    goto :goto_0

    .line 96
    :cond_3
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v6, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_COOKIEPOLICY:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 97
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->startCookiePolicyFlow()V

    goto :goto_0

    .line 99
    :cond_4
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v6, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_PRIVACYPOLICY:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 100
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->startPrivacyPolicyFlow()V

    goto :goto_0

    .line 102
    :cond_5
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v6, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_TERMSOFUSE:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 103
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->startTermsOfUseForLEGOAppsFlow()V

    goto :goto_0

    .line 105
    :cond_6
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->workKey:Ljava/lang/String;

    iget-object v6, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->WORKKEY_GENERICWEBVIEW:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 106
    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->URL:Ljava/lang/String;

    invoke-direct {p0, v5}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->showGenericWebView(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 6
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 116
    iput-object p1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->menu:Landroid/view/Menu;

    .line 117
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    .line 119
    .local v0, "inflater":Landroid/view/MenuInflater;
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "legosdkwebviewmenu"

    const-string v4, "menu"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 121
    .local v1, "webviewMenuID":I
    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 122
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v2

    return v2
.end method

.method public onCurrentUserRequestCancelled(Ljava/lang/Boolean;)V
    .locals 0
    .param p1, "succes"    # Ljava/lang/Boolean;

    .prologue
    .line 449
    return-void
.end method

.method public onCurrentUserRequestComplete(Ljava/lang/String;)V
    .locals 2
    .param p1, "result"    # Ljava/lang/String;

    .prologue
    .line 437
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsLogin()Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/lego/android/sdk/legoid/Interfaces/ILogin;->onLEGOIdLoginComplete(Ljava/lang/String;)V

    .line 438
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsLogin(Lcom/lego/android/sdk/legoid/Interfaces/ILogin;)V

    .line 439
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->finish()V

    .line 440
    return-void
.end method

.method public onCurrentUserRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "errorMessage"    # Ljava/lang/String;

    .prologue
    .line 445
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsLogin()Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/legoid/Interfaces/ILogin;->onLEGOIdLoginConnectionError(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 446
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 144
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 145
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->handleMenuCloseOrBackButtonPressed()V

    .line 146
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->finish()V

    .line 148
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public onLEGOWebViewPageFinishLoad(Ljava/lang/String;)V
    .locals 1
    .param p1, "value"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 313
    const-string v0, "true"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 315
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->timerActionCancelSpinner()V

    .line 317
    :cond_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 7
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 128
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    .line 129
    .local v1, "itemId":I
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "action_browserBack"

    const-string v5, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 130
    .local v2, "resourceID":I
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "action_close"

    const-string v5, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 131
    .local v0, "actionCloseID":I
    if-ne v1, v2, :cond_1

    .line 132
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 133
    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->wwLEGO:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->goBack()V

    .line 139
    :cond_0
    :goto_0
    const/4 v3, 0x1

    return v3

    .line 135
    :cond_1
    if-ne v1, v0, :cond_0

    .line 136
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->handleMenuCloseOrBackButtonPressed()V

    .line 137
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->finish()V

    goto :goto_0
.end method

.method public onPause()V
    .locals 0

    .prologue
    .line 111
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 112
    return-void
.end method

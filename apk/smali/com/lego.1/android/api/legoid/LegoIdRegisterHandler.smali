.class public Lcom/lego/android/api/legoid/LegoIdRegisterHandler;
.super Ljava/lang/Object;
.source "LegoIdRegisterHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;
    }
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;

.field private signUpUrl:Ljava/lang/String;

.field private webView:Landroid/webkit/WebView;

.field private webviewHolder:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;)V
    .locals 4
    .param p1, "webviewplaceHolder"    # Landroid/view/ViewGroup;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;

    .prologue
    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    sget-object v0, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 52
    .local v0, "experience":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/api/core/CoreSettings;->getInstance()Lcom/lego/android/api/core/CoreSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lego/android/api/core/CoreSettings;->isEndpointReady()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 54
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v2

    const-string v3, "MobileRegistrationUrl"

    invoke-virtual {v2, v3}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 57
    .local v1, "signupUrl":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    if-eqz v0, :cond_0

    .line 59
    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 61
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "&experience="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 70
    :cond_0
    :goto_0
    invoke-virtual {p0, v1}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->setSignUpUrl(Ljava/lang/String;)V

    .line 77
    .end local v1    # "signupUrl":Ljava/lang/String;
    :goto_1
    iput-object p3, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;

    .line 78
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webviewHolder:Landroid/view/ViewGroup;

    .line 79
    iput-object p2, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->ctx:Landroid/content/Context;

    .line 80
    return-void

    .line 66
    .restart local v1    # "signupUrl":Ljava/lang/String;
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "?experience="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 74
    .end local v1    # "signupUrl":Ljava/lang/String;
    :cond_2
    const-string v2, "LegoRegisterHandler"

    const-string v3, "Endpoint is not ready"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method static synthetic access$0(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)Landroid/webkit/WebView;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$1(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;
    .locals 1

    .prologue
    .line 24
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;

    return-object v0
.end method

.method private setupWebView()Landroid/webkit/WebView;
    .locals 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetJavaScriptEnabled"
        }
    .end annotation

    .prologue
    const/4 v4, -0x1

    const/4 v3, 0x1

    .line 92
    new-instance v1, Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    .line 94
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->setInitialScale(I)V

    .line 95
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 96
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 97
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 98
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    const/high16 v2, 0x2000000

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setScrollBarStyle(I)V

    .line 99
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    new-instance v2, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;-><init>(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 101
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 102
    .local v0, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    const/16 v2, 0x82

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->requestFocus(I)Z

    .line 105
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    new-instance v2, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$1;

    invoke-direct {v2, p0}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$1;-><init>(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 119
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->getRegisterUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 121
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    return-object v1
.end method


# virtual methods
.method public executeRequest()V
    .locals 2

    .prologue
    .line 87
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webviewHolder:Landroid/view/ViewGroup;

    invoke-direct {p0}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->setupWebView()Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 88
    return-void
.end method

.method public getRegisterUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->signUpUrl:Ljava/lang/String;

    return-object v0
.end method

.method public onPause()V
    .locals 1

    .prologue
    .line 125
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 128
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->webView:Landroid/webkit/WebView;

    .line 130
    :cond_0
    return-void
.end method

.method public setSignUpUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "signUpUrl"    # Ljava/lang/String;

    .prologue
    .line 36
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->signUpUrl:Ljava/lang/String;

    .line 37
    return-void
.end method

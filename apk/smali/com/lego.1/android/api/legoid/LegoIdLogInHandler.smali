.class public Lcom/lego/android/api/legoid/LegoIdLogInHandler;
.super Ljava/lang/Object;
.source "LegoIdLogInHandler.java"

# interfaces
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;
    }
.end annotation


# instance fields
.field public androidCTX:Landroid/content/Context;

.field private ctx:Landroid/content/Context;

.field private currentUserHandler:Lcom/lego/android/api/legoid/LegoIdCurrentUser;

.field private loginUrl:Ljava/lang/String;

.field private obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;

.field private webView:Landroid/webkit/WebView;

.field private webviewHolder:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;)V
    .locals 4
    .param p1, "webviewplaceHolder"    # Landroid/view/ViewGroup;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;

    .prologue
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/webkit/CookieManager;->removeAllCookie()V

    .line 55
    iput-object p2, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->androidCTX:Landroid/content/Context;

    .line 57
    invoke-static {}, Lcom/lego/android/api/core/CoreSettings;->getInstance()Lcom/lego/android/api/core/CoreSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lego/android/api/core/CoreSettings;->isEndpointReady()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 59
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v2

    const-string v3, "MobileLoginUrl"

    invoke-virtual {v2, v3}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 61
    .local v1, "loginUrlFromEndpoint":Ljava/lang/String;
    sget-object v0, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 63
    .local v0, "experience":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    if-eqz v0, :cond_0

    .line 65
    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 67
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

    .line 73
    :goto_0
    invoke-virtual {p0, v1}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->setLoginUrl(Ljava/lang/String;)V

    .line 81
    .end local v0    # "experience":Ljava/lang/String;
    .end local v1    # "loginUrlFromEndpoint":Ljava/lang/String;
    :cond_0
    :goto_1
    iput-object p3, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;

    .line 82
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webviewHolder:Landroid/view/ViewGroup;

    .line 83
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->ctx:Landroid/content/Context;

    .line 84
    return-void

    .line 71
    .restart local v0    # "experience":Ljava/lang/String;
    .restart local v1    # "loginUrlFromEndpoint":Ljava/lang/String;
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

    .line 78
    .end local v0    # "experience":Ljava/lang/String;
    .end local v1    # "loginUrlFromEndpoint":Ljava/lang/String;
    :cond_2
    const-string v2, "LegoIdLogInHandler"

    const-string v3, "Endpoint is not ready"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method

.method static synthetic access$0(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)Landroid/webkit/WebView;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$1(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)V
    .locals 0

    .prologue
    .line 181
    invoke-direct {p0}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->checkLogin()V

    return-void
.end method

.method static synthetic access$2(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;

    return-object v0
.end method

.method private checkLogin()V
    .locals 2

    .prologue
    .line 182
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;

    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->androidCTX:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/lego/android/api/legoid/LegoIdCurrentUser;-><init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->currentUserHandler:Lcom/lego/android/api/legoid/LegoIdCurrentUser;

    .line 183
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->currentUserHandler:Lcom/lego/android/api/legoid/LegoIdCurrentUser;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->executeRequest()V

    .line 184
    return-void
.end method

.method private setupWebView()Landroid/webkit/WebView;
    .locals 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetJavaScriptEnabled"
        }
    .end annotation

    .prologue
    const/4 v5, -0x1

    const/4 v4, 0x1

    .line 95
    new-instance v1, Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    .line 96
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v4}, Landroid/webkit/WebView;->setInitialScale(I)V

    .line 97
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 98
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 99
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 102
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 103
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "/data/data/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/databases"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDatabasePath(Ljava/lang/String;)V

    .line 104
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 106
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    const/high16 v2, 0x2000000

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setScrollBarStyle(I)V

    .line 107
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    new-instance v2, Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;-><init>(Lcom/lego/android/api/legoid/LegoIdLogInHandler;Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 109
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 110
    .local v0, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    const/16 v2, 0x82

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->requestFocus(I)Z

    .line 113
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    new-instance v2, Lcom/lego/android/api/legoid/LegoIdLogInHandler$1;

    invoke-direct {v2, p0}, Lcom/lego/android/api/legoid/LegoIdLogInHandler$1;-><init>(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 127
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->getLoginUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 128
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webView:Landroid/webkit/WebView;

    return-object v1
.end method


# virtual methods
.method public StartLoginProcedure()V
    .locals 2

    .prologue
    .line 89
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->webviewHolder:Landroid/view/ViewGroup;

    invoke-direct {p0}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->setupWebView()Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 90
    return-void
.end method

.method public cancelRequest()V
    .locals 1

    .prologue
    .line 189
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->currentUserHandler:Lcom/lego/android/api/legoid/LegoIdCurrentUser;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->cancelRequest()V

    .line 190
    return-void
.end method

.method public getLoginUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->loginUrl:Ljava/lang/String;

    return-object v0
.end method

.method public onCurrentUserRequestCancelled(Ljava/lang/Boolean;)V
    .locals 0
    .param p1, "succes"    # Ljava/lang/Boolean;

    .prologue
    .line 204
    return-void
.end method

.method public onCurrentUserRequestComplete(Ljava/lang/String;)V
    .locals 1
    .param p1, "result"    # Ljava/lang/String;

    .prologue
    .line 195
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;

    invoke-interface {v0, p1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;->onLEGOIdLoginComplete(Ljava/lang/String;)V

    .line 196
    return-void
.end method

.method public onCurrentUserRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "errorMessage"    # Ljava/lang/String;

    .prologue
    .line 200
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;->onLEGOIdConnectionError(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V

    .line 201
    return-void
.end method

.method public onPause()V
    .locals 0

    .prologue
    .line 133
    return-void
.end method

.method public setLoginUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "loginUrl"    # Ljava/lang/String;

    .prologue
    .line 39
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->loginUrl:Ljava/lang/String;

    .line 40
    return-void
.end method

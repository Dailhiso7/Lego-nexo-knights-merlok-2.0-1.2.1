.class public Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;
.super Ljava/lang/Object;
.source "LegoIdGenericWebviewHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;
    }
.end annotation


# instance fields
.field private button:Landroid/widget/Button;

.field private buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

.field private ctx:Landroid/content/Context;

.field private obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;

.field private requestURL:Ljava/lang/String;

.field private webView:Landroid/webkit/WebView;

.field private webviewHolder:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;Ljava/lang/String;Landroid/widget/Button;Landroid/widget/FrameLayout$LayoutParams;)V
    .locals 0
    .param p1, "webviewplaceHolder"    # Landroid/view/ViewGroup;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;
    .param p4, "URL"    # Ljava/lang/String;
    .param p5, "btn"    # Landroid/widget/Button;
    .param p6, "buttonParams"    # Landroid/widget/FrameLayout$LayoutParams;

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p2, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->ctx:Landroid/content/Context;

    .line 37
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webviewHolder:Landroid/view/ViewGroup;

    .line 38
    iput-object p3, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;

    .line 39
    iput-object p4, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->requestURL:Ljava/lang/String;

    .line 40
    iput-object p5, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->button:Landroid/widget/Button;

    .line 41
    iput-object p6, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 42
    return-void
.end method

.method static synthetic access$0(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->obs:Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;

    return-object v0
.end method

.method static synthetic access$1(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Landroid/view/ViewGroup;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webviewHolder:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic access$2(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Landroid/webkit/WebView;
    .locals 1

    .prologue
    .line 30
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$3(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Landroid/widget/Button;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->button:Landroid/widget/Button;

    return-object v0
.end method

.method private setupWebView()Landroid/webkit/WebView;
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetJavaScriptEnabled"
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    .line 81
    new-instance v1, Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    .line 82
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->setInitialScale(I)V

    .line 83
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 84
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 85
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 86
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    const/high16 v2, 0x2000000

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setScrollBarStyle(I)V

    .line 87
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    new-instance v2, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;-><init>(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 89
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 90
    .local v0, "lp":Landroid/widget/LinearLayout$LayoutParams;
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    const/16 v2, 0x82

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->requestFocus(I)Z

    .line 93
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    new-instance v2, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$2;

    invoke-direct {v2, p0}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$2;-><init>(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 107
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->getRequestURL()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 108
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webView:Landroid/webkit/WebView;

    return-object v1
.end method


# virtual methods
.method public executeRequest()V
    .locals 4

    .prologue
    const/16 v3, 0xa

    const/4 v2, -0x2

    .line 50
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    if-nez v0, :cond_0

    .line 51
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x35

    invoke-direct {v0, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 52
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 53
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 56
    :cond_0
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->button:Landroid/widget/Button;

    if-nez v0, :cond_1

    .line 57
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->button:Landroid/widget/Button;

    .line 58
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->button:Landroid/widget/Button;

    const-string v1, "Close"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 59
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->button:Landroid/widget/Button;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setWidth(I)V

    .line 60
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->button:Landroid/widget/Button;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setHeight(I)V

    .line 64
    :cond_1
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->button:Landroid/widget/Button;

    new-instance v1, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$1;

    invoke-direct {v1, p0}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$1;-><init>(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webviewHolder:Landroid/view/ViewGroup;

    invoke-direct {p0}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->setupWebView()Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 74
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->webviewHolder:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->button:Landroid/widget/Button;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    return-void
.end method

.method public getRequestURL()Ljava/lang/String;
    .locals 3

    .prologue
    .line 155
    sget-object v0, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 157
    .local v0, "experience":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 159
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->requestURL:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 161
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->requestURL:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "&experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->requestURL:Ljava/lang/String;

    .line 170
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->requestURL:Ljava/lang/String;

    return-object v1

    .line 166
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->requestURL:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "?experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->requestURL:Ljava/lang/String;

    goto :goto_0
.end method

.method public onPause()V
    .locals 0

    .prologue
    .line 46
    return-void
.end method

.class Lcom/iperceptions/iperceptionssdk/WebViewInterface;
.super Ljava/lang/Object;
.source "WebViewInterface.java"


# instance fields
.field context:Landroid/content/Context;

.field dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Dialog;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "dialog"    # Landroid/app/Dialog;

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/iperceptions/iperceptionssdk/WebViewInterface;->context:Landroid/content/Context;

    .line 14
    iput-object p2, p0, Lcom/iperceptions/iperceptionssdk/WebViewInterface;->dialog:Landroid/app/Dialog;

    .line 15
    return-void
.end method


# virtual methods
.method public closeWebView()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    .line 19
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/WebViewInterface;->dialog:Landroid/app/Dialog;

    sget v2, Lcom/iperceptions/iperceptionssdk/R$id;->iperceptions_webview:I

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 20
    .local v0, "wv":Landroid/webkit/WebView;
    if-eqz v0, :cond_0

    .line 22
    const/4 v0, 0x0

    .line 24
    :cond_0
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/WebViewInterface;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 25
    return-void
.end method

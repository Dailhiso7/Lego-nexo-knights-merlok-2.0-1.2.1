.class Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;
.super Landroid/webkit/WebViewClient;
.source "LegoIdGenericWebviewHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallBack"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;


# direct methods
.method private constructor <init>(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)V
    .locals 0

    .prologue
    .line 111
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;->this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;)V
    .locals 0

    .prologue
    .line 111
    invoke-direct {p0, p1}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;-><init>(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 137
    invoke-static {}, Landroid/webkit/CookieSyncManager;->getInstance()Landroid/webkit/CookieSyncManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieSyncManager;->sync()V

    .line 139
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;->this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    invoke-static {v0}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->access$0(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;->onLEGOIdGenericWebviewUrlLoadCompleted()V

    .line 140
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 141
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "favicon"    # Landroid/graphics/Bitmap;

    .prologue
    .line 117
    invoke-static {}, Lcom/lego/android/api/core/CoreSettings;->getInstance()Lcom/lego/android/api/core/CoreSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/api/core/CoreSettings;->isEndpointReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 119
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;->this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    invoke-static {v0}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->access$0(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;->onLEGOIdGenericWebviewUrlLoadStarted()V

    .line 125
    :goto_0
    return-void

    .line 123
    :cond_0
    const-string v0, "LegoIdLoginHandler"

    const-string v1, "Endpoint is not ready"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "errorCode"    # I
    .param p3, "description"    # Ljava/lang/String;
    .param p4, "failingUrl"    # Ljava/lang/String;

    .prologue
    .line 147
    const-string v0, "<html><head></head><body></body></html>"

    .line 148
    .local v0, "emptyHtml":Ljava/lang/String;
    const-string v1, "text/html"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$CallBack;->this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    invoke-static {v1}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->access$0(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;

    move-result-object v1

    invoke-interface {v1, p2, p4}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;->onLEGOIdGenericWebviewLoadUrlError(ILjava/lang/String;)V

    .line 150
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "handler"    # Landroid/webkit/SslErrorHandler;
    .param p3, "error"    # Landroid/net/http/SslError;

    .prologue
    .line 130
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 132
    return-void
.end method

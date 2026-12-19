.class Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;
.super Landroid/webkit/WebViewClient;
.source "LegoIdLogInHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lego/android/api/legoid/LegoIdLogInHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallBack"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lego/android/api/legoid/LegoIdLogInHandler;


# direct methods
.method private constructor <init>(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)V
    .locals 0

    .prologue
    .line 135
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;->this$0:Lcom/lego/android/api/legoid/LegoIdLogInHandler;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/lego/android/api/legoid/LegoIdLogInHandler;Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;)V
    .locals 0

    .prologue
    .line 135
    invoke-direct {p0, p1}, Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;-><init>(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 167
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;->this$0:Lcom/lego/android/api/legoid/LegoIdLogInHandler;

    invoke-static {v0}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->access$2(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;->onLEGOIdLogInUrlLoadCompleted()V

    .line 168
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 169
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "favicon"    # Landroid/graphics/Bitmap;

    .prologue
    .line 141
    invoke-static {}, Lcom/lego/android/api/core/CoreSettings;->getInstance()Lcom/lego/android/api/core/CoreSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/api/core/CoreSettings;->isEndpointReady()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 143
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v0

    const-string v1, "MobileLoginSuccessUrl"

    invoke-virtual {v0, v1}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;->this$0:Lcom/lego/android/api/legoid/LegoIdLogInHandler;

    invoke-static {v0}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->access$0(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 146
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;->this$0:Lcom/lego/android/api/legoid/LegoIdLogInHandler;

    invoke-static {v0}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->access$1(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)V

    .line 156
    :goto_0
    return-void

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;->this$0:Lcom/lego/android/api/legoid/LegoIdLogInHandler;

    invoke-static {v0}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->access$2(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;->onLEGOIdLogInUrlLoadStarted()V

    goto :goto_0

    .line 154
    :cond_1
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
    .line 175
    const-string v0, "<html><head></head><body></body></html>"

    .line 176
    .local v0, "emptyHtml":Ljava/lang/String;
    const-string v1, "text/html"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogInHandler$CallBack;->this$0:Lcom/lego/android/api/legoid/LegoIdLogInHandler;

    invoke-static {v1}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->access$2(Lcom/lego/android/api/legoid/LegoIdLogInHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;

    move-result-object v1

    invoke-interface {v1, p2, p4}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;->onLEGOIdLoadUrlErrorReceived(ILjava/lang/String;)V

    .line 178
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "handler"    # Landroid/webkit/SslErrorHandler;
    .param p3, "error"    # Landroid/net/http/SslError;

    .prologue
    .line 161
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 163
    return-void
.end method

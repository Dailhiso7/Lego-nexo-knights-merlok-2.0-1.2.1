.class Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;
.super Landroid/webkit/WebViewClient;
.source "LEGOSDKWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lego/android/sdk/activities/LEGOSDKWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallBack"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;


# direct methods
.method private constructor <init>(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V
    .locals 0

    .prologue
    .line 320
    iput-object p1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/lego/android/sdk/activities/LEGOSDKWebView;Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;
    .param p2, "x1"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;

    .prologue
    .line 320
    invoke-direct {p0, p1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;-><init>(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 6
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 371
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$1100(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Landroid/view/Menu;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 372
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-virtual {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "action_browserBack"

    const-string v4, "id"

    iget-object v5, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-virtual {v5}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 373
    .local v1, "bedMenuItemID":I
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$1100(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Landroid/view/Menu;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 375
    .local v0, "bedMenuItem":Landroid/view/MenuItem;
    if-eqz v0, :cond_0

    .line 376
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$500(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v2

    if-nez v2, :cond_3

    .line 377
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 384
    .end local v0    # "bedMenuItem":Landroid/view/MenuItem;
    .end local v1    # "bedMenuItemID":I
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v3}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$700(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 385
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsRegister()Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

    move-result-object v2

    invoke-interface {v2}, Lcom/lego/android/sdk/legoid/Interfaces/IRegister;->onLEGOIdRegisterComplete()V

    .line 389
    :cond_1
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v3}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$1000(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 390
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$500(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Landroid/webkit/WebView;

    move-result-object v2

    const-string v3, "javascript:showCookies()"

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 403
    :cond_2
    :goto_1
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 404
    return-void

    .line 379
    .restart local v0    # "bedMenuItem":Landroid/view/MenuItem;
    .restart local v1    # "bedMenuItemID":I
    :cond_3
    const/4 v2, 0x1

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    goto :goto_0

    .line 392
    .end local v0    # "bedMenuItem":Landroid/view/MenuItem;
    .end local v1    # "bedMenuItemID":I
    :cond_4
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v3}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$800(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 393
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$500(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Landroid/webkit/WebView;

    move-result-object v2

    const-string v3, "javascript:showPrivacy()"

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_1

    .line 395
    :cond_5
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v3}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$900(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 396
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$500(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Landroid/webkit/WebView;

    move-result-object v2

    const-string v3, "javascript:showTerms())"

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_1

    .line 399
    :cond_6
    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v3}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$1200(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 400
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsGenericWebview()Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;

    move-result-object v2

    invoke-interface {v2}, Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;->onLEGOIdGenericWebviewComplete()V

    goto :goto_1
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "favicon"    # Landroid/graphics/Bitmap;

    .prologue
    .line 325
    invoke-static {}, Lcom/lego/android/sdk/core/CoreSettings;->getInstance()Lcom/lego/android/sdk/core/CoreSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/sdk/core/CoreSettings;->isEndpointReady()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 327
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$300(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 328
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v1

    const-string v2, "MobileLoginSuccessUrl"

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 329
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$500(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebView;->stopLoading()V

    .line 330
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$600(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V

    .line 352
    :cond_0
    :goto_0
    return-void

    .line 333
    :cond_1
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$700(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 335
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v1

    const-string v2, "MobileRegistrationSuccessUrl"

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 337
    .local v0, "registrationSuccessUrl":Ljava/lang/String;
    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 339
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-virtual {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->finish()V

    goto :goto_0

    .line 345
    .end local v0    # "registrationSuccessUrl":Ljava/lang/String;
    :cond_2
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$300(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 346
    const-string v1, "LegoIdLoginHandler"

    const-string v2, "Endpoint is not ready"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 348
    :cond_3
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$700(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 349
    const-string v1, "Register"

    const-string v2, "Endpoint is not ready"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "errorCode"    # I
    .param p3, "description"    # Ljava/lang/String;
    .param p4, "failingUrl"    # Ljava/lang/String;

    .prologue
    .line 410
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$300(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 411
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsLogin()Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    move-result-object v0

    invoke-interface {v0, p2, p4}, Lcom/lego/android/sdk/legoid/Interfaces/ILogin;->onLEGOIdLoginLoadUrlErrorReceived(ILjava/lang/String;)V

    .line 432
    :cond_0
    :goto_0
    return-void

    .line 413
    :cond_1
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$700(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 414
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsRegister()Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

    move-result-object v0

    invoke-interface {v0, p2, p4}, Lcom/lego/android/sdk/legoid/Interfaces/IRegister;->onLEGOIdRegisterLoadUrlErrorReceived(ILjava/lang/String;)V

    goto :goto_0

    .line 417
    :cond_2
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$1200(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 418
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsGenericWebview()Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;

    move-result-object v0

    invoke-interface {v0, p2, p4}, Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;->onLEGOIdGenericWebviewLoadUrlError(ILjava/lang/String;)V

    goto :goto_0

    .line 421
    :cond_3
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$1000(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 422
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsCookiePolicy()Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;->onCookiePolicyFailed()V

    goto :goto_0

    .line 425
    :cond_4
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$800(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 426
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsPrivacyPolicy()Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;->onPrivacyPolicyFailed()V

    goto :goto_0

    .line 429
    :cond_5
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$900(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 430
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsTermsOfUse()Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;->onTermsOfUseFailed()V

    goto/16 :goto_0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 358
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$800(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$900(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$400(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v2}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$1000(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 360
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 361
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$CallBack;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-virtual {v1, v0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->startActivity(Landroid/content/Intent;)V

    .line 362
    const/4 v1, 0x1

    .line 365
    .end local v0    # "intent":Landroid/content/Intent;
    :goto_0
    return v1

    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

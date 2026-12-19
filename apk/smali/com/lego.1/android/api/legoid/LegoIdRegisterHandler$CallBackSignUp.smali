.class Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;
.super Landroid/webkit/WebViewClient;
.source "LegoIdRegisterHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lego/android/api/legoid/LegoIdRegisterHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallBackSignUp"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lego/android/api/legoid/LegoIdRegisterHandler;


# direct methods
.method private constructor <init>(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)V
    .locals 0

    .prologue
    .line 132
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;->this$0:Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;)V
    .locals 0

    .prologue
    .line 132
    invoke-direct {p0, p1}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;-><init>(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 5
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 137
    invoke-static {}, Lcom/lego/android/api/core/CoreSettings;->getInstance()Lcom/lego/android/api/core/CoreSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lego/android/api/core/CoreSettings;->isEndpointReady()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 139
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v2

    const-string v3, "MobileRegistrationSuccessUrl"

    invoke-virtual {v2, v3}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 141
    .local v1, "registrationSuccessUrl":Ljava/lang/String;
    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 143
    const-string v0, "<html><head></head><body></body></html>"

    .line 144
    .local v0, "emptyPage":Ljava/lang/String;
    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;->this$0:Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    invoke-static {v2}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->access$0(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)Landroid/webkit/WebView;

    move-result-object v2

    const-string v3, "text/html"

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v3, v4}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    .end local v0    # "emptyPage":Ljava/lang/String;
    :cond_0
    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;->this$0:Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    invoke-static {v2}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->access$1(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;

    move-result-object v2

    invoke-interface {v2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;->onLEGOIdRegisterUrlLoadCompleted()V

    .line 154
    .end local v1    # "registrationSuccessUrl":Ljava/lang/String;
    :goto_0
    return-void

    .line 152
    :cond_1
    const-string v2, "LegoIdRegisterHandler"

    const-string v3, "Endpoint is not ready"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "favicon"    # Landroid/graphics/Bitmap;

    .prologue
    .line 159
    invoke-static {}, Lcom/lego/android/api/core/CoreSettings;->getInstance()Lcom/lego/android/api/core/CoreSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/api/core/CoreSettings;->isEndpointReady()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 161
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v1

    const-string v2, "MobileRegistrationSuccessUrl"

    invoke-virtual {v1, v2}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 163
    .local v0, "registrationSuccessUrl":Ljava/lang/String;
    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 164
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;->this$0:Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    invoke-static {v1}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->access$0(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebView;->stopLoading()V

    .line 165
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;->this$0:Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    invoke-static {v1}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->access$1(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;

    move-result-object v1

    invoke-interface {v1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;->onLEGOIdRegisterComplete()V

    .line 176
    .end local v0    # "registrationSuccessUrl":Ljava/lang/String;
    :goto_0
    return-void

    .line 168
    .restart local v0    # "registrationSuccessUrl":Ljava/lang/String;
    :cond_0
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;->this$0:Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    invoke-static {v1}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->access$1(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;

    move-result-object v1

    invoke-interface {v1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;->onLEGOIdRegisterUrlLoadStarted()V

    goto :goto_0

    .line 174
    .end local v0    # "registrationSuccessUrl":Ljava/lang/String;
    :cond_1
    const-string v1, "LegoIdRegisterHandler"

    const-string v2, "Endpoint is not ready"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "errorCode"    # I
    .param p3, "description"    # Ljava/lang/String;
    .param p4, "failingUrl"    # Ljava/lang/String;

    .prologue
    .line 181
    const-string v0, "<html><head></head><body></body></html>"

    .line 182
    .local v0, "emptyPage":Ljava/lang/String;
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;->this$0:Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    invoke-static {v1}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->access$0(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)Landroid/webkit/WebView;

    move-result-object v1

    const-string v2, "text/html"

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler$CallBackSignUp;->this$0:Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    invoke-static {v1}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->access$1(Lcom/lego/android/api/legoid/LegoIdRegisterHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;

    move-result-object v1

    invoke-interface {v1, p2, p4}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;->onLEGOIdLoadUrlErrorReceived(ILjava/lang/String;)V

    .line 185
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "handler"    # Landroid/webkit/SslErrorHandler;
    .param p3, "error"    # Landroid/net/http/SslError;

    .prologue
    .line 190
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 192
    return-void
.end method

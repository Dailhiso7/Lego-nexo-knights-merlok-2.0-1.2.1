.class public Lcom/lego/android/sdk/legoid/Login;
.super Ljava/lang/Object;
.source "Login.java"

# interfaces
.implements Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;


# instance fields
.field private ctx:Landroid/content/Context;

.field private currentUser:Lcom/lego/android/sdk/legoid/CurrentUser;

.field private loginUrl:Ljava/lang/String;

.field private obs:Lcom/lego/android/sdk/legoid/Interfaces/ILogin;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/lego/android/sdk/legoid/Interfaces/ILogin;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "obs"    # Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/Login;->ctx:Landroid/content/Context;

    .line 39
    iput-object p2, p0, Lcom/lego/android/sdk/legoid/Login;->obs:Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    .line 41
    invoke-static {}, Lcom/lego/android/sdk/core/CoreSettings;->getInstance()Lcom/lego/android/sdk/core/CoreSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lego/android/sdk/core/CoreSettings;->isEndpointReady()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 43
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v2

    const-string v3, "MobileLoginUrl"

    invoke-virtual {v2, v3}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 45
    .local v1, "loginUrlFromEndpoint":Ljava/lang/String;
    sget-object v0, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 47
    .local v0, "experience":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    .line 49
    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 51
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "&experience="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 57
    :goto_0
    invoke-virtual {p0, v1}, Lcom/lego/android/sdk/legoid/Login;->setLoginUrl(Ljava/lang/String;)V

    .line 64
    .end local v0    # "experience":Ljava/lang/String;
    .end local v1    # "loginUrlFromEndpoint":Ljava/lang/String;
    :cond_0
    :goto_1
    return-void

    .line 55
    .restart local v0    # "experience":Ljava/lang/String;
    .restart local v1    # "loginUrlFromEndpoint":Ljava/lang/String;
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "?experience="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 62
    .end local v0    # "experience":Ljava/lang/String;
    .end local v1    # "loginUrlFromEndpoint":Ljava/lang/String;
    :cond_2
    const-string v2, "Login"

    const-string v3, "Endpoint is not ready"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method


# virtual methods
.method public cancelRequest()V
    .locals 1

    .prologue
    .line 88
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Login;->currentUser:Lcom/lego/android/sdk/legoid/CurrentUser;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/CurrentUser;->cancelRequest()V

    .line 89
    return-void
.end method

.method public getLoginUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Login;->loginUrl:Ljava/lang/String;

    return-object v0
.end method

.method public onCurrentUserRequestCancelled(Ljava/lang/Boolean;)V
    .locals 0
    .param p1, "success"    # Ljava/lang/Boolean;

    .prologue
    .line 102
    return-void
.end method

.method public onCurrentUserRequestComplete(Ljava/lang/String;)V
    .locals 1
    .param p1, "result"    # Ljava/lang/String;

    .prologue
    .line 93
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Login;->obs:Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    invoke-interface {v0, p1}, Lcom/lego/android/sdk/legoid/Interfaces/ILogin;->onLEGOIdLoginComplete(Ljava/lang/String;)V

    .line 94
    return-void
.end method

.method public onCurrentUserRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "errorMessage"    # Ljava/lang/String;

    .prologue
    .line 98
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Login;->obs:Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/legoid/Interfaces/ILogin;->onLEGOIdLoginConnectionError(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 99
    return-void
.end method

.method public presentLogin()V
    .locals 4

    .prologue
    .line 71
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v1

    iget-object v2, p0, Lcom/lego/android/sdk/legoid/Login;->obs:Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsLogin(Lcom/lego/android/sdk/legoid/Interfaces/ILogin;)V

    .line 73
    invoke-static {}, Lcom/lego/android/sdk/core/CoreSettings;->getInstance()Lcom/lego/android/sdk/core/CoreSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/sdk/core/CoreSettings;->isEndpointReady()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 75
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/CookieManager;->removeAllCookie()V

    .line 76
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/lego/android/sdk/legoid/Login;->ctx:Landroid/content/Context;

    const-class v2, Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 77
    .local v0, "myIntent":Landroid/content/Intent;
    const-string v1, "path"

    invoke-virtual {p0}, Lcom/lego/android/sdk/legoid/Login;->getLoginUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 78
    const-string v1, "workKey"

    const-string v2, "login"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 79
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/Login;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 84
    .end local v0    # "myIntent":Landroid/content/Intent;
    :goto_0
    return-void

    .line 82
    :cond_0
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsLogin()Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    move-result-object v1

    sget-object v2, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    const-string v3, "LEGODID Endpoint is not ready"

    invoke-interface {v1, v2, v3}, Lcom/lego/android/sdk/legoid/Interfaces/ILogin;->onLEGOIdLoginConnectionError(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setLoginUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "loginUrl"    # Ljava/lang/String;

    .prologue
    .line 28
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/Login;->loginUrl:Ljava/lang/String;

    .line 29
    return-void
.end method

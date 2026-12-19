.class public Lcom/lego/android/sdk/legoid/Register;
.super Ljava/lang/Object;
.source "Register.java"


# instance fields
.field private ctx:Landroid/content/Context;

.field private obs:Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

.field private signUpUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/lego/android/sdk/legoid/Interfaces/IRegister;)V
    .locals 4
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "obs"    # Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    sget-object v0, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 30
    .local v0, "experience":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/sdk/core/CoreSettings;->getInstance()Lcom/lego/android/sdk/core/CoreSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lego/android/sdk/core/CoreSettings;->isEndpointReady()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 32
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v2

    const-string v3, "MobileRegistrationUrl"

    invoke-virtual {v2, v3}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 35
    .local v1, "signupUrl":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    .line 37
    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 39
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

    .line 48
    :cond_0
    :goto_0
    invoke-virtual {p0, v1}, Lcom/lego/android/sdk/legoid/Register;->setSignUpUrl(Ljava/lang/String;)V

    .line 55
    .end local v1    # "signupUrl":Ljava/lang/String;
    :goto_1
    iput-object p2, p0, Lcom/lego/android/sdk/legoid/Register;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

    .line 56
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/Register;->ctx:Landroid/content/Context;

    .line 57
    return-void

    .line 44
    .restart local v1    # "signupUrl":Ljava/lang/String;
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

    .line 52
    .end local v1    # "signupUrl":Ljava/lang/String;
    :cond_2
    const-string v2, "LegoRegisterHandler"

    const-string v3, "Endpoint is not ready"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1
.end method


# virtual methods
.method public getRegisterUrl()Ljava/lang/String;
    .locals 1

    .prologue
    .line 79
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Register;->signUpUrl:Ljava/lang/String;

    return-object v0
.end method

.method public presentRegister()V
    .locals 4

    .prologue
    .line 64
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v1

    iget-object v2, p0, Lcom/lego/android/sdk/legoid/Register;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsRegister(Lcom/lego/android/sdk/legoid/Interfaces/IRegister;)V

    .line 66
    invoke-static {}, Lcom/lego/android/sdk/core/CoreSettings;->getInstance()Lcom/lego/android/sdk/core/CoreSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/sdk/core/CoreSettings;->isEndpointReady()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 68
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/lego/android/sdk/legoid/Register;->ctx:Landroid/content/Context;

    const-class v2, Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 69
    .local v0, "myIntent":Landroid/content/Intent;
    const-string v1, "path"

    invoke-virtual {p0}, Lcom/lego/android/sdk/legoid/Register;->getRegisterUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 70
    const-string v1, "workKey"

    const-string v2, "register"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 71
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/Register;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 76
    .end local v0    # "myIntent":Landroid/content/Intent;
    :goto_0
    return-void

    .line 74
    :cond_0
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsRegister()Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

    move-result-object v1

    const/16 v2, 0x64

    const-string v3, "LEGOID Endpoint is not ready"

    invoke-interface {v1, v2, v3}, Lcom/lego/android/sdk/legoid/Interfaces/IRegister;->onLEGOIdRegisterLoadUrlErrorReceived(ILjava/lang/String;)V

    goto :goto_0
.end method

.method public setSignUpUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "signUpUrl"    # Ljava/lang/String;

    .prologue
    .line 83
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/Register;->signUpUrl:Ljava/lang/String;

    .line 84
    return-void
.end method

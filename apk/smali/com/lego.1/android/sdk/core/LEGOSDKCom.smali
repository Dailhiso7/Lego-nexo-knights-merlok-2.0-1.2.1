.class public Lcom/lego/android/sdk/core/LEGOSDKCom;
.super Ljava/lang/Object;
.source "LEGOSDKCom.java"


# static fields
.field private static _instance:Lcom/lego/android/sdk/core/LEGOSDKCom;


# instance fields
.field private obsCookiePolicy:Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;

.field private obsGenericWebview:Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;

.field private obsLogin:Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

.field private obsParentalGate:Lcom/lego/android/sdk/legal/interfaces/IParentalGate;

.field private obsPrivacyPolicy:Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;

.field private obsRegister:Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

.field private obsTermsOfUse:Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;
    .locals 2

    .prologue
    .line 83
    const-class v1, Lcom/lego/android/sdk/core/LEGOSDKCom;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/lego/android/sdk/core/LEGOSDKCom;->_instance:Lcom/lego/android/sdk/core/LEGOSDKCom;

    if-nez v0, :cond_0

    .line 85
    new-instance v0, Lcom/lego/android/sdk/core/LEGOSDKCom;

    invoke-direct {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;-><init>()V

    sput-object v0, Lcom/lego/android/sdk/core/LEGOSDKCom;->_instance:Lcom/lego/android/sdk/core/LEGOSDKCom;

    .line 87
    :cond_0
    sget-object v0, Lcom/lego/android/sdk/core/LEGOSDKCom;->_instance:Lcom/lego/android/sdk/core/LEGOSDKCom;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    .line 83
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public getObsCookiePolicy()Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;
    .locals 1

    .prologue
    .line 53
    iget-object v0, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsCookiePolicy:Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;

    return-object v0
.end method

.method public getObsGenericWebview()Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsGenericWebview:Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;

    return-object v0
.end method

.method public getObsLogin()Lcom/lego/android/sdk/legoid/Interfaces/ILogin;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsLogin:Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    return-object v0
.end method

.method public getObsParentalGate()Lcom/lego/android/sdk/legal/interfaces/IParentalGate;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsParentalGate:Lcom/lego/android/sdk/legal/interfaces/IParentalGate;

    return-object v0
.end method

.method public getObsPrivacyPolicy()Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;
    .locals 1

    .prologue
    .line 61
    iget-object v0, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsPrivacyPolicy:Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;

    return-object v0
.end method

.method public getObsRegister()Lcom/lego/android/sdk/legoid/Interfaces/IRegister;
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsRegister:Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

    return-object v0
.end method

.method public getObsTermsOfUse()Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;
    .locals 1

    .prologue
    .line 69
    iget-object v0, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsTermsOfUse:Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;

    return-object v0
.end method

.method public setObsCookiePolicy(Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;)V
    .locals 0
    .param p1, "obsCookiePolicy"    # Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;

    .prologue
    .line 57
    iput-object p1, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsCookiePolicy:Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;

    .line 58
    return-void
.end method

.method public setObsGenericWebview(Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;)V
    .locals 0
    .param p1, "obsGenericWebview"    # Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;

    .prologue
    .line 49
    iput-object p1, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsGenericWebview:Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;

    .line 50
    return-void
.end method

.method public setObsLogin(Lcom/lego/android/sdk/legoid/Interfaces/ILogin;)V
    .locals 0
    .param p1, "obsLogin"    # Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    .prologue
    .line 32
    iput-object p1, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsLogin:Lcom/lego/android/sdk/legoid/Interfaces/ILogin;

    .line 33
    return-void
.end method

.method public setObsParentalGate(Lcom/lego/android/sdk/legal/interfaces/IParentalGate;)V
    .locals 0
    .param p1, "obsParentalGate"    # Lcom/lego/android/sdk/legal/interfaces/IParentalGate;

    .prologue
    .line 25
    iput-object p1, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsParentalGate:Lcom/lego/android/sdk/legal/interfaces/IParentalGate;

    return-void
.end method

.method public setObsPrivacyPolicy(Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;)V
    .locals 0
    .param p1, "obsPrivacyPolicy"    # Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;

    .prologue
    .line 65
    iput-object p1, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsPrivacyPolicy:Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;

    .line 66
    return-void
.end method

.method public setObsRegister(Lcom/lego/android/sdk/legoid/Interfaces/IRegister;)V
    .locals 0
    .param p1, "obsRegister"    # Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

    .prologue
    .line 40
    iput-object p1, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsRegister:Lcom/lego/android/sdk/legoid/Interfaces/IRegister;

    .line 41
    return-void
.end method

.method public setObsTermsOfUse(Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;)V
    .locals 0
    .param p1, "obsTermsOfUse"    # Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;

    .prologue
    .line 73
    iput-object p1, p0, Lcom/lego/android/sdk/core/LEGOSDKCom;->obsTermsOfUse:Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;

    .line 74
    return-void
.end method

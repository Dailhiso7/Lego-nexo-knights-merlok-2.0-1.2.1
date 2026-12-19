.class public final Lcom/lego/android/api/legoid/LegoIdService;
.super Ljava/lang/Object;
.source "LegoIdService.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLegoIdSignInHandler(Landroid/view/ViewGroup;Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;)Lcom/lego/android/api/legoid/LegoIdLogInHandler;
    .locals 1
    .param p0, "webviewplaceHolder"    # Landroid/view/ViewGroup;
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "observer"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;

    .prologue
    .line 12
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;

    invoke-direct {v0, p0, p1, p2}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;-><init>(Landroid/view/ViewGroup;Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;)V

    return-object v0
.end method

.method public static getLegoIdSignUpHandler(Landroid/view/ViewGroup;Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;)Lcom/lego/android/api/legoid/LegoIdRegisterHandler;
    .locals 1
    .param p0, "webviewplaceHolder"    # Landroid/view/ViewGroup;
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "observer"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;

    .prologue
    .line 16
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    invoke-direct {v0, p0, p1, p2}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;-><init>(Landroid/view/ViewGroup;Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;)V

    return-object v0
.end method

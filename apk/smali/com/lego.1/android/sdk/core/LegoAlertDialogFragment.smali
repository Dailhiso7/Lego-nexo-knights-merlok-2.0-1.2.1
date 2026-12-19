.class public Lcom/lego/android/sdk/core/LegoAlertDialogFragment;
.super Landroid/app/DialogFragment;
.source "LegoAlertDialogFragment.java"


# static fields
.field private static alertMessage:Ljava/lang/String;

.field private static alertOkButtonText:Ljava/lang/String;

.field private static alertTitle:Ljava/lang/String;

.field private static context:Landroid/content/Context;


# instance fields
.field private alertDialogListener:Lcom/lego/android/sdk/core/interfaces/ILegoAlertDialogListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 15
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/lego/android/sdk/core/LegoAlertDialogFragment;)Lcom/lego/android/sdk/core/interfaces/ILegoAlertDialogListener;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/core/LegoAlertDialogFragment;

    .prologue
    .line 15
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->alertDialogListener:Lcom/lego/android/sdk/core/interfaces/ILegoAlertDialogListener;

    return-object v0
.end method

.method public static newInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Lcom/lego/android/sdk/core/LegoAlertDialogFragment;
    .locals 1
    .param p0, "title"    # Ljava/lang/String;
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "okText"    # Ljava/lang/String;
    .param p3, "ctx"    # Landroid/content/Context;

    .prologue
    .line 25
    new-instance v0, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;

    invoke-direct {v0}, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;-><init>()V

    .line 27
    .local v0, "adFragment":Lcom/lego/android/sdk/core/LegoAlertDialogFragment;
    sput-object p0, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->alertTitle:Ljava/lang/String;

    .line 28
    sput-object p1, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->alertMessage:Ljava/lang/String;

    .line 29
    sput-object p2, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->alertOkButtonText:Ljava/lang/String;

    .line 30
    sput-object p3, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->context:Landroid/content/Context;

    .line 32
    return-object v0
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 42
    new-instance v0, Landroid/app/AlertDialog$Builder;

    sget-object v1, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 43
    .local v0, "alertDialogBuilder":Landroid/app/AlertDialog$Builder;
    sget-object v1, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->alertTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 44
    sget-object v1, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->alertMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 45
    sget-object v1, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->alertOkButtonText:Ljava/lang/String;

    new-instance v2, Lcom/lego/android/sdk/core/LegoAlertDialogFragment$1;

    invoke-direct {v2, p0}, Lcom/lego/android/sdk/core/LegoAlertDialogFragment$1;-><init>(Lcom/lego/android/sdk/core/LegoAlertDialogFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 57
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    return-object v1
.end method

.method public setLegoAlertDialogListener(Lcom/lego/android/sdk/core/interfaces/ILegoAlertDialogListener;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/sdk/core/interfaces/ILegoAlertDialogListener;

    .prologue
    .line 36
    iput-object p1, p0, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->alertDialogListener:Lcom/lego/android/sdk/core/interfaces/ILegoAlertDialogListener;

    .line 37
    return-void
.end method

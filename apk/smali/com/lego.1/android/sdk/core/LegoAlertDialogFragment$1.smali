.class Lcom/lego/android/sdk/core/LegoAlertDialogFragment$1;
.super Ljava/lang/Object;
.source "LegoAlertDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lego/android/sdk/core/LegoAlertDialogFragment;


# direct methods
.method constructor <init>(Lcom/lego/android/sdk/core/LegoAlertDialogFragment;)V
    .locals 0
    .param p1, "this$0"    # Lcom/lego/android/sdk/core/LegoAlertDialogFragment;

    .prologue
    .line 45
    iput-object p1, p0, Lcom/lego/android/sdk/core/LegoAlertDialogFragment$1;->this$0:Lcom/lego/android/sdk/core/LegoAlertDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 49
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoAlertDialogFragment$1;->this$0:Lcom/lego/android/sdk/core/LegoAlertDialogFragment;

    invoke-static {v0}, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->access$000(Lcom/lego/android/sdk/core/LegoAlertDialogFragment;)Lcom/lego/android/sdk/core/interfaces/ILegoAlertDialogListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 50
    iget-object v0, p0, Lcom/lego/android/sdk/core/LegoAlertDialogFragment$1;->this$0:Lcom/lego/android/sdk/core/LegoAlertDialogFragment;

    invoke-static {v0}, Lcom/lego/android/sdk/core/LegoAlertDialogFragment;->access$000(Lcom/lego/android/sdk/core/LegoAlertDialogFragment;)Lcom/lego/android/sdk/core/interfaces/ILegoAlertDialogListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/sdk/core/interfaces/ILegoAlertDialogListener;->onLegoAlertDialogOkClicked()V

    .line 53
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 54
    return-void
.end method

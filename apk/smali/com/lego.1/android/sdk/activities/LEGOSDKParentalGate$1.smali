.class Lcom/lego/android/sdk/activities/LEGOSDKParentalGate$1;
.super Ljava/lang/Object;
.source "LEGOSDKParentalGate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->buttonActionDoneCalc()Landroid/view/View$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;


# direct methods
.method constructor <init>(Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;)V
    .locals 0
    .param p1, "this$0"    # Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;

    .prologue
    .line 68
    iput-object p1, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate$1;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 71
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate$1;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;

    invoke-static {v0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->access$100(Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate$1;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;

    invoke-static {v1}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->access$000(Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsParentalGate()Lcom/lego/android/sdk/legal/interfaces/IParentalGate;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/legal/interfaces/IParentalGate;->onParentalGateCompleted(Ljava/lang/Boolean;)V

    .line 76
    :goto_0
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsParentalGate(Lcom/lego/android/sdk/legal/interfaces/IParentalGate;)V

    .line 77
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate$1;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;

    invoke-virtual {v0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->finish()V

    .line 78
    return-void

    .line 74
    :cond_0
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsParentalGate()Lcom/lego/android/sdk/legal/interfaces/IParentalGate;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/legal/interfaces/IParentalGate;->onParentalGateCompleted(Ljava/lang/Boolean;)V

    goto :goto_0
.end method

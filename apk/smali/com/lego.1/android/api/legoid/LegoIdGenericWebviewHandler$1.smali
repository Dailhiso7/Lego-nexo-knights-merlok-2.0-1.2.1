.class Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$1;
.super Ljava/lang/Object;
.source "LegoIdGenericWebviewHandler.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->executeRequest()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;


# direct methods
.method constructor <init>(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$1;->this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 67
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$1;->this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    invoke-static {v0}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->access$1(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$1;->this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    invoke-static {v1}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->access$2(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 68
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$1;->this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    invoke-static {v0}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->access$1(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$1;->this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    invoke-static {v1}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->access$3(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 69
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler$1;->this$0:Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    invoke-static {v0}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->access$0(Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;)Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;

    move-result-object v0

    invoke-interface {v0}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;->onLEGOIdGenericWebviewClosed()V

    .line 70
    return-void
.end method

.class Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;
.super Ljava/lang/Object;
.source "iPerceptionsSDK.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showFloatingButton(IIIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

.field final synthetic val$isCommentCard:Z

.field final synthetic val$langId:I

.field final synthetic val$projectId:I


# direct methods
.method constructor <init>(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;IIZ)V
    .locals 0
    .param p1, "this$0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    .prologue
    .line 282
    iput-object p1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iput p2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;->val$projectId:I

    iput p3, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;->val$langId:I

    iput-boolean p4, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;->val$isCommentCard:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 286
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;->val$projectId:I

    iget v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;->val$langId:I

    iget-boolean v3, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;->val$isCommentCard:Z

    invoke-static {v0, v1, v2, v3}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$000(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;IIZ)V

    .line 289
    iget-boolean v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;->val$isCommentCard:Z

    if-nez v0, :cond_0

    .line 290
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 292
    :cond_0
    return-void
.end method

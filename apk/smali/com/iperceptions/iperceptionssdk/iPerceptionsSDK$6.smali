.class Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;
.super Ljava/lang/Object;
.source "iPerceptionsSDK.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showInvitation(IIZLjava/util/EnumSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

.field final synthetic val$hasCommentCard:Z

.field final synthetic val$langId:I

.field final synthetic val$options:Ljava/util/EnumSet;

.field final synthetic val$projectId:I


# direct methods
.method constructor <init>(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;IILjava/util/EnumSet;Z)V
    .locals 0
    .param p1, "this$0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    .prologue
    .line 433
    iput-object p1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iput p2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$projectId:I

    iput p3, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$langId:I

    iput-object p4, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$options:Ljava/util/EnumSet;

    iput-boolean p5, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$hasCommentCard:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "id"    # I

    .prologue
    const/4 v5, 0x1

    .line 435
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$projectId:I

    iget v3, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$langId:I

    invoke-static {v1, v2, v3, v5}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$600(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;IIZ)Ljava/lang/String;

    move-result-object v0

    .line 437
    .local v0, "url":Ljava/lang/String;
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    invoke-static {v1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$700(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 438
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$projectId:I

    invoke-static {v1, v2, v0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$800(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;ILjava/lang/String;)V

    .line 440
    :cond_0
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$options:Ljava/util/EnumSet;

    sget-object v2, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->SKIP_SURVEY_ICON_DISPLAY:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    invoke-virtual {v1, v2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 441
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$projectId:I

    iget v3, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$langId:I

    iget-boolean v4, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$hasCommentCard:Z

    invoke-static {v1, v2, v3, v4}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$000(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;IIZ)V

    .line 445
    :goto_0
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    .line 446
    invoke-static {v1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$300(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)Landroid/app/Activity;

    move-result-object v1

    sget v2, Lcom/iperceptions/iperceptionssdk/R$string;->iperceptions_accept_invitation_toast_message:I

    .line 445
    invoke-static {v1, v2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    .line 448
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 450
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget-object v1, v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    iget v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$projectId:I

    iget v3, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$langId:I

    invoke-virtual {v1, v2, v3, v5}, Lcom/iperceptions/iperceptionssdk/Config;->setPreferenceFromLocal(IIZ)V

    .line 451
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 452
    return-void

    .line 443
    :cond_1
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$projectId:I

    iget v3, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;->val$langId:I

    invoke-static {v1, v2, v3}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$900(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;II)V

    goto :goto_0
.end method

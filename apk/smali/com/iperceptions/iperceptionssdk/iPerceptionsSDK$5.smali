.class Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$5;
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


# direct methods
.method constructor <init>(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)V
    .locals 0
    .param p1, "this$0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    .prologue
    .line 456
    iput-object p1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$5;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "id"    # I

    .prologue
    .line 458
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 459
    return-void
.end method

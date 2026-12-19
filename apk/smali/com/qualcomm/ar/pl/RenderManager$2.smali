.class Lcom/qualcomm/ar/pl/RenderManager$2;
.super Ljava/lang/Object;
.source "RenderManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qualcomm/ar/pl/RenderManager;->removeOverlay(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qualcomm/ar/pl/RenderManager;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/qualcomm/ar/pl/RenderManager;Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 357
    iput-object p1, p0, Lcom/qualcomm/ar/pl/RenderManager$2;->this$0:Lcom/qualcomm/ar/pl/RenderManager;

    iput-object p2, p0, Lcom/qualcomm/ar/pl/RenderManager$2;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/qualcomm/ar/pl/RenderManager$2;->val$view:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 360
    new-instance v0, Lcom/qualcomm/ar/pl/DrawOverlayView;

    iget-object v1, p0, Lcom/qualcomm/ar/pl/RenderManager$2;->val$activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/qualcomm/ar/pl/DrawOverlayView;-><init>(Landroid/content/Context;)V

    .line 361
    .local v0, "wm":Lcom/qualcomm/ar/pl/DrawOverlayView;
    iget-object v1, p0, Lcom/qualcomm/ar/pl/RenderManager$2;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/qualcomm/ar/pl/RenderManager$2;->val$view:Landroid/view/View;

    invoke-virtual {v0, v1, v2}, Lcom/qualcomm/ar/pl/DrawOverlayView;->removeOverlay(Landroid/app/Activity;Landroid/view/View;)V

    .line 362
    return-void
.end method

.class Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;
.super Ljava/lang/Object;
.source "CheckUpdateService.java"

# interfaces
.implements Lcom/qihoo/appstore/updatelib/ProgressListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qihoo/appstore/updatelib/CheckUpdateService;->doDownload(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mLastProgress:I

.field final synthetic this$0:Lcom/qihoo/appstore/updatelib/CheckUpdateService;

.field final synthetic val$info:Lcom/qihoo/appstore/updatelib/DownloadInfo;

.field final synthetic val$resultData:Landroid/os/Bundle;

.field final synthetic val$resultReceiver:Landroid/os/ResultReceiver;


# direct methods
.method constructor <init>(Lcom/qihoo/appstore/updatelib/CheckUpdateService;Lcom/qihoo/appstore/updatelib/DownloadInfo;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V
    .locals 1

    .prologue
    .line 368
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->this$0:Lcom/qihoo/appstore/updatelib/CheckUpdateService;

    iput-object p2, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->val$info:Lcom/qihoo/appstore/updatelib/DownloadInfo;

    iput-object p3, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->val$resultData:Landroid/os/Bundle;

    iput-object p4, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->val$resultReceiver:Landroid/os/ResultReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 370
    const/4 v0, -0x1

    iput v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->mLastProgress:I

    return-void
.end method


# virtual methods
.method public onProgressChanged(JJ)V
    .locals 7
    .param p1, "progress"    # J
    .param p3, "max"    # J

    .prologue
    .line 374
    const/high16 v0, 0x42c80000    # 100.0f

    long-to-float v1, p1

    mul-float/2addr v0, v1

    long-to-float v1, p3

    div-float/2addr v0, v1

    float-to-int v6, v0

    .line 375
    .local v6, "per":I
    iget v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->mLastProgress:I

    if-eq v0, v6, :cond_1

    .line 376
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->val$info:Lcom/qihoo/appstore/updatelib/DownloadInfo;

    iget-boolean v0, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    if-eqz v0, :cond_0

    .line 377
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->this$0:Lcom/qihoo/appstore/updatelib/CheckUpdateService;

    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->val$info:Lcom/qihoo/appstore/updatelib/DownloadInfo;

    iget-object v1, v1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->title:Ljava/lang/String;

    move-wide v2, p1

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyDownloadProgress(Landroid/content/Context;Ljava/lang/String;JJ)V

    .line 381
    :cond_0
    iput v6, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->mLastProgress:I

    .line 383
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->val$resultData:Landroid/os/Bundle;

    const-string v1, "progress"

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 384
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->val$resultData:Landroid/os/Bundle;

    const-string v1, "max"

    invoke-virtual {v0, v1, p3, p4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 385
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->this$0:Lcom/qihoo/appstore/updatelib/CheckUpdateService;

    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->val$resultReceiver:Landroid/os/ResultReceiver;

    const/16 v2, 0x12

    iget-object v3, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;->val$resultData:Landroid/os/Bundle;

    invoke-static {v0, v1, v2, v3}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->access$000(Lcom/qihoo/appstore/updatelib/CheckUpdateService;Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V

    .line 388
    :cond_1
    return-void
.end method

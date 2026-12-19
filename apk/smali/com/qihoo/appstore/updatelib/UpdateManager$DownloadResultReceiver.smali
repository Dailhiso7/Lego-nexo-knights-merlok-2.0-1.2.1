.class Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;
.super Landroid/os/ResultReceiver;
.source "UpdateManager.java"

# interfaces
.implements Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qihoo/appstore/updatelib/UpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DownloadResultReceiver"
.end annotation


# instance fields
.field private mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;


# direct methods
.method public constructor <init>(Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;

    .prologue
    .line 295
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    .line 296
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;

    .line 297
    return-void
.end method


# virtual methods
.method public onDownloadCompleted(Lcom/qihoo/appstore/updatelib/AppInfo;ZLandroid/os/Bundle;)V
    .locals 1
    .param p1, "updateInfo"    # Lcom/qihoo/appstore/updatelib/AppInfo;
    .param p2, "status"    # Z
    .param p3, "data"    # Landroid/os/Bundle;

    .prologue
    .line 315
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;

    if-eqz v0, :cond_0

    .line 316
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;

    invoke-interface {v0, p1, p2, p3}, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;->onDownloadCompleted(Lcom/qihoo/appstore/updatelib/AppInfo;ZLandroid/os/Bundle;)V

    .line 318
    :cond_0
    return-void
.end method

.method public onDownloadProgress(Lcom/qihoo/appstore/updatelib/AppInfo;JJ)V
    .locals 6
    .param p1, "updateInfo"    # Lcom/qihoo/appstore/updatelib/AppInfo;
    .param p2, "progress"    # J
    .param p4, "max"    # J

    .prologue
    .line 308
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;

    if-eqz v0, :cond_0

    .line 309
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-interface/range {v0 .. v5}, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;->onDownloadProgress(Lcom/qihoo/appstore/updatelib/AppInfo;JJ)V

    .line 311
    :cond_0
    return-void
.end method

.method public onDownloadStart(Lcom/qihoo/appstore/updatelib/AppInfo;)V
    .locals 1
    .param p1, "updateInfo"    # Lcom/qihoo/appstore/updatelib/AppInfo;

    .prologue
    .line 301
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;

    if-eqz v0, :cond_0

    .line 302
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;

    invoke-interface {v0, p1}, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;->onDownloadStart(Lcom/qihoo/appstore/updatelib/AppInfo;)V

    .line 304
    :cond_0
    return-void
.end method

.method protected onReceiveResult(ILandroid/os/Bundle;)V
    .locals 9
    .param p1, "resultCode"    # I
    .param p2, "resultData"    # Landroid/os/Bundle;

    .prologue
    .line 322
    const-string v0, "UpdateInfo"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/qihoo/appstore/updatelib/AppInfo;

    .line 324
    .local v1, "updateInfo":Lcom/qihoo/appstore/updatelib/AppInfo;
    const-string v0, "progress"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 325
    .local v2, "progress":J
    const-string v0, "max"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 327
    .local v4, "max":J
    const/16 v0, 0x11

    if-ne p1, v0, :cond_1

    .line 328
    invoke-virtual {p0, v1}, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;->onDownloadStart(Lcom/qihoo/appstore/updatelib/AppInfo;)V

    .line 339
    :cond_0
    :goto_0
    return-void

    .line 329
    :cond_1
    const/16 v0, 0x12

    if-ne p1, v0, :cond_2

    move-object v0, p0

    .line 330
    invoke-virtual/range {v0 .. v5}, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;->onDownloadProgress(Lcom/qihoo/appstore/updatelib/AppInfo;JJ)V

    goto :goto_0

    .line 331
    :cond_2
    const/16 v0, 0x13

    if-ne p1, v0, :cond_4

    .line 332
    const-string v0, "error_code"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 333
    .local v6, "errorCode":I
    const/4 v0, -0x1

    if-ne v6, v0, :cond_3

    const/4 v0, 0x1

    :goto_1
    invoke-virtual {p0, v1, v0, p2}, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;->onDownloadCompleted(Lcom/qihoo/appstore/updatelib/AppInfo;ZLandroid/os/Bundle;)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    .line 335
    .end local v6    # "errorCode":I
    :cond_4
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 336
    const-string v0, "UpdateManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unkown request code:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

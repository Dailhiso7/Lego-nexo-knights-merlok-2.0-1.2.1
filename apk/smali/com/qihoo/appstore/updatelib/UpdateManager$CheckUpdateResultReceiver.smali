.class Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;
.super Landroid/os/ResultReceiver;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qihoo/appstore/updatelib/UpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CheckUpdateResultReceiver"
.end annotation


# instance fields
.field private mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;


# direct methods
.method public constructor <init>(Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;

    .prologue
    .line 194
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    .line 195
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;

    .line 196
    return-void
.end method


# virtual methods
.method protected onReceiveResult(ILandroid/os/Bundle;)V
    .locals 6
    .param p1, "resultCode"    # I
    .param p2, "resultData"    # Landroid/os/Bundle;

    .prologue
    const/4 v4, 0x0

    .line 200
    invoke-super {p0, p1, p2}, Landroid/os/ResultReceiver;->onReceiveResult(ILandroid/os/Bundle;)V

    .line 202
    :try_start_0
    iget-object v3, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;

    if-eqz v3, :cond_1

    .line 203
    if-nez p2, :cond_0

    .line 204
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    .end local p2    # "resultData":Landroid/os/Bundle;
    .local v2, "resultData":Landroid/os/Bundle;
    :try_start_1
    const-string v3, "error_code"

    const/4 v5, 0x2

    invoke-virtual {v2, v3, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object p2, v2

    .line 207
    .end local v2    # "resultData":Landroid/os/Bundle;
    .restart local p2    # "resultData":Landroid/os/Bundle;
    :cond_0
    :try_start_2
    const-string v3, "error_code"

    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 208
    .local v1, "error":I
    iget-object v5, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;

    const/4 v3, -0x1

    if-ne v1, v3, :cond_2

    const/4 v3, 0x1

    :goto_0
    invoke-interface {v5, v3, p2}, Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;->onResult(ZLandroid/os/Bundle;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 216
    .end local v1    # "error":I
    :cond_1
    :goto_1
    return-void

    .restart local v1    # "error":I
    :cond_2
    move v3, v4

    .line 208
    goto :goto_0

    .line 210
    .end local v1    # "error":I
    :catch_0
    move-exception v0

    .line 211
    .local v0, "e":Ljava/lang/Exception;
    :goto_2
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 212
    const-string v3, "UpdateManager"

    const-string v5, "onReceiveResult"

    invoke-static {v3, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 214
    :cond_3
    iget-object v3, p0, Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;->mListener:Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    invoke-interface {v3, v4, v5}, Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;->onResult(ZLandroid/os/Bundle;)V

    goto :goto_1

    .line 210
    .end local v0    # "e":Ljava/lang/Exception;
    .end local p2    # "resultData":Landroid/os/Bundle;
    .restart local v2    # "resultData":Landroid/os/Bundle;
    :catch_1
    move-exception v0

    move-object p2, v2

    .end local v2    # "resultData":Landroid/os/Bundle;
    .restart local p2    # "resultData":Landroid/os/Bundle;
    goto :goto_2
.end method

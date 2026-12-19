.class public interface abstract Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qihoo/appstore/updatelib/UpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DownloadListener"
.end annotation


# virtual methods
.method public abstract onDownloadCompleted(Lcom/qihoo/appstore/updatelib/AppInfo;ZLandroid/os/Bundle;)V
.end method

.method public abstract onDownloadProgress(Lcom/qihoo/appstore/updatelib/AppInfo;JJ)V
.end method

.method public abstract onDownloadStart(Lcom/qihoo/appstore/updatelib/AppInfo;)V
.end method

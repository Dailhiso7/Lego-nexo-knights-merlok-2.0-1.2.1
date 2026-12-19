.class public Lcom/qihoo/appstore/updatelib/UpdateManager;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;,
        Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;,
        Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;,
        Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;
    }
.end annotation


# static fields
.field static final ERROR_FAIL:I = 0x2

.field static final ERROR_OK:I = -0x1

.field public static final KEY_DOWNLOAD_FILE_PATH:Ljava/lang/String; = "download_file_path"

.field static final KEY_DOWNLOAD_INFO:Ljava/lang/String; = "DownloadInfo"

.field public static final KEY_ERROR_CODE:Ljava/lang/String; = "error_code"

.field public static final KEY_ERROR_MSG:Ljava/lang/String; = "error_msg"

.field public static final KEY_EXCEPTION_CLASS_NAME:Ljava/lang/String; = "ExceptionClassName"

.field public static final KEY_EXCEPTION_STACK_TRACE:Ljava/lang/String; = "ExceptionStackTrace"

.field static final KEY_MAX:Ljava/lang/String; = "max"

.field static final KEY_PROGRESS:Ljava/lang/String; = "progress"

.field public static final KEY_UPDATE_INFO:Ljava/lang/String; = "UpdateInfo"

.field static final RESULT_COMPLETE:I = 0x13

.field static final RESULT_PROGRESSING:I = 0x12

.field static final RESULT_START:I = 0x11

.field static final SDK_VERSION:Ljava/lang/String; = "2.0.9"

.field private static final TAG:Ljava/lang/String; = "UpdateManager"

.field private static sDebug:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static sTestMode:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 47
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/qihoo/appstore/updatelib/UpdateManager;->sDebug:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 49
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/qihoo/appstore/updatelib/UpdateManager;->sTestMode:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 291
    return-void
.end method

.method public static checkUpdate(Landroid/content/Context;)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 113
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/qihoo/appstore/updatelib/UpdateManager;->checkUpdate(Landroid/content/Context;ZLcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;)V

    .line 114
    return-void
.end method

.method public static checkUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "listener"    # Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;

    .prologue
    .line 124
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/qihoo/appstore/updatelib/UpdateManager;->checkUpdate(Landroid/content/Context;ZLcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;)V

    .line 125
    return-void
.end method

.method public static checkUpdate(Landroid/content/Context;Z)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "notification"    # Z

    .prologue
    .line 136
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/qihoo/appstore/updatelib/UpdateManager;->checkUpdate(Landroid/content/Context;ZLcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;)V

    .line 137
    return-void
.end method

.method static checkUpdate(Landroid/content/Context;ZLcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "notification"    # Z
    .param p2, "listener"    # Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;

    .prologue
    .line 150
    if-eqz p2, :cond_1

    .line 151
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;

    invoke-direct {v2, p2}, Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;-><init>(Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;)V

    const/4 v3, 0x0

    invoke-static {p0, v1, p1, v2, v3}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->checkUpdate(Landroid/content/Context;Ljava/lang/String;ZLandroid/os/ResultReceiver;Z)V

    .line 163
    :cond_0
    :goto_0
    return-void

    .line 155
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {p0, v1, p1, v2, v3}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->checkUpdate(Landroid/content/Context;Ljava/lang/String;ZLandroid/os/ResultReceiver;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 158
    :catch_0
    move-exception v0

    .line 159
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 160
    const-string v1, "UpdateManager"

    const-string v2, "checkUpdate"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public static checkUpdate(Landroid/content/Context;ZZLjava/lang/String;Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;)V
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "notification"    # Z
    .param p2, "autoShowDialogOrNotification"    # Z
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "listener"    # Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;

    .prologue
    .line 177
    const/4 v1, 0x0

    .line 178
    .local v1, "resultReceiver":Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;
    if-eqz p4, :cond_0

    .line 179
    :try_start_0
    new-instance v2, Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;

    invoke-direct {v2, p4}, Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;-><init>(Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateListener;)V

    .end local v1    # "resultReceiver":Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;
    .local v2, "resultReceiver":Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;
    move-object v1, v2

    .line 181
    .end local v2    # "resultReceiver":Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;
    .restart local v1    # "resultReceiver":Lcom/qihoo/appstore/updatelib/UpdateManager$CheckUpdateResultReceiver;
    :cond_0
    invoke-static {p0, p3, p1, v1, p2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->checkUpdate(Landroid/content/Context;Ljava/lang/String;ZLandroid/os/ResultReceiver;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 188
    :cond_1
    :goto_0
    return-void

    .line 183
    :catch_0
    move-exception v0

    .line 184
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 185
    const-string v3, "UpdateManager"

    const-string v4, "checkUpdate"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public static doPatchUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "updateInfo"    # Lcom/qihoo/appstore/updatelib/AppInfo;

    .prologue
    const/4 v1, 0x1

    .line 384
    const/4 v0, 0x0

    invoke-static {p0, p1, v1, v1, v0}, Lcom/qihoo/appstore/updatelib/UpdateManager;->doPatchUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;ZZLcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;)Z

    move-result v0

    return v0
.end method

.method public static doPatchUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;ZZLcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;)Z
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "updateInfo"    # Lcom/qihoo/appstore/updatelib/AppInfo;
    .param p2, "auotoInsall"    # Z
    .param p3, "showNotification"    # Z
    .param p4, "listener"    # Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 400
    :try_start_0
    iget-boolean v6, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    if-eqz v6, :cond_0

    .line 401
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 402
    .local v0, "context2":Landroid/content/Context;
    const-string v6, "com.qihoo.appstore"

    invoke-static {v0, v6}, Lcom/qihoo/appstore/updatelib/Utils;->isPackageInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 403
    iget-object v6, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    const/4 v7, 0x1

    invoke-static {v0, p1, v6, v7}, Lcom/qihoo/appstore/updatelib/Utils;->startAppStoreToUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Ljava/lang/String;Z)I

    :goto_0
    move v4, v5

    .line 429
    .end local v0    # "context2":Landroid/content/Context;
    :cond_0
    :goto_1
    return v4

    .line 405
    .restart local v0    # "context2":Landroid/content/Context;
    :cond_1
    iget-object v6, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->appStoreDownloadUrl:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 406
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 407
    const-string v5, "UpdateManager"

    const-string v6, "\u670d\u52a1\u5668\u6ca1\u6709\u8fd4\u56de\u52a9\u624b\u4e0b\u8f7d\u5730\u5740\uff0c\u9700\u8981\u540e\u53f0\u914d\u7f6e"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 425
    .end local v0    # "context2":Landroid/content/Context;
    :catch_0
    move-exception v1

    .line 426
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 427
    const-string v5, "UpdateManager"

    const-string v6, "doPatchDownload fail "

    invoke-static {v5, v6, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 411
    .end local v1    # "e":Ljava/lang/Exception;
    .restart local v0    # "context2":Landroid/content/Context;
    :cond_2
    if-eqz p4, :cond_3

    :try_start_1
    new-instance v3, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;

    invoke-direct {v3, p4}, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;-><init>(Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;)V

    .line 414
    .local v3, "resultReceiver":Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;
    :goto_2
    invoke-static {v0, p1}, Lcom/qihoo/appstore/updatelib/DownloadInfo;->createAppStoreDownloadInfo(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)Lcom/qihoo/appstore/updatelib/DownloadInfo;

    move-result-object v2

    .line 416
    .local v2, "info":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    const/4 v6, 0x0

    iput-boolean v6, v2, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstall:Z

    .line 417
    iput-boolean p2, v2, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    .line 418
    iput-boolean p3, v2, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    .line 419
    invoke-static {p0, v2, v3}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->startDownload(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/DownloadInfo;Landroid/os/ResultReceiver;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 411
    .end local v2    # "info":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    .end local v3    # "resultReceiver":Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;
    :cond_3
    const/4 v3, 0x0

    goto :goto_2
.end method

.method public static doUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)Z
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "updateInfo"    # Lcom/qihoo/appstore/updatelib/AppInfo;

    .prologue
    const/4 v1, 0x1

    .line 261
    const/4 v0, 0x0

    invoke-static {p0, p1, v1, v1, v0}, Lcom/qihoo/appstore/updatelib/UpdateManager;->doUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;ZZLcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;)Z

    move-result v0

    return v0
.end method

.method public static doUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;ZZLcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;)Z
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "updateInfo"    # Lcom/qihoo/appstore/updatelib/AppInfo;
    .param p2, "auotoInsall"    # Z
    .param p3, "showNotification"    # Z
    .param p4, "listener"    # Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;

    .prologue
    const/4 v3, 0x0

    .line 356
    :try_start_0
    iget-boolean v4, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    if-eqz v4, :cond_0

    .line 357
    if-eqz p4, :cond_1

    new-instance v2, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;

    invoke-direct {v2, p4}, Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;-><init>(Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadListener;)V

    .line 360
    .local v2, "resultReceiver":Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;
    :goto_0
    new-instance v1, Lcom/qihoo/appstore/updatelib/DownloadInfo;

    invoke-direct {v1, p0, p1}, Lcom/qihoo/appstore/updatelib/DownloadInfo;-><init>(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)V

    .line 361
    .local v1, "info":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    iput-boolean p2, v1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstall:Z

    .line 362
    iput-boolean p3, v1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    .line 363
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v1, v2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->startDownload(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/DownloadInfo;Landroid/os/ResultReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 365
    const/4 v3, 0x1

    .line 373
    .end local v1    # "info":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    .end local v2    # "resultReceiver":Lcom/qihoo/appstore/updatelib/UpdateManager$DownloadResultReceiver;
    :cond_0
    :goto_1
    return v3

    .line 357
    :cond_1
    const/4 v2, 0x0

    goto :goto_0

    .line 369
    :catch_0
    move-exception v0

    .line 370
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 371
    const-string v4, "UpdateManager"

    const-string v5, "doDirectDownload fail "

    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1
.end method

.method static getTestMode()I
    .locals 1

    .prologue
    .line 103
    sget-object v0, Lcom/qihoo/appstore/updatelib/UpdateManager;->sTestMode:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public static isAppStoreInstalled(Landroid/content/Context;)Z
    .locals 5
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    const/4 v2, 0x0

    .line 224
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 225
    .local v1, "pm":Landroid/content/pm/PackageManager;
    const-string v3, "com.qihoo.appstore"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    if-eqz v3, :cond_0

    const/4 v2, 0x1

    .line 227
    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    :cond_0
    :goto_0
    return v2

    .line 226
    :catch_0
    move-exception v0

    .line 227
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    goto :goto_0
.end method

.method public static isDebug()Z
    .locals 1

    .prologue
    .line 84
    sget-object v0, Lcom/qihoo/appstore/updatelib/UpdateManager;->sDebug:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public static isTestMode()Z
    .locals 1

    .prologue
    .line 99
    sget-object v0, Lcom/qihoo/appstore/updatelib/UpdateManager;->sTestMode:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static setDebug(Z)V
    .locals 1
    .param p0, "debug"    # Z

    .prologue
    .line 89
    sget-object v0, Lcom/qihoo/appstore/updatelib/UpdateManager;->sDebug:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 90
    return-void
.end method

.method public static setTestMode(I)V
    .locals 1
    .param p0, "testMode"    # I

    .prologue
    .line 94
    sget-object v0, Lcom/qihoo/appstore/updatelib/UpdateManager;->sTestMode:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 95
    return-void
.end method

.method public static startAppStoreToUpdate(Landroid/content/Context;Ljava/lang/String;Z)I
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "autoDownload"    # Z

    .prologue
    const/4 v0, -0x1

    .line 244
    if-nez p0, :cond_1

    .line 251
    :cond_0
    :goto_0
    return v0

    .line 248
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 251
    const/4 v0, 0x0

    invoke-static {p0, v0, p1, p2}, Lcom/qihoo/appstore/updatelib/Utils;->startAppStoreToUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Ljava/lang/String;Z)I

    move-result v0

    goto :goto_0
.end method

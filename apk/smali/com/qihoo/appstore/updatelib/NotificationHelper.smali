.class Lcom/qihoo/appstore/updatelib/NotificationHelper;
.super Ljava/lang/Object;
.source "NotificationHelper.java"


# static fields
.field private static final ACTION_NULL:Ljava/lang/String; = "com.qihoo.update.action_NULL"

.field private static final NOTIFY_ID:I = 0x19880515

.field private static final TAG:Ljava/lang/String; = "NotificationHelper"


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getNotification(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)Landroid/app/Notification;
    .locals 1
    .param p0, "builder"    # Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .prologue
    .line 97
    if-nez p0, :cond_0

    .line 98
    const/4 v0, 0x0

    .line 115
    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    goto :goto_0
.end method

.method static notifyDownloadComplete(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/DownloadInfo;Ljava/io/File;)V
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "downloadInfo"    # Lcom/qihoo/appstore/updatelib/DownloadInfo;
    .param p2, "file"    # Ljava/io/File;

    .prologue
    .line 151
    :try_start_0
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 152
    new-instance v2, Landroid/content/Intent;

    const-class v6, Lcom/qihoo/appstore/updatelib/CheckUpdateService;

    invoke-direct {v2, p0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 153
    .local v2, "intent":Landroid/content/Intent;
    const-string v6, "com.qihoo.checkupdate.sdk.ACTION_INSTALL_OR_OPEN_APPSTORE"

    invoke-virtual {v2, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 154
    new-instance v6, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 155
    .local v0, "apkUri":Landroid/net/Uri;
    const-string v6, "application/vnd.android.package-archive"

    invoke-virtual {v2, v0, v6}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 156
    if-eqz p1, :cond_0

    .line 157
    const-string v6, "DownloadInfo"

    invoke-virtual {v2, v6, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 158
    const-string v6, "download_file_path"

    iget-object v7, p1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    invoke-virtual {v2, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 160
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    long-to-int v6, v6

    const/high16 v7, 0x8000000

    invoke-static {p0, v6, v2, v7}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 164
    .local v4, "pendingIntent":Landroid/app/PendingIntent;
    const-string v6, "appstore_notification_title_apk_download_ok"

    invoke-static {p0, v6}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 167
    .local v5, "title":Ljava/lang/String;
    const-string v7, "appstore_notification_message_apk_download_ok"

    const/4 v6, 0x1

    new-array v8, v6, [Ljava/lang/Object;

    const/4 v9, 0x0

    iget-object v6, p1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->title:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, ""

    :goto_0
    aput-object v6, v8, v9

    invoke-static {p0, v7, v8}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 170
    .local v3, "message":Ljava/lang/String;
    invoke-static {p0, v5, v3, v4}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)V

    .line 198
    .end local v0    # "apkUri":Landroid/net/Uri;
    .end local v2    # "intent":Landroid/content/Intent;
    .end local v3    # "message":Ljava/lang/String;
    .end local v4    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v5    # "title":Ljava/lang/String;
    :cond_1
    :goto_1
    return-void

    .line 167
    .restart local v0    # "apkUri":Landroid/net/Uri;
    .restart local v2    # "intent":Landroid/content/Intent;
    .restart local v4    # "pendingIntent":Landroid/app/PendingIntent;
    .restart local v5    # "title":Ljava/lang/String;
    :cond_2
    iget-object v6, p1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->title:Ljava/lang/String;

    goto :goto_0

    .line 173
    .end local v0    # "apkUri":Landroid/net/Uri;
    .end local v2    # "intent":Landroid/content/Intent;
    .end local v4    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v5    # "title":Ljava/lang/String;
    :cond_3
    new-instance v2, Landroid/content/Intent;

    const-class v6, Lcom/qihoo/appstore/updatelib/CheckUpdateService;

    invoke-direct {v2, p0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 174
    .restart local v2    # "intent":Landroid/content/Intent;
    const-string v6, "com.qihoo.checkupdate.sdk.ACTION_INSTALL_OR_OPEN_APPSTORE"

    invoke-virtual {v2, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 175
    new-instance v6, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 176
    .restart local v0    # "apkUri":Landroid/net/Uri;
    const-string v6, "application/vnd.android.package-archive"

    invoke-virtual {v2, v0, v6}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 177
    if-eqz p1, :cond_4

    .line 178
    const-string v6, "DownloadInfo"

    invoke-virtual {v2, v6, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 179
    const-string v6, "download_file_path"

    iget-object v7, p1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    invoke-virtual {v2, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 181
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    long-to-int v6, v6

    new-instance v7, Landroid/content/Intent;

    const-string v8, "ACION_NULL"

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v8, 0x8000000

    invoke-static {p0, v6, v7, v8}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 185
    .restart local v4    # "pendingIntent":Landroid/app/PendingIntent;
    const-string v6, "appstore_notification_title_apk_download_fail"

    invoke-static {p0, v6}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 187
    .restart local v5    # "title":Ljava/lang/String;
    const-string v7, "appstore_notification_message_apk_download_fail"

    const/4 v6, 0x1

    new-array v8, v6, [Ljava/lang/Object;

    const/4 v9, 0x0

    iget-object v6, p1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->title:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v6, ""

    :goto_2
    aput-object v6, v8, v9

    invoke-static {p0, v7, v8}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 190
    .restart local v3    # "message":Ljava/lang/String;
    invoke-static {p0, v5, v3, v4}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 193
    .end local v0    # "apkUri":Landroid/net/Uri;
    .end local v2    # "intent":Landroid/content/Intent;
    .end local v3    # "message":Ljava/lang/String;
    .end local v4    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v5    # "title":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 194
    .local v1, "e":Ljava/lang/Throwable;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 195
    const-string v6, "NotificationHelper"

    const-string v7, "notifyDownloadProgress"

    invoke-static {v6, v7, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 187
    .end local v1    # "e":Ljava/lang/Throwable;
    .restart local v0    # "apkUri":Landroid/net/Uri;
    .restart local v2    # "intent":Landroid/content/Intent;
    .restart local v4    # "pendingIntent":Landroid/app/PendingIntent;
    .restart local v5    # "title":Ljava/lang/String;
    :cond_5
    :try_start_1
    iget-object v6, p1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->title:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2
.end method

.method static notifyDownloadProgress(Landroid/content/Context;Ljava/lang/String;JJ)V
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "apkTitle"    # Ljava/lang/String;
    .param p2, "progress"    # J
    .param p4, "max"    # J

    .prologue
    const-wide/16 v8, 0x0

    .line 203
    :try_start_0
    const-string v0, "appstore_notification_title_apk_downloading"

    invoke-static {p0, v0}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 205
    .local v1, "title":Ljava/lang/String;
    const-string v0, "appstore_notification_message_apk_downloading"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    const-string p1, ""

    .end local p1    # "apkTitle":Ljava/lang/String;
    :cond_0
    aput-object p1, v4, v5

    invoke-static {p0, v0, v4}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 208
    .local v2, "message":Ljava/lang/String;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    long-to-int v0, v4

    new-instance v4, Landroid/content/Intent;

    const-string v5, "com.qihoo.update.action_NULL"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v5, 0x8000000

    invoke-static {p0, v0, v4, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 213
    .local v3, "pendingIntent":Landroid/app/PendingIntent;
    cmp-long v0, p4, v8

    if-lez v0, :cond_1

    cmp-long v0, p2, v8

    if-gtz v0, :cond_3

    .line 214
    :cond_1
    const/4 v4, 0x0

    const/16 v5, 0x64

    const/4 v6, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyProgressMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;IIZ)V

    .line 229
    .end local v1    # "title":Ljava/lang/String;
    .end local v2    # "message":Ljava/lang/String;
    .end local v3    # "pendingIntent":Landroid/app/PendingIntent;
    :cond_2
    :goto_0
    return-void

    .line 219
    .restart local v1    # "title":Ljava/lang/String;
    .restart local v2    # "message":Ljava/lang/String;
    .restart local v3    # "pendingIntent":Landroid/app/PendingIntent;
    :cond_3
    const/high16 v0, 0x42c80000    # 100.0f

    long-to-float v4, p2

    mul-float/2addr v0, v4

    long-to-float v4, p4

    div-float/2addr v0, v4

    float-to-int v4, v0

    const/16 v5, 0x64

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyProgressMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;IIZ)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 224
    .end local v1    # "title":Ljava/lang/String;
    .end local v2    # "message":Ljava/lang/String;
    .end local v3    # "pendingIntent":Landroid/app/PendingIntent;
    :catch_0
    move-exception v7

    .line 225
    .local v7, "e":Ljava/lang/Throwable;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 226
    const-string v0, "NotificationHelper"

    const-string v4, "notifyDownloadProgress"

    invoke-static {v0, v4, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method static notifyMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)V
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "intent"    # Landroid/app/PendingIntent;

    .prologue
    const v6, 0x19880515

    .line 33
    const-string v3, "notification"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 36
    .local v1, "nm":Landroid/app/NotificationManager;
    new-instance v0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    invoke-direct {v0, p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    .line 37
    .local v0, "builder":Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setWhen(J)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setAutoCancel(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v3, v4}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setSmallIcon(I)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 40
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 41
    invoke-virtual {v0, p1}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 44
    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 45
    invoke-virtual {v0, p2}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 47
    :cond_1
    invoke-virtual {v0, p3}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 48
    invoke-virtual {v1, v6}, Landroid/app/NotificationManager;->cancel(I)V

    .line 49
    invoke-static {v0}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->getNotification(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)Landroid/app/Notification;

    move-result-object v2

    .line 50
    .local v2, "notification":Landroid/app/Notification;
    if-eqz v2, :cond_3

    .line 51
    invoke-virtual {v1, v6, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 57
    :cond_2
    :goto_0
    return-void

    .line 53
    :cond_3
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 54
    const-string v3, "NotificationHelper"

    const-string v4, "Can not get Notification"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static notifyNewUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)V
    .locals 14
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "info"    # Lcom/qihoo/appstore/updatelib/AppInfo;

    .prologue
    .line 232
    iget-boolean v7, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    if-nez v7, :cond_1

    .line 269
    :cond_0
    :goto_0
    return-void

    .line 237
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 238
    .local v5, "pm":Landroid/content/pm/PackageManager;
    iget-object v7, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    const/4 v8, 0x0

    invoke-virtual {v5, v7, v8}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v2

    .line 239
    .local v2, "label":Ljava/lang/CharSequence;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v2, ""

    .line 240
    :cond_2
    const-string v7, "appstore_notification_title_found_new_version"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v2, v8, v9

    invoke-static {p0, v7, v8}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 243
    .local v6, "title":Ljava/lang/String;
    iget-boolean v7, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->isPatchUpdate:Z

    if-eqz v7, :cond_3

    .line 244
    const-string v7, "appstore_notification_message_found_new_version_patch"

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    iget-object v10, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->versioName:Ljava/lang/String;

    aput-object v10, v8, v9

    const/4 v9, 0x1

    iget-wide v10, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->size:J

    iget-wide v12, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->patchUpdateSize:J

    sub-long/2addr v10, v12

    invoke-static {p0, v10, v11}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {p0, v7, v8}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 254
    .local v3, "message":Ljava/lang/String;
    :goto_1
    new-instance v0, Landroid/content/Intent;

    const-class v7, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;

    invoke-direct {v0, p0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 256
    .local v0, "checkUpdateAcitivtyIntent":Landroid/content/Intent;
    const/high16 v7, 0x10000000

    invoke-virtual {v0, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 257
    const-string v7, "UpdateInfo"

    invoke-virtual {v0, v7, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 259
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    long-to-int v7, v8

    const/high16 v8, 0x8000000

    invoke-static {p0, v7, v0, v8}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 262
    .local v4, "pendingIntent":Landroid/app/PendingIntent;
    invoke-static {p0, v6, v3, v4}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 264
    .end local v0    # "checkUpdateAcitivtyIntent":Landroid/content/Intent;
    .end local v2    # "label":Ljava/lang/CharSequence;
    .end local v3    # "message":Ljava/lang/String;
    .end local v4    # "pendingIntent":Landroid/app/PendingIntent;
    .end local v5    # "pm":Landroid/content/pm/PackageManager;
    .end local v6    # "title":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 265
    .local v1, "e":Ljava/lang/Throwable;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 266
    const-string v7, "NotificationHelper"

    const-string v8, "notifyDownloadProgress"

    invoke-static {v7, v8, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    .line 249
    .end local v1    # "e":Ljava/lang/Throwable;
    .restart local v2    # "label":Ljava/lang/CharSequence;
    .restart local v5    # "pm":Landroid/content/pm/PackageManager;
    .restart local v6    # "title":Ljava/lang/String;
    :cond_3
    :try_start_1
    const-string v7, "appstore_notification_message_found_new_version_speed"

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    iget-object v10, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->versioName:Ljava/lang/String;

    aput-object v10, v8, v9

    const/4 v9, 0x1

    iget-wide v10, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->size:J

    invoke-static {p0, v10, v11}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {p0, v7, v8}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v3

    .restart local v3    # "message":Ljava/lang/String;
    goto :goto_1
.end method

.method static notifyProgressMessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;IIZ)V
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "intent"    # Landroid/app/PendingIntent;
    .param p4, "progress"    # I
    .param p5, "max"    # I
    .param p6, "indeterminate"    # Z

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 61
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x10

    if-ge v3, v4, :cond_1

    .line 62
    invoke-static/range {p0 .. p6}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyProgressMessageApi16(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;IIZ)V

    .line 94
    :cond_0
    :goto_0
    return-void

    .line 65
    :cond_1
    const-string v3, "notification"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 67
    .local v1, "nm":Landroid/app/NotificationManager;
    new-instance v0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    invoke-direct {v0, p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    .line 68
    .local v0, "builder":Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setWhen(J)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    move-result-object v3

    invoke-virtual {v3, v7}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setAutoCancel(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v3, v4}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setSmallIcon(I)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    move-result-object v3

    invoke-virtual {v3, v6}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setOngoing(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    move-result-object v3

    invoke-virtual {v3, v6}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 72
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 73
    invoke-virtual {v0, p1}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 76
    :cond_2
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 77
    invoke-virtual {v0, p2}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 79
    :cond_3
    if-nez p6, :cond_4

    if-lez p5, :cond_4

    .line 80
    const-string v3, "%.0f%%"

    new-array v4, v6, [Ljava/lang/Object;

    int-to-float v5, p4

    int-to-float v6, p5

    div-float/2addr v5, v6

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v4, v7

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setContentInfo(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 83
    :cond_4
    invoke-virtual {v0, p5, p4, p6}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setProgress(IIZ)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 84
    invoke-virtual {v0, p3}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 85
    invoke-static {v0}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->getNotification(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)Landroid/app/Notification;

    move-result-object v2

    .line 86
    .local v2, "notification":Landroid/app/Notification;
    if-eqz v2, :cond_5

    .line 87
    const v3, 0x19880515

    invoke-virtual {v1, v3, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0

    .line 89
    :cond_5
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 90
    const-string v3, "NotificationHelper"

    const-string v4, "Can not get Notification"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method static notifyProgressMessageApi16(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;IIZ)V
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "intent"    # Landroid/app/PendingIntent;
    .param p4, "progress"    # I
    .param p5, "max"    # I
    .param p6, "indeterminate"    # Z

    .prologue
    const/4 v8, 0x0

    const/4 v5, 0x1

    .line 120
    const-string v3, "notification"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 122
    .local v1, "nm":Landroid/app/NotificationManager;
    new-instance v0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    invoke-direct {v0, p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    .line 123
    .local v0, "builder":Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    invoke-virtual {v0, v8}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setAutoCancel(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v3, v4}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setSmallIcon(I)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    move-result-object v3

    invoke-virtual {v3, v5}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setOngoing(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    move-result-object v3

    invoke-virtual {v3, v5}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 127
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 128
    invoke-virtual {v0, p1}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 131
    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 132
    if-nez p6, :cond_1

    if-lez p5, :cond_1

    .line 133
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "%.0f%%"

    new-array v5, v5, [Ljava/lang/Object;

    int-to-float v6, p4

    int-to-float v7, p5

    div-float/2addr v6, v7

    const/high16 v7, 0x42c80000    # 100.0f

    mul-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v5, v8

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 136
    :cond_1
    invoke-virtual {v0, p2}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 138
    :cond_2
    invoke-virtual {v0, p3}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 139
    invoke-static {v0}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->getNotification(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)Landroid/app/Notification;

    move-result-object v2

    .line 140
    .local v2, "notification":Landroid/app/Notification;
    if-eqz v2, :cond_4

    .line 141
    const v3, 0x19880515

    invoke-virtual {v1, v3, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 147
    :cond_3
    :goto_0
    return-void

    .line 143
    :cond_4
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 144
    const-string v3, "NotificationHelper"

    const-string v4, "Can not get Notification"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

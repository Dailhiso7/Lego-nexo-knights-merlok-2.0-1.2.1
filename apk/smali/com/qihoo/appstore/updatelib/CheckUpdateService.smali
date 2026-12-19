.class public Lcom/qihoo/appstore/updatelib/CheckUpdateService;
.super Lcom/qihoo/appstore/updatelib/MultiIntentService;
.source "CheckUpdateService.java"


# static fields
.field private static final ACTION_CHECKUPDATE:Ljava/lang/String; = "com.qihoo.checkupdate.sdk.ACTION_CHECKUPDATE"

.field private static final ACTION_DOWNLOAD:Ljava/lang/String; = "com.qihoo.checkupdate.sdk.ACTION_DOWNLOAD"

.field static final ACTION_INSTALL_OR_OPEN_APPSTORE:Ljava/lang/String; = "com.qihoo.checkupdate.sdk.ACTION_INSTALL_OR_OPEN_APPSTORE"

.field private static final ACTION_START_APPSTORE:Ljava/lang/String; = "com.qihoo.checkupdate.sdk.ACTION_START_APPSTORE"

.field private static final EXTRA_AUTO_DOWNLOAD:Ljava/lang/String; = "AutoDownload"

.field private static final EXTRA_AUTO_SHOW_DIALOG_OR_NOTIFICATION:Ljava/lang/String; = "autoShowDialogOrNotification"

.field private static final EXTRA_NOTIFICATION:Ljava/lang/String; = "notification"

.field private static final EXTRA_RESULT_RECEIVER:Ljava/lang/String; = "ResultReceiver"

.field private static final TAG:Ljava/lang/String; = "CheckUpdateService"

.field private static sIsDownloading:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field private mCrashReportManager:Lcom/qihoo/appstore/crash/CrashReportManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 46
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sIsDownloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 51
    const-string v0, "CheckUpdateService"

    invoke-direct {p0, v0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;-><init>(Ljava/lang/String;)V

    .line 52
    return-void
.end method

.method static synthetic access$000(Lcom/qihoo/appstore/updatelib/CheckUpdateService;Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/qihoo/appstore/updatelib/CheckUpdateService;
    .param p1, "x1"    # Landroid/os/ResultReceiver;
    .param p2, "x2"    # I
    .param p3, "x3"    # Landroid/os/Bundle;

    .prologue
    .line 32
    invoke-direct {p0, p1, p2, p3}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V

    return-void
.end method

.method static checkUpdate(Landroid/content/Context;Ljava/lang/String;ZLandroid/os/ResultReceiver;Z)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "notification"    # Z
    .param p3, "resultReceiver"    # Landroid/os/ResultReceiver;
    .param p4, "autoShowDialogOrNotification"    # Z

    .prologue
    .line 176
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/qihoo/appstore/updatelib/CheckUpdateService;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 177
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "com.qihoo.checkupdate.sdk.ACTION_CHECKUPDATE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 178
    const-string v2, "notification"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 179
    const-string v2, "autoShowDialogOrNotification"

    invoke-virtual {v1, v2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 180
    if-eqz p3, :cond_0

    .line 181
    const-string v2, "ResultReceiver"

    invoke-virtual {v1, v2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 183
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 184
    invoke-virtual {p0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 188
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 189
    .local v0, "daemonIntent":Landroid/content/Intent;
    const-string v2, "com.qihoo.appstore"

    const-string v3, "com.qihoo.express.mini.service.DaemonCoreService"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 190
    const-string v2, "startType"

    const/16 v3, 0x7d1

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 191
    const-string v2, "start_type_app_package_name"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 192
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 195
    .end local v0    # "daemonIntent":Landroid/content/Intent;
    :goto_0
    return-void

    .line 193
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method private declared-synchronized doCheckupdate(Landroid/content/Intent;)V
    .locals 19
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 228
    monitor-enter p0

    const/4 v13, 0x0

    .line 229
    .local v13, "resultReceiver":Landroid/os/ResultReceiver;
    if-eqz p1, :cond_0

    .line 230
    :try_start_0
    const-string v17, "ResultReceiver"

    move-object/from16 v0, p1

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v17

    move-object/from16 v0, v17

    check-cast v0, Landroid/os/ResultReceiver;

    move-object v13, v0

    .line 232
    :cond_0
    const/4 v11, 0x2

    .line 233
    .local v11, "resultCode":I
    new-instance v12, Landroid/os/Bundle;

    invoke-direct {v12}, Landroid/os/Bundle;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    .local v12, "resultData":Landroid/os/Bundle;
    :try_start_1
    sget-object v17, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sIsDownloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual/range {v17 .. v17}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v17

    if-eqz v17, :cond_3

    .line 236
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v17

    if-eqz v17, :cond_1

    .line 237
    const-string v17, "CheckUpdateService"

    const-string v18, "onStart doCheckupdate downloading. skip"

    invoke-static/range {v17 .. v18}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 299
    :cond_1
    if-eqz v13, :cond_2

    .line 301
    :try_start_2
    const-string v17, "error_code"

    move-object/from16 v0, v17

    invoke-virtual {v12, v0, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 304
    :goto_0
    const/16 v17, 0x13

    :try_start_3
    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-direct {v0, v13, v1, v12}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 307
    :cond_2
    :goto_1
    monitor-exit p0

    return-void

    .line 242
    :cond_3
    :try_start_4
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v5

    .line 243
    .local v5, "data":Landroid/net/Uri;
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object v9

    .line 244
    .local v9, "packageName":Ljava/lang/String;
    :goto_2
    const-string v17, "notification"

    const/16 v18, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v8

    .line 245
    .local v8, "notification":Z
    const-string v17, "autoShowDialogOrNotification"

    const/16 v18, 0x1

    move-object/from16 v0, p1

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    .line 247
    .local v3, "autoShowDialogOrNotification":Z
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v17

    if-eqz v17, :cond_6

    .line 248
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v17

    if-eqz v17, :cond_4

    .line 249
    const-string v17, "CheckUpdateService"

    const-string v18, "doCheckupdate packageName is null,return"

    invoke-static/range {v17 .. v18}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :cond_4
    const-string v17, "error_msg"

    const-string v18, "doCheckupdate packageName is null,return"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v12, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 299
    if-eqz v13, :cond_2

    .line 301
    :try_start_5
    const-string v17, "error_code"

    move-object/from16 v0, v17

    invoke-virtual {v12, v0, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 304
    :goto_3
    const/16 v17, 0x13

    :try_start_6
    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-direct {v0, v13, v1, v12}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_1

    .line 228
    .end local v3    # "autoShowDialogOrNotification":Z
    .end local v5    # "data":Landroid/net/Uri;
    .end local v8    # "notification":Z
    .end local v9    # "packageName":Ljava/lang/String;
    .end local v11    # "resultCode":I
    .end local v12    # "resultData":Landroid/os/Bundle;
    :catchall_0
    move-exception v17

    monitor-exit p0

    throw v17

    .line 243
    .restart local v5    # "data":Landroid/net/Uri;
    .restart local v11    # "resultCode":I
    .restart local v12    # "resultData":Landroid/os/Bundle;
    :cond_5
    const/4 v9, 0x0

    goto :goto_2

    .line 256
    .restart local v3    # "autoShowDialogOrNotification":Z
    .restart local v8    # "notification":Z
    .restart local v9    # "packageName":Ljava/lang/String;
    :cond_6
    :try_start_7
    move-object/from16 v0, p0

    invoke-static {v0, v9}, Lcom/qihoo/appstore/updatelib/Utils;->getCheckUpdateUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 257
    .local v16, "url":Ljava/lang/String;
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-static {v0, v1}, Lcom/qihoo/appstore/updatelib/HttpHelper;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 258
    .local v14, "strJson":Ljava/lang/String;
    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v17

    if-nez v17, :cond_a

    .line 259
    new-instance v7, Lcom/qihoo/appstore/updatelib/AppInfo;

    new-instance v17, Lorg/json/JSONObject;

    move-object/from16 v0, v17

    invoke-direct {v0, v14}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-direct {v7, v0}, Lcom/qihoo/appstore/updatelib/AppInfo;-><init>(Lorg/json/JSONObject;)V

    .line 260
    .local v7, "info":Lcom/qihoo/appstore/updatelib/AppInfo;
    iput-object v9, v7, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    .line 261
    const-string v17, "UpdateInfo"

    move-object/from16 v0, v17

    invoke-virtual {v12, v0, v7}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 263
    iget-boolean v0, v7, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    move/from16 v17, v0

    if-eqz v17, :cond_7

    .line 264
    if-eqz v3, :cond_7

    .line 265
    if-nez v8, :cond_8

    .line 267
    new-instance v4, Landroid/content/Intent;

    const-class v17, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-direct {v4, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 269
    .local v4, "checkUpdateAcitivtyIntent":Landroid/content/Intent;
    const/high16 v17, 0x10000000

    move/from16 v0, v17

    invoke-virtual {v4, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 270
    const-string v17, "UpdateInfo"

    move-object/from16 v0, v17

    invoke-virtual {v4, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 272
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->startActivity(Landroid/content/Intent;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 279
    .end local v4    # "checkUpdateAcitivtyIntent":Landroid/content/Intent;
    :cond_7
    :goto_4
    const/4 v11, -0x1

    .line 299
    .end local v7    # "info":Lcom/qihoo/appstore/updatelib/AppInfo;
    :goto_5
    if-eqz v13, :cond_2

    .line 301
    :try_start_8
    const-string v17, "error_code"

    move-object/from16 v0, v17

    invoke-virtual {v12, v0, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 304
    :goto_6
    const/16 v17, 0x13

    :try_start_9
    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-direct {v0, v13, v1, v12}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto/16 :goto_1

    .line 275
    .restart local v7    # "info":Lcom/qihoo/appstore/updatelib/AppInfo;
    :cond_8
    :try_start_a
    move-object/from16 v0, p0

    invoke-static {v0, v7}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyNewUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_4

    .line 286
    .end local v3    # "autoShowDialogOrNotification":Z
    .end local v5    # "data":Landroid/net/Uri;
    .end local v7    # "info":Lcom/qihoo/appstore/updatelib/AppInfo;
    .end local v8    # "notification":Z
    .end local v9    # "packageName":Ljava/lang/String;
    .end local v14    # "strJson":Ljava/lang/String;
    .end local v16    # "url":Ljava/lang/String;
    :catch_0
    move-exception v6

    .line 287
    .local v6, "e":Ljava/lang/Throwable;
    :try_start_b
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v17

    if-eqz v17, :cond_9

    .line 288
    const-string v17, "CheckUpdateService"

    const-string v18, "doCheckupdate"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-static {v0, v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 290
    :cond_9
    const/4 v11, 0x2

    .line 292
    new-instance v15, Ljava/io/StringWriter;

    invoke-direct {v15}, Ljava/io/StringWriter;-><init>()V

    .line 293
    .local v15, "sw":Ljava/io/StringWriter;
    new-instance v10, Ljava/io/PrintWriter;

    invoke-direct {v10, v15}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 294
    .local v10, "pw":Ljava/io/PrintWriter;
    invoke-virtual {v6, v10}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 295
    const-string v17, "error_msg"

    invoke-virtual {v15}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v12, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    const-string v17, "Exception"

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v12, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    const-string v17, "ExceptionStackTrace"

    invoke-virtual {v15}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v12, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 299
    if-eqz v13, :cond_2

    .line 301
    :try_start_c
    const-string v17, "error_code"

    move-object/from16 v0, v17

    invoke-virtual {v12, v0, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 304
    :goto_7
    const/16 v17, 0x13

    :try_start_d
    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-direct {v0, v13, v1, v12}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    goto/16 :goto_1

    .line 281
    .end local v6    # "e":Ljava/lang/Throwable;
    .end local v10    # "pw":Ljava/io/PrintWriter;
    .end local v15    # "sw":Ljava/io/StringWriter;
    .restart local v3    # "autoShowDialogOrNotification":Z
    .restart local v5    # "data":Landroid/net/Uri;
    .restart local v8    # "notification":Z
    .restart local v9    # "packageName":Ljava/lang/String;
    .restart local v14    # "strJson":Ljava/lang/String;
    .restart local v16    # "url":Ljava/lang/String;
    :cond_a
    :try_start_e
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v17

    if-eqz v17, :cond_b

    .line 282
    const-string v17, "CheckUpdateService"

    const-string v18, "doCheckupdate HTTP response is null"

    invoke-static/range {v17 .. v18}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    :cond_b
    const-string v17, "error_msg"

    const-string v18, "HTTP response is null"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v12, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_0
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    goto/16 :goto_5

    .line 299
    .end local v3    # "autoShowDialogOrNotification":Z
    .end local v5    # "data":Landroid/net/Uri;
    .end local v8    # "notification":Z
    .end local v9    # "packageName":Ljava/lang/String;
    .end local v14    # "strJson":Ljava/lang/String;
    .end local v16    # "url":Ljava/lang/String;
    :catchall_1
    move-exception v17

    if-eqz v13, :cond_c

    .line 301
    :try_start_f
    const-string v18, "error_code"

    move-object/from16 v0, v18

    invoke-virtual {v12, v0, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_1
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    .line 304
    :goto_8
    const/16 v18, 0x13

    :try_start_10
    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-direct {v0, v13, v1, v12}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V

    :cond_c
    throw v17
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    .line 302
    :catch_1
    move-exception v18

    goto :goto_8

    .restart local v6    # "e":Ljava/lang/Throwable;
    .restart local v10    # "pw":Ljava/io/PrintWriter;
    .restart local v15    # "sw":Ljava/io/StringWriter;
    :catch_2
    move-exception v17

    goto :goto_7

    .end local v6    # "e":Ljava/lang/Throwable;
    .end local v10    # "pw":Ljava/io/PrintWriter;
    .end local v15    # "sw":Ljava/io/StringWriter;
    .restart local v3    # "autoShowDialogOrNotification":Z
    .restart local v5    # "data":Landroid/net/Uri;
    .restart local v8    # "notification":Z
    .restart local v9    # "packageName":Ljava/lang/String;
    .restart local v14    # "strJson":Ljava/lang/String;
    .restart local v16    # "url":Ljava/lang/String;
    :catch_3
    move-exception v17

    goto/16 :goto_6

    .end local v14    # "strJson":Ljava/lang/String;
    .end local v16    # "url":Ljava/lang/String;
    :catch_4
    move-exception v17

    goto/16 :goto_3

    .end local v3    # "autoShowDialogOrNotification":Z
    .end local v5    # "data":Landroid/net/Uri;
    .end local v8    # "notification":Z
    .end local v9    # "packageName":Ljava/lang/String;
    :catch_5
    move-exception v17

    goto/16 :goto_0
.end method

.method private doDownload(Landroid/content/Intent;)V
    .locals 26
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 316
    sget-object v4, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sIsDownloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 317
    new-instance v21, Landroid/os/Bundle;

    invoke-direct/range {v21 .. v21}, Landroid/os/Bundle;-><init>()V

    .line 319
    .local v21, "resultData":Landroid/os/Bundle;
    const-string v4, "ResultReceiver"

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v22

    check-cast v22, Landroid/os/ResultReceiver;

    .line 321
    .local v22, "resultReceiver":Landroid/os/ResultReceiver;
    const-string v4, "DownloadInfo"

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v18

    check-cast v18, Lcom/qihoo/appstore/updatelib/DownloadInfo;

    .line 322
    .local v18, "info":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    if-eqz v18, :cond_0

    .line 323
    const-string v4, "UpdateInfo"

    move-object/from16 v0, v18

    iget-object v5, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->updateInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 325
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    move-object/from16 v0, v21

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 327
    if-eqz v18, :cond_2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    move-object/from16 v17, v0

    .line 328
    .local v17, "filepath":Ljava/lang/String;
    :goto_0
    if-eqz v18, :cond_1

    invoke-static/range {v17 .. v17}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 329
    :cond_1
    const-string v4, "error_msg"

    const-string v5, "DownloadInfo or file path is null"

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    :goto_1
    return-void

    .line 327
    .end local v17    # "filepath":Ljava/lang/String;
    :cond_2
    const/16 v17, 0x0

    goto :goto_0

    .line 333
    .restart local v17    # "filepath":Ljava/lang/String;
    :cond_3
    new-instance v16, Ljava/io/File;

    invoke-direct/range {v16 .. v17}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 334
    .local v16, "file":Ljava/io/File;
    const/4 v15, 0x2

    .line 336
    .local v15, "errorCode":I
    :try_start_0
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->downloadUrl:Ljava/lang/String;

    move-object/from16 v25, v0

    .line 338
    .local v25, "url":Ljava/lang/String;
    invoke-static/range {v25 .. v25}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 339
    const-string v4, "error_msg"

    const-string v5, "\u670d\u52a1\u5668\u6ca1\u6709\u8fd4\u56de\u4e0b\u8f7d\u5730\u5740"

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 468
    if-eqz v18, :cond_4

    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    if-eqz v4, :cond_4

    .line 482
    :goto_2
    sget-object v4, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sIsDownloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_1

    .line 472
    :cond_4
    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    if-eqz v4, :cond_5

    .line 473
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v16

    invoke-static {v0, v1, v2}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyDownloadComplete(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/DownloadInfo;Ljava/io/File;)V

    .line 476
    :cond_5
    :try_start_1
    const-string v4, "error_code"

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v15}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_8

    .line 479
    :goto_3
    const-string v4, "download_file_path"

    move-object/from16 v0, v18

    iget-object v5, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 480
    const/16 v4, 0x13

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object/from16 v2, v21

    invoke-direct {v0, v1, v4, v2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V

    goto :goto_2

    .line 344
    :cond_6
    :try_start_2
    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    if-eqz v4, :cond_7

    .line 345
    move-object/from16 v0, v18

    iget-object v5, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->title:Ljava/lang/String;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    move-object/from16 v4, p0

    invoke-static/range {v4 .. v9}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyDownloadProgress(Landroid/content/Context;Ljava/lang/String;JJ)V

    .line 348
    :cond_7
    const-string v4, "progress"

    const-wide/16 v6, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 349
    const-string v4, "max"

    const-wide/16 v6, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 350
    const/16 v4, 0x11

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object/from16 v2, v21

    invoke-direct {v0, v1, v4, v2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V

    .line 352
    const/16 v24, 0x0

    .line 353
    .local v24, "temp":Ljava/io/File;
    invoke-static/range {v25 .. v25}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_b

    move-object/from16 v0, v18

    iget-object v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->updateInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    iget-object v4, v4, Lcom/qihoo/appstore/updatelib/AppInfo;->appStoreDownloadUrl:Ljava/lang/String;

    move-object/from16 v0, v25

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 354
    new-instance v24, Ljava/io/File;

    .end local v24    # "temp":Ljava/io/File;
    move-object/from16 v0, p0

    move-object/from16 v1, v25

    invoke-static {v0, v1}, Lcom/qihoo/appstore/updatelib/HttpHelper;->getReslUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lcom/qihoo/appstore/updatelib/Utils;->getUpdateTempFile(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, v24

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 359
    .restart local v24    # "temp":Ljava/io/File;
    :goto_4
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v11

    .line 360
    .local v11, "dir":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_8

    .line 361
    invoke-virtual {v11}, Ljava/io/File;->mkdirs()Z

    .line 363
    :cond_8
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_9

    .line 364
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->delete()Z

    .line 367
    :cond_9
    new-instance v4, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v21

    move-object/from16 v3, v22

    invoke-direct {v4, v0, v1, v2, v3}, Lcom/qihoo/appstore/updatelib/CheckUpdateService$1;-><init>(Lcom/qihoo/appstore/updatelib/CheckUpdateService;Lcom/qihoo/appstore/updatelib/DownloadInfo;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V

    move-object/from16 v0, p0

    move-object/from16 v1, v25

    move-object/from16 v2, v24

    invoke-static {v0, v1, v2, v4}, Lcom/qihoo/appstore/updatelib/HttpHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;Lcom/qihoo/appstore/updatelib/ProgressListener;)Ljava/lang/String;

    move-result-object v13

    .line 390
    .local v13, "downloadedPath":Ljava/lang/String;
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 391
    .local v12, "downloadedFile":Ljava/io/File;
    move-object/from16 v0, v16

    invoke-virtual {v12, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 392
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_f

    .line 393
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "chmod 755 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result-object v19

    .line 395
    .local v19, "process":Ljava/lang/Process;
    :try_start_3
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Process;->waitFor()I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 398
    :goto_5
    :try_start_4
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "chmod 755 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-result-object v19

    .line 400
    :try_start_5
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Process;->waitFor()I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 404
    :goto_6
    if-eqz v18, :cond_c

    :try_start_6
    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstall:Z

    if-eqz v4, :cond_c

    .line 405
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Lcom/qihoo/appstore/updatelib/Utils;->installApk(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 430
    :cond_a
    :goto_7
    const/4 v15, -0x1

    .line 468
    .end local v19    # "process":Ljava/lang/Process;
    :goto_8
    if-eqz v18, :cond_14

    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    if-eqz v4, :cond_14

    .line 482
    :goto_9
    sget-object v4, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sIsDownloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto/16 :goto_1

    .line 356
    .end local v11    # "dir":Ljava/io/File;
    .end local v12    # "downloadedFile":Ljava/io/File;
    .end local v13    # "downloadedPath":Ljava/lang/String;
    :cond_b
    :try_start_7
    new-instance v24, Ljava/io/File;

    .end local v24    # "temp":Ljava/io/File;
    move-object/from16 v0, p0

    move-object/from16 v1, v25

    invoke-static {v0, v1}, Lcom/qihoo/appstore/updatelib/Utils;->getUpdateTempFile(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, v24

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .restart local v24    # "temp":Ljava/io/File;
    goto/16 :goto_4

    .line 406
    .restart local v11    # "dir":Ljava/io/File;
    .restart local v12    # "downloadedFile":Ljava/io/File;
    .restart local v13    # "downloadedPath":Ljava/lang/String;
    .restart local v19    # "process":Ljava/lang/Process;
    :cond_c
    if-eqz v18, :cond_a

    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    if-eqz v4, :cond_a

    .line 408
    sget-object v4, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sIsDownloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 409
    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    if-eqz v4, :cond_d

    .line 410
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v16

    invoke-static {v0, v1, v2}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyDownloadComplete(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/DownloadInfo;Ljava/io/File;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 412
    :cond_d
    const/4 v15, -0x1

    .line 414
    :try_start_8
    const-string v4, "error_code"

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v15}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_7
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 417
    :goto_a
    :try_start_9
    const-string v4, "download_file_path"

    move-object/from16 v0, v18

    iget-object v5, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    const/16 v4, 0x13

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object/from16 v2, v21

    invoke-direct {v0, v1, v4, v2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V

    .line 420
    move-object/from16 v0, v18

    iget-object v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->updateInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    if-eqz v4, :cond_e

    move-object/from16 v0, v18

    iget-object v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->updateInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    iget-object v10, v4, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    .line 422
    .local v10, "detailPackageName":Ljava/lang/String;
    :goto_b
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    const-wide/32 v6, 0x3a980

    move-object/from16 v0, p0

    invoke-static {v0, v4, v6, v7}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->installAndWaitComplete(Landroid/content/Context;Ljava/lang/String;J)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 424
    move-object/from16 v0, v18

    iget-object v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->updateInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    const/4 v5, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v4, v10, v5}, Lcom/qihoo/appstore/updatelib/Utils;->startAppStoreToUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Ljava/lang/String;Z)I

    .line 427
    const/4 v15, -0x1

    goto/16 :goto_7

    .line 420
    .end local v10    # "detailPackageName":Ljava/lang/String;
    :cond_e
    const/4 v10, 0x0

    goto :goto_b

    .line 432
    .end local v19    # "process":Ljava/lang/Process;
    :cond_f
    const/4 v15, 0x2

    .line 433
    const-string v4, "error_msg"

    const-string v5, "Dest file not exists"

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto/16 :goto_8

    .line 435
    .end local v11    # "dir":Ljava/io/File;
    .end local v12    # "downloadedFile":Ljava/io/File;
    .end local v13    # "downloadedPath":Ljava/lang/String;
    .end local v24    # "temp":Ljava/io/File;
    .end local v25    # "url":Ljava/lang/String;
    :catch_0
    move-exception v14

    .line 436
    .local v14, "e":Ljava/lang/Throwable;
    if-eqz v16, :cond_10

    .line 437
    :try_start_a
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->delete()Z

    .line 440
    :cond_10
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_11

    .line 441
    const-string v4, "CheckUpdateService"

    const-string v5, "doDownload"

    invoke-static {v4, v5, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 444
    :cond_11
    if-eqz v18, :cond_13

    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    if-eqz v4, :cond_13

    .line 446
    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    if-eqz v4, :cond_12

    .line 447
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v16

    invoke-static {v0, v1, v2}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyDownloadComplete(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/DownloadInfo;Ljava/io/File;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 450
    :cond_12
    :try_start_b
    const-string v4, "error_code"

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v15}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_5
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 453
    :goto_c
    const/16 v4, 0x13

    :try_start_c
    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object/from16 v2, v21

    invoke-direct {v0, v1, v4, v2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V

    .line 458
    :cond_13
    const/4 v15, 0x2

    .line 460
    new-instance v23, Ljava/io/StringWriter;

    invoke-direct/range {v23 .. v23}, Ljava/io/StringWriter;-><init>()V

    .line 461
    .local v23, "sw":Ljava/io/StringWriter;
    new-instance v20, Ljava/io/PrintWriter;

    move-object/from16 v0, v20

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 462
    .local v20, "pw":Ljava/io/PrintWriter;
    move-object/from16 v0, v20

    invoke-virtual {v14, v0}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 463
    const-string v4, "error_msg"

    invoke-virtual/range {v23 .. v23}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 464
    const-string v4, "ExceptionClassName"

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 466
    const-string v4, "ExceptionStackTrace"

    invoke-virtual/range {v23 .. v23}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 468
    if-eqz v18, :cond_16

    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    if-eqz v4, :cond_16

    .line 482
    :goto_d
    sget-object v4, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sIsDownloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto/16 :goto_1

    .line 472
    .end local v14    # "e":Ljava/lang/Throwable;
    .end local v20    # "pw":Ljava/io/PrintWriter;
    .end local v23    # "sw":Ljava/io/StringWriter;
    .restart local v11    # "dir":Ljava/io/File;
    .restart local v12    # "downloadedFile":Ljava/io/File;
    .restart local v13    # "downloadedPath":Ljava/lang/String;
    .restart local v24    # "temp":Ljava/io/File;
    .restart local v25    # "url":Ljava/lang/String;
    :cond_14
    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    if-eqz v4, :cond_15

    .line 473
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v16

    invoke-static {v0, v1, v2}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyDownloadComplete(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/DownloadInfo;Ljava/io/File;)V

    .line 476
    :cond_15
    :try_start_d
    const-string v4, "error_code"

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v15}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_6

    .line 479
    :goto_e
    const-string v4, "download_file_path"

    move-object/from16 v0, v18

    iget-object v5, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 480
    const/16 v4, 0x13

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object/from16 v2, v21

    invoke-direct {v0, v1, v4, v2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V

    goto/16 :goto_9

    .line 472
    .end local v11    # "dir":Ljava/io/File;
    .end local v12    # "downloadedFile":Ljava/io/File;
    .end local v13    # "downloadedPath":Ljava/lang/String;
    .end local v24    # "temp":Ljava/io/File;
    .end local v25    # "url":Ljava/lang/String;
    .restart local v14    # "e":Ljava/lang/Throwable;
    .restart local v20    # "pw":Ljava/io/PrintWriter;
    .restart local v23    # "sw":Ljava/io/StringWriter;
    :cond_16
    move-object/from16 v0, v18

    iget-boolean v4, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    if-eqz v4, :cond_17

    .line 473
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v16

    invoke-static {v0, v1, v2}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyDownloadComplete(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/DownloadInfo;Ljava/io/File;)V

    .line 476
    :cond_17
    :try_start_e
    const-string v4, "error_code"

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v15}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_4

    .line 479
    :goto_f
    const-string v4, "download_file_path"

    move-object/from16 v0, v18

    iget-object v5, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 480
    const/16 v4, 0x13

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object/from16 v2, v21

    invoke-direct {v0, v1, v4, v2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V

    goto :goto_d

    .line 468
    .end local v14    # "e":Ljava/lang/Throwable;
    .end local v20    # "pw":Ljava/io/PrintWriter;
    .end local v23    # "sw":Ljava/io/StringWriter;
    :catchall_0
    move-exception v4

    if-eqz v18, :cond_18

    move-object/from16 v0, v18

    iget-boolean v5, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    if-eqz v5, :cond_18

    .line 482
    :goto_10
    sget-object v5, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sIsDownloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v4

    .line 472
    :cond_18
    move-object/from16 v0, v18

    iget-boolean v5, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    if-eqz v5, :cond_19

    .line 473
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v16

    invoke-static {v0, v1, v2}, Lcom/qihoo/appstore/updatelib/NotificationHelper;->notifyDownloadComplete(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/DownloadInfo;Ljava/io/File;)V

    .line 476
    :cond_19
    :try_start_f
    const-string v5, "error_code"

    move-object/from16 v0, v21

    invoke-virtual {v0, v5, v15}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_3

    .line 479
    :goto_11
    const-string v5, "download_file_path"

    move-object/from16 v0, v18

    iget-object v6, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    move-object/from16 v0, v21

    invoke-virtual {v0, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 480
    const/16 v5, 0x13

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object/from16 v2, v21

    invoke-direct {v0, v1, v5, v2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V

    goto :goto_10

    .line 396
    .restart local v11    # "dir":Ljava/io/File;
    .restart local v12    # "downloadedFile":Ljava/io/File;
    .restart local v13    # "downloadedPath":Ljava/lang/String;
    .restart local v19    # "process":Ljava/lang/Process;
    .restart local v24    # "temp":Ljava/io/File;
    .restart local v25    # "url":Ljava/lang/String;
    :catch_1
    move-exception v4

    goto/16 :goto_5

    .line 401
    :catch_2
    move-exception v4

    goto/16 :goto_6

    .line 477
    .end local v11    # "dir":Ljava/io/File;
    .end local v12    # "downloadedFile":Ljava/io/File;
    .end local v13    # "downloadedPath":Ljava/lang/String;
    .end local v19    # "process":Ljava/lang/Process;
    .end local v24    # "temp":Ljava/io/File;
    .end local v25    # "url":Ljava/lang/String;
    :catch_3
    move-exception v5

    goto :goto_11

    .restart local v14    # "e":Ljava/lang/Throwable;
    .restart local v20    # "pw":Ljava/io/PrintWriter;
    .restart local v23    # "sw":Ljava/io/StringWriter;
    :catch_4
    move-exception v4

    goto :goto_f

    .line 451
    .end local v20    # "pw":Ljava/io/PrintWriter;
    .end local v23    # "sw":Ljava/io/StringWriter;
    :catch_5
    move-exception v4

    goto/16 :goto_c

    .line 477
    .end local v14    # "e":Ljava/lang/Throwable;
    .restart local v11    # "dir":Ljava/io/File;
    .restart local v12    # "downloadedFile":Ljava/io/File;
    .restart local v13    # "downloadedPath":Ljava/lang/String;
    .restart local v24    # "temp":Ljava/io/File;
    .restart local v25    # "url":Ljava/lang/String;
    :catch_6
    move-exception v4

    goto/16 :goto_e

    .line 415
    .restart local v19    # "process":Ljava/lang/Process;
    :catch_7
    move-exception v4

    goto/16 :goto_a

    .line 477
    .end local v11    # "dir":Ljava/io/File;
    .end local v12    # "downloadedFile":Ljava/io/File;
    .end local v13    # "downloadedPath":Ljava/lang/String;
    .end local v19    # "process":Ljava/lang/Process;
    .end local v24    # "temp":Ljava/io/File;
    :catch_8
    move-exception v4

    goto/16 :goto_3
.end method

.method private doStartAppStore(Landroid/content/Intent;)V
    .locals 6
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 209
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 210
    .local v0, "data":Landroid/net/Uri;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object v3

    .line 211
    .local v3, "packageName":Ljava/lang/String;
    :goto_0
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 212
    const-string v4, "UpdateInfo"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/qihoo/appstore/updatelib/AppInfo;

    .line 213
    .local v2, "info":Lcom/qihoo/appstore/updatelib/AppInfo;
    const-string v4, "AutoDownload"

    const/4 v5, 0x1

    invoke-virtual {p1, v4, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    invoke-static {p0, v2, v3, v4}, Lcom/qihoo/appstore/updatelib/Utils;->startAppStoreToUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Ljava/lang/String;Z)I

    .line 225
    .end local v0    # "data":Landroid/net/Uri;
    .end local v2    # "info":Lcom/qihoo/appstore/updatelib/AppInfo;
    .end local v3    # "packageName":Ljava/lang/String;
    :cond_0
    :goto_1
    return-void

    .line 210
    .restart local v0    # "data":Landroid/net/Uri;
    :cond_1
    const/4 v3, 0x0

    goto :goto_0

    .line 216
    .restart local v3    # "packageName":Ljava/lang/String;
    :cond_2
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 217
    const-string v4, "CheckUpdateService"

    const-string v5, "doStartAppStore packagename is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 220
    .end local v0    # "data":Landroid/net/Uri;
    .end local v3    # "packageName":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 221
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 222
    const-string v4, "CheckUpdateService"

    const-string v5, "doStartAppStore"

    invoke-static {v4, v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1
.end method

.method private static installAndWaitComplete(Landroid/content/Context;Ljava/lang/String;J)Z
    .locals 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "file"    # Ljava/lang/String;
    .param p2, "timeout"    # J

    .prologue
    .line 487
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, p1, v6}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 488
    .local v1, "packageArchiveInfo":Landroid/content/pm/PackageInfo;
    if-nez v1, :cond_0

    .line 489
    new-instance v5, Landroid/util/AndroidRuntimeException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Can not parse the file "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " as apk"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 491
    :cond_0
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 493
    .local v2, "packageName":Ljava/lang/String;
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 494
    .local v4, "sLock":Ljava/lang/Object;
    new-instance v3, Lcom/qihoo/appstore/updatelib/CheckUpdateService$2;

    invoke-direct {v3, v4, v2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService$2;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    .line 508
    .local v3, "receiver":Landroid/content/BroadcastReceiver;
    new-instance v0, Landroid/content/IntentFilter;

    const-string v5, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {v0, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 509
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v5, "package"

    invoke-virtual {v0, v5}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 510
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 511
    invoke-static {p0, p1}, Lcom/qihoo/appstore/updatelib/Utils;->installApk(Landroid/content/Context;Ljava/lang/String;)V

    .line 512
    monitor-enter v4

    .line 514
    :try_start_0
    invoke-virtual {v4, p2, p3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 517
    :goto_0
    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 519
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 522
    :goto_1
    invoke-static {p0, v2}, Lcom/qihoo/appstore/updatelib/Utils;->isPackageInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    return v5

    .line 517
    :catchall_0
    move-exception v5

    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v5

    .line 515
    :catch_0
    move-exception v5

    goto :goto_0

    .line 520
    :catch_1
    move-exception v5

    goto :goto_1
.end method

.method private sendResult(Landroid/os/ResultReceiver;ILandroid/os/Bundle;)V
    .locals 0
    .param p1, "receiver"    # Landroid/os/ResultReceiver;
    .param p2, "resultCode"    # I
    .param p3, "resultData"    # Landroid/os/Bundle;

    .prologue
    .line 310
    if-eqz p1, :cond_0

    .line 311
    invoke-virtual {p1, p2, p3}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 313
    :cond_0
    return-void
.end method

.method static startAppStoreToUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Z)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "info"    # Lcom/qihoo/appstore/updatelib/AppInfo;
    .param p2, "autoDownload"    # Z

    .prologue
    .line 199
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/qihoo/appstore/updatelib/CheckUpdateService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 200
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.qihoo.checkupdate.sdk.ACTION_START_APPSTORE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 201
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 202
    const-string v1, "AutoDownload"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 203
    const-string v1, "UpdateInfo"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 204
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 205
    return-void
.end method

.method static startDownload(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/DownloadInfo;Landroid/os/ResultReceiver;)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "info"    # Lcom/qihoo/appstore/updatelib/DownloadInfo;
    .param p2, "resultReceiver"    # Landroid/os/ResultReceiver;

    .prologue
    .line 166
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/qihoo/appstore/updatelib/CheckUpdateService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 167
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.qihoo.checkupdate.sdk.ACTION_DOWNLOAD"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 168
    const-string v1, "DownloadInfo"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 169
    const-string v1, "ResultReceiver"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 170
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 171
    return-void
.end method


# virtual methods
.method protected doNotifyDownloadComplete(Landroid/content/Intent;)V
    .locals 11
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v4, 0x0

    .line 103
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 104
    .local v0, "data":Landroid/net/Uri;
    :goto_0
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 105
    .local v3, "filepath":Ljava/lang/String;
    :goto_1
    if-eqz v3, :cond_0

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    invoke-virtual {v9, v3, v8}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 109
    .local v4, "info":Landroid/content/pm/PackageInfo;
    :cond_0
    if-eqz v4, :cond_7

    const-string v9, "com.qihoo.appstore"

    iget-object v10, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 110
    const-string v9, "DownloadInfo"

    invoke-virtual {p1, v9}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/qihoo/appstore/updatelib/DownloadInfo;

    .line 112
    .local v1, "downloadInfo":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    iget-object v6, v1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->updateInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    .line 113
    .local v6, "updateInfo":Lcom/qihoo/appstore/updatelib/AppInfo;
    invoke-static {p0}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isAppStoreInstalled(Landroid/content/Context;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 114
    if-eqz v1, :cond_1

    if-eqz v6, :cond_1

    .line 115
    iget-object v9, v6, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    invoke-static {p0, v6}, Lcom/qihoo/appstore/updatelib/Utils;->isMyNewVersion(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)Z

    move-result v10

    if-nez v10, :cond_4

    :goto_2
    invoke-static {p0, v6, v9, v7}, Lcom/qihoo/appstore/updatelib/Utils;->startAppStoreToUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Ljava/lang/String;Z)I

    .line 163
    .end local v6    # "updateInfo":Lcom/qihoo/appstore/updatelib/AppInfo;
    :cond_1
    :goto_3
    return-void

    .end local v0    # "data":Landroid/net/Uri;
    .end local v1    # "downloadInfo":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    .end local v3    # "filepath":Ljava/lang/String;
    .end local v4    # "info":Landroid/content/pm/PackageInfo;
    :cond_2
    move-object v0, v4

    .line 103
    goto :goto_0

    .restart local v0    # "data":Landroid/net/Uri;
    :cond_3
    move-object v3, v4

    .line 104
    goto :goto_1

    .restart local v1    # "downloadInfo":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    .restart local v3    # "filepath":Ljava/lang/String;
    .restart local v4    # "info":Landroid/content/pm/PackageInfo;
    .restart local v6    # "updateInfo":Lcom/qihoo/appstore/updatelib/AppInfo;
    :cond_4
    move v7, v8

    .line 115
    goto :goto_2

    .line 119
    :cond_5
    if-eqz v3, :cond_1

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 120
    if-eqz v6, :cond_6

    const-string v8, "com.qihoo.appstore"

    iget-object v9, v1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    if-eqz v1, :cond_6

    iget-boolean v8, v1, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    if-eqz v8, :cond_6

    .line 123
    const-wide/32 v8, 0x3a980

    invoke-static {p0, v3, v8, v9}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->installAndWaitComplete(Landroid/content/Context;Ljava/lang/String;J)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 125
    iget-object v8, v6, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    invoke-static {p0, v6, v8, v7}, Lcom/qihoo/appstore/updatelib/Utils;->startAppStoreToUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Ljava/lang/String;Z)I

    goto :goto_3

    .line 132
    :cond_6
    :try_start_0
    new-instance v5, Landroid/content/Intent;

    const-string v7, "android.intent.action.VIEW"

    invoke-direct {v5, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 133
    .local v5, "intent2":Landroid/content/Intent;
    const/high16 v7, 0x10000000

    invoke-virtual {v5, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 134
    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v0, v7}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 135
    invoke-virtual {p0, v5}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 136
    .end local v5    # "intent2":Landroid/content/Intent;
    :catch_0
    move-exception v2

    .line 137
    .local v2, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 138
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_3

    .line 144
    .end local v1    # "downloadInfo":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v6    # "updateInfo":Lcom/qihoo/appstore/updatelib/AppInfo;
    :cond_7
    const-string v7, "DownloadInfo"

    invoke-virtual {p1, v7}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/qihoo/appstore/updatelib/DownloadInfo;

    .line 146
    .restart local v1    # "downloadInfo":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    if-eqz v3, :cond_1

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_1

    if-eqz v1, :cond_1

    if-eqz v4, :cond_1

    iget-object v7, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iget v8, v4, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {p0, v7, v8}, Lcom/qihoo/appstore/updatelib/Utils;->isMyNewPackage(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 151
    :try_start_1
    new-instance v5, Landroid/content/Intent;

    const-string v7, "android.intent.action.VIEW"

    invoke-direct {v5, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 152
    .restart local v5    # "intent2":Landroid/content/Intent;
    const/high16 v7, 0x10000000

    invoke-virtual {v5, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 154
    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v0, v7}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 155
    invoke-virtual {p0, v5}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_3

    .line 156
    .end local v5    # "intent2":Landroid/content/Intent;
    :catch_1
    move-exception v2

    .line 157
    .restart local v2    # "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 158
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_3
.end method

.method public bridge synthetic getActiveCount()I
    .locals 1

    .prologue
    .line 32
    invoke-super {p0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->getActiveCount()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getCompletedTaskCount()J
    .locals 2

    .prologue
    .line 32
    invoke-super {p0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->getCompletedTaskCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getTaskCount()J
    .locals 2

    .prologue
    .line 32
    invoke-super {p0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->getTaskCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getTaskQueue()Ljava/util/concurrent/BlockingQueue;
    .locals 1

    .prologue
    .line 32
    invoke-super {p0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->getTaskQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "x0"    # Landroid/content/Intent;

    .prologue
    .line 32
    invoke-super {p0, p1}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public onCreate()V
    .locals 2

    .prologue
    .line 56
    invoke-super {p0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->onCreate()V

    .line 57
    invoke-static {}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getInstance()Lcom/qihoo/appstore/crash/MyCrashHandler;

    move-result-object v0

    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/qihoo/appstore/crash/MyCrashHandler;->register(Landroid/content/Context;)V

    .line 58
    new-instance v0, Lcom/qihoo/appstore/crash/CrashReportManager;

    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/qihoo/appstore/crash/CrashReportManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->mCrashReportManager:Lcom/qihoo/appstore/crash/CrashReportManager;

    .line 59
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->mCrashReportManager:Lcom/qihoo/appstore/crash/CrashReportManager;

    invoke-virtual {v0}, Lcom/qihoo/appstore/crash/CrashReportManager;->postCrashFile()V

    .line 60
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .prologue
    .line 64
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->mCrashReportManager:Lcom/qihoo/appstore/crash/CrashReportManager;

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->mCrashReportManager:Lcom/qihoo/appstore/crash/CrashReportManager;

    invoke-virtual {v0}, Lcom/qihoo/appstore/crash/CrashReportManager;->cancel()V

    .line 67
    :cond_0
    invoke-super {p0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->onDestroy()V

    .line 68
    return-void
.end method

.method protected onHandleIntent(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 72
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 73
    .local v0, "action":Ljava/lang/String;
    const-string v2, "com.qihoo.checkupdate.sdk.ACTION_START_APPSTORE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 74
    invoke-direct {p0, p1}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->doStartAppStore(Landroid/content/Intent;)V

    .line 97
    :cond_0
    :goto_0
    return-void

    .line 75
    :cond_1
    const-string v2, "com.qihoo.checkupdate.sdk.ACTION_DOWNLOAD"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 76
    sget-object v2, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->sIsDownloading:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 77
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 78
    const-string v2, "CheckUpdateService"

    const-string v3, "onStart doDownload(intent); downloading. skip"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 82
    :cond_2
    invoke-direct {p0, p1}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->doDownload(Landroid/content/Intent;)V

    goto :goto_0

    .line 84
    :cond_3
    const-string v2, "com.qihoo.checkupdate.sdk.ACTION_CHECKUPDATE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 85
    invoke-direct {p0, p1}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->doCheckupdate(Landroid/content/Intent;)V

    goto :goto_0

    .line 86
    :cond_4
    const-string v2, "com.qihoo.checkupdate.sdk.ACTION_INSTALL_OR_OPEN_APPSTORE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 88
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->doNotifyDownloadComplete(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 89
    :catch_0
    move-exception v1

    .line 90
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 93
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_5
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 94
    const-string v2, "CheckUpdateService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onStart intent="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",fail,no action..."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public bridge synthetic onStart(Landroid/content/Intent;I)V
    .locals 0
    .param p1, "x0"    # Landroid/content/Intent;
    .param p2, "x1"    # I

    .prologue
    .line 32
    invoke-super {p0, p1, p2}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->onStart(Landroid/content/Intent;I)V

    return-void
.end method

.method public bridge synthetic onStartCommand(Landroid/content/Intent;II)I
    .locals 1
    .param p1, "x0"    # Landroid/content/Intent;
    .param p2, "x1"    # I
    .param p3, "x2"    # I

    .prologue
    .line 32
    invoke-super {p0, p1, p2, p3}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->onStartCommand(Landroid/content/Intent;II)I

    move-result v0

    return v0
.end method

.method public bridge synthetic setIntentRedelivery(Z)V
    .locals 0
    .param p1, "x0"    # Z

    .prologue
    .line 32
    invoke-super {p0, p1}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->setIntentRedelivery(Z)V

    return-void
.end method

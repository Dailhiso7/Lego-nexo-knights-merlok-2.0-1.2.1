.class public Lcom/qihoo/appstore/crash/CrashReportManager;
.super Ljava/lang/Object;
.source "CrashReportManager.java"


# static fields
.field private static final CRASH_LAST_REPORT:Ljava/lang/String; = "crash_last_report"

.field private static final CRASH_REPORT_INTERVAL:J = 0x2932e00L

.field private static final KEY_CRASH_LAST_REPORT:Ljava/lang/String; = "key_crash_last_report"

.field private static sNewLogFilter:Ljava/io/FilenameFilter;


# instance fields
.field private hasRunning:Z

.field private mContext:Landroid/content/Context;

.field private mTask:Landroid/os/AsyncTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/AsyncTask",
            "<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 26
    new-instance v0, Lcom/qihoo/appstore/crash/CrashReportManager$1;

    invoke-direct {v0}, Lcom/qihoo/appstore/crash/CrashReportManager$1;-><init>()V

    sput-object v0, Lcom/qihoo/appstore/crash/CrashReportManager;->sNewLogFilter:Ljava/io/FilenameFilter;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->mContext:Landroid/content/Context;

    .line 24
    return-void
.end method

.method static synthetic access$000(Lcom/qihoo/appstore/crash/CrashReportManager;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/qihoo/appstore/crash/CrashReportManager;

    .prologue
    .line 13
    iget-object v0, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$100(Lcom/qihoo/appstore/crash/CrashReportManager;Landroid/content/Context;Ljava/io/File;)V
    .locals 0
    .param p0, "x0"    # Lcom/qihoo/appstore/crash/CrashReportManager;
    .param p1, "x1"    # Landroid/content/Context;
    .param p2, "x2"    # Ljava/io/File;

    .prologue
    .line 13
    invoke-direct {p0, p1, p2}, Lcom/qihoo/appstore/crash/CrashReportManager;->postByHttpUrlConnection(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$202(Lcom/qihoo/appstore/crash/CrashReportManager;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/qihoo/appstore/crash/CrashReportManager;
    .param p1, "x1"    # Z

    .prologue
    .line 13
    iput-boolean p1, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->hasRunning:Z

    return p1
.end method

.method static synthetic access$300(Lcom/qihoo/appstore/crash/CrashReportManager;Landroid/content/Context;Ljava/io/File;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/qihoo/appstore/crash/CrashReportManager;
    .param p1, "x1"    # Landroid/content/Context;
    .param p2, "x2"    # Ljava/io/File;
    .param p3, "x3"    # Z

    .prologue
    .line 13
    invoke-direct {p0, p1, p2, p3}, Lcom/qihoo/appstore/crash/CrashReportManager;->onReportFinished(Landroid/content/Context;Ljava/io/File;Z)V

    return-void
.end method

.method private deleteLogFile()Z
    .locals 8

    .prologue
    .line 92
    new-instance v4, Ljava/io/File;

    iget-object v6, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v6

    const-string v7, "UpdateLib/CrashLog"

    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    .local v4, "logDir":Ljava/io/File;
    sget-object v6, Lcom/qihoo/appstore/crash/CrashReportManager;->sNewLogFilter:Ljava/io/FilenameFilter;

    invoke-virtual {v4, v6}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v5

    .line 94
    .local v5, "logs":[Ljava/io/File;
    if-eqz v5, :cond_1

    array-length v6, v5

    if-lez v6, :cond_1

    .line 95
    move-object v0, v5

    .local v0, "arr$":[Ljava/io/File;
    array-length v3, v0

    .local v3, "len$":I
    const/4 v2, 0x0

    .local v2, "i$":I
    :goto_0
    if-ge v2, v3, :cond_0

    aget-object v1, v0, v2

    .line 96
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 95
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 98
    .end local v1    # "file":Ljava/io/File;
    :cond_0
    const/4 v6, 0x1

    .line 100
    .end local v0    # "arr$":[Ljava/io/File;
    .end local v2    # "i$":I
    .end local v3    # "len$":I
    :goto_1
    return v6

    :cond_1
    const/4 v6, 0x0

    goto :goto_1
.end method

.method private static getSendErrorLogUrl(Landroid/content/Context;)Ljava/lang/String;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://openbox.mobilem.360.cn/intf/getErrorLog?sign="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/qihoo/appstore/crash/DeviceUtils;->getIMEI2(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "errorlog"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/qihoo/appstore/crash/Md5Utils;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&m="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/qihoo/appstore/crash/DeviceUtils;->getIMEI(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&m2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/qihoo/appstore/crash/DeviceUtils;->getIMEI2(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&v="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/qihoo/appstore/crash/DeviceUtils;->getVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&vc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/qihoo/appstore/crash/DeviceUtils;->getVersionCode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private hasCrashLog(Landroid/content/Context;)Z
    .locals 6
    .param p1, "c"    # Landroid/content/Context;

    .prologue
    const/4 v3, 0x0

    .line 62
    if-eqz p1, :cond_0

    .line 64
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UpdateLib/CrashLog"

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    .local v1, "logDir":Ljava/io/File;
    sget-object v4, Lcom/qihoo/appstore/crash/CrashReportManager;->sNewLogFilter:Ljava/io/FilenameFilter;

    invoke-virtual {v1, v4}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v2

    .line 66
    .local v2, "logs":[Ljava/io/File;
    if-eqz v2, :cond_0

    array-length v4, v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v4, :cond_0

    const/4 v3, 0x1

    .line 71
    .end local v1    # "logDir":Ljava/io/File;
    .end local v2    # "logs":[Ljava/io/File;
    :cond_0
    :goto_0
    return v3

    .line 67
    :catch_0
    move-exception v0

    .line 68
    .local v0, "e":Ljava/lang/Exception;
    goto :goto_0
.end method

.method private onReportFinished(Landroid/content/Context;Ljava/io/File;Z)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "des"    # Ljava/io/File;
    .param p3, "isSuccess"    # Z

    .prologue
    const/4 v3, 0x0

    .line 106
    if-eqz p3, :cond_1

    .line 107
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 108
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 110
    :cond_0
    invoke-direct {p0}, Lcom/qihoo/appstore/crash/CrashReportManager;->deleteLogFile()Z

    .line 111
    const-string v1, "key_crash_last_report"

    invoke-virtual {p1, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 112
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "crash_last_report"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-interface {v1, v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 114
    .end local v0    # "sp":Landroid/content/SharedPreferences;
    :cond_1
    iput-boolean v3, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->hasRunning:Z

    .line 115
    return-void
.end method

.method private postByHttpUrlConnection(Landroid/content/Context;Ljava/io/File;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "logDir"    # Ljava/io/File;

    .prologue
    .line 77
    :try_start_0
    invoke-direct {p0, p2, p1}, Lcom/qihoo/appstore/crash/CrashReportManager;->postNew(Ljava/io/File;Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    :goto_0
    return-void

    .line 78
    :catch_0
    move-exception v0

    .line 79
    .local v0, "e":Ljava/lang/Throwable;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method

.method private postNew(Ljava/io/File;Landroid/content/Context;)V
    .locals 6
    .param p1, "logDir"    # Ljava/io/File;
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 129
    :try_start_0
    sget-object v4, Lcom/qihoo/appstore/crash/CrashReportManager;->sNewLogFilter:Ljava/io/FilenameFilter;

    invoke-virtual {p1, v4}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v2

    .line 130
    .local v2, "s":[Ljava/io/File;
    invoke-static {p2}, Lcom/qihoo/appstore/crash/CrashReportManager;->getSendErrorLogUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 131
    .local v3, "urlNew":Ljava/lang/String;
    if-eqz v2, :cond_0

    array-length v4, v2

    if-lez v4, :cond_0

    .line 132
    new-instance v1, Lcom/qihoo/appstore/crash/MultipartUtility;

    new-instance v4, Lcom/qihoo/appstore/crash/CrashReportManager$3;

    invoke-direct {v4, p0, v2}, Lcom/qihoo/appstore/crash/CrashReportManager$3;-><init>(Lcom/qihoo/appstore/crash/CrashReportManager;[Ljava/io/File;)V

    invoke-direct {v1, v3, v4}, Lcom/qihoo/appstore/crash/MultipartUtility;-><init>(Ljava/lang/String;Lcom/qihoo/appstore/crash/MultipartUtility$UploadCallback;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 151
    .local v1, "mRequest":Lcom/qihoo/appstore/crash/MultipartUtility;
    const/4 v4, 0x0

    :try_start_1
    aget-object v4, v2, v4

    const-string v5, "data="

    invoke-virtual {v1, v4, v5}, Lcom/qihoo/appstore/crash/MultipartUtility;->upload(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 155
    :try_start_2
    invoke-virtual {v1}, Lcom/qihoo/appstore/crash/MultipartUtility;->finish()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 161
    .end local v1    # "mRequest":Lcom/qihoo/appstore/crash/MultipartUtility;
    .end local v2    # "s":[Ljava/io/File;
    .end local v3    # "urlNew":Ljava/lang/String;
    :cond_0
    :goto_0
    return-void

    .line 152
    .restart local v1    # "mRequest":Lcom/qihoo/appstore/crash/MultipartUtility;
    .restart local v2    # "s":[Ljava/io/File;
    .restart local v3    # "urlNew":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 153
    .local v0, "e":Ljava/lang/Exception;
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 155
    :try_start_4
    invoke-virtual {v1}, Lcom/qihoo/appstore/crash/MultipartUtility;->finish()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_0

    .line 158
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "mRequest":Lcom/qihoo/appstore/crash/MultipartUtility;
    .end local v2    # "s":[Ljava/io/File;
    .end local v3    # "urlNew":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 159
    .local v0, "e":Ljava/lang/Throwable;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    .line 155
    .end local v0    # "e":Ljava/lang/Throwable;
    .restart local v1    # "mRequest":Lcom/qihoo/appstore/crash/MultipartUtility;
    .restart local v2    # "s":[Ljava/io/File;
    .restart local v3    # "urlNew":Ljava/lang/String;
    :catchall_0
    move-exception v4

    :try_start_5
    invoke-virtual {v1}, Lcom/qihoo/appstore/crash/MultipartUtility;->finish()V

    throw v4
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_1
.end method

.method private shouldReportCrash(Landroid/content/Context;)Z
    .locals 10
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v5, 0x0

    .line 84
    const-string v6, "key_crash_last_report"

    invoke-virtual {p1, v6, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 85
    .local v4, "sp":Landroid/content/SharedPreferences;
    const-string v6, "crash_last_report"

    const-wide/16 v8, 0x0

    invoke-interface {v4, v6, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 86
    .local v2, "lastReport":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 87
    .local v0, "curTime":J
    sub-long v6, v0, v2

    const-wide/32 v8, 0x2932e00

    cmp-long v6, v6, v8

    if-ltz v6, :cond_0

    const/4 v5, 0x1

    :cond_0
    return v5
.end method


# virtual methods
.method public cancel()V
    .locals 2

    .prologue
    .line 56
    iget-object v0, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->mTask:Landroid/os/AsyncTask;

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->mTask:Landroid/os/AsyncTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    .line 59
    :cond_0
    return-void
.end method

.method public postCrashFile()V
    .locals 2

    .prologue
    .line 35
    iget-boolean v0, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->hasRunning:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/qihoo/appstore/crash/CrashReportManager;->shouldReportCrash(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/qihoo/appstore/crash/CrashReportManager;->hasCrashLog(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->hasRunning:Z

    .line 37
    new-instance v0, Lcom/qihoo/appstore/crash/CrashReportManager$2;

    invoke-direct {v0, p0}, Lcom/qihoo/appstore/crash/CrashReportManager$2;-><init>(Lcom/qihoo/appstore/crash/CrashReportManager;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/qihoo/appstore/crash/CrashReportManager$2;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/crash/CrashReportManager;->mTask:Landroid/os/AsyncTask;

    .line 53
    :cond_0
    return-void
.end method

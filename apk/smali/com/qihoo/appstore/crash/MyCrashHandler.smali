.class public Lcom/qihoo/appstore/crash/MyCrashHandler;
.super Ljava/lang/Object;
.source "MyCrashHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static final sMyCrashHandler:Lcom/qihoo/appstore/crash/MyCrashHandler;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCrashInfo:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mOldHandler:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 26
    new-instance v0, Lcom/qihoo/appstore/crash/MyCrashHandler;

    invoke-direct {v0}, Lcom/qihoo/appstore/crash/MyCrashHandler;-><init>()V

    sput-object v0, Lcom/qihoo/appstore/crash/MyCrashHandler;->sMyCrashHandler:Lcom/qihoo/appstore/crash/MyCrashHandler;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private getCrashJasonArray(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 6
    .param p1, "logFile"    # Ljava/lang/String;

    .prologue
    .line 73
    const/4 v2, 0x0

    .line 75
    .local v2, "jsonArray":Lorg/json/JSONArray;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 77
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 78
    invoke-static {v1}, Lcom/qihoo/appstore/crash/FileUtils;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 80
    .local v4, "lastCrashInfo":Ljava/lang/String;
    :try_start_0
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 81
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v2    # "jsonArray":Lorg/json/JSONArray;
    .local v3, "jsonArray":Lorg/json/JSONArray;
    move-object v2, v3

    .line 88
    .end local v3    # "jsonArray":Lorg/json/JSONArray;
    .end local v4    # "lastCrashInfo":Ljava/lang/String;
    .restart local v2    # "jsonArray":Lorg/json/JSONArray;
    :cond_0
    :goto_0
    if-nez v2, :cond_1

    .line 89
    new-instance v2, Lorg/json/JSONArray;

    .end local v2    # "jsonArray":Lorg/json/JSONArray;
    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 92
    .restart local v2    # "jsonArray":Lorg/json/JSONArray;
    :cond_1
    return-object v2

    .line 83
    .restart local v4    # "lastCrashInfo":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 84
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/qihoo/appstore/crash/FileUtils;->deleteFile(Ljava/lang/String;)Z

    goto :goto_0
.end method

.method private getCrashJson(Ljava/lang/Throwable;[Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 11
    .param p1, "ex"    # Ljava/lang/Throwable;
    .param p2, "crashInfo"    # [Ljava/lang/String;

    .prologue
    .line 151
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 152
    .local v4, "json":Lorg/json/JSONObject;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 154
    .local v0, "builder":Ljava/lang/StringBuilder;
    :try_start_0
    iget-object v7, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .local v3, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 155
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 156
    .local v5, "key":Ljava/lang/String;
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    .line 157
    .local v6, "value":Ljava/lang/Object;
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 165
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v3    # "i$":Ljava/util/Iterator;
    .end local v5    # "key":Ljava/lang/String;
    .end local v6    # "value":Ljava/lang/Object;
    :catch_0
    move-exception v1

    .line 166
    .local v1, "e":Lorg/json/JSONException;
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 168
    .end local v1    # "e":Lorg/json/JSONException;
    :cond_0
    :goto_1
    const-string v7, "----------------------------Exception StackTrace:\n"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    const/4 v7, 0x0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, p2, v7

    .line 170
    return-object v4

    .line 161
    .restart local v3    # "i$":Ljava/util/Iterator;
    :cond_1
    :try_start_1
    const-string v7, "exception_message"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 162
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x8

    if-lt v7, v8, :cond_0

    .line 163
    const-string v7, "_exception_detail"

    new-instance v8, Ljava/lang/String;

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->getBytes()[B

    move-result-object v9

    const/4 v10, 0x2

    invoke-static {v9, v10}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method

.method private getIMEI(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    .param p1, "mContext"    # Landroid/content/Context;

    .prologue
    .line 174
    invoke-static {p1}, Lcom/qihoo/appstore/crash/DeviceUtils;->getIMEI(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance()Lcom/qihoo/appstore/crash/MyCrashHandler;
    .locals 1

    .prologue
    .line 35
    sget-object v0, Lcom/qihoo/appstore/crash/MyCrashHandler;->sMyCrashHandler:Lcom/qihoo/appstore/crash/MyCrashHandler;

    return-object v0
.end method

.method private getProcessName()Ljava/lang/String;
    .locals 6

    .prologue
    .line 178
    iget-object v4, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mContext:Landroid/content/Context;

    const-string v5, "activity"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 179
    .local v0, "am":Landroid/app/ActivityManager;
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v3

    .line 180
    .local v3, "infos":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 181
    .local v2, "info":Landroid/app/ActivityManager$RunningAppProcessInfo;
    iget v4, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 182
    iget-object v4, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 185
    .end local v2    # "info":Landroid/app/ActivityManager$RunningAppProcessInfo;
    :goto_0
    return-object v4

    :cond_1
    const/4 v4, 0x0

    goto :goto_0
.end method

.method private getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 8
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "defValue"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 146
    const-string v1, "android.os.SystemProperties"

    const-string v2, "get"

    new-array v3, v7, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v6

    invoke-static {v1, v2, v3}, Lcom/qihoo/appstore/crash/ReflectUtils;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 147
    .local v0, "method":Ljava/lang/reflect/Method;
    const/4 v1, 0x0

    new-array v2, v7, [Ljava/lang/Object;

    aput-object p1, v2, v5

    aput-object p2, v2, v6

    invoke-static {v1, v0, v2}, Lcom/qihoo/appstore/crash/ReflectUtils;->invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method private initCrashInfo()V
    .locals 7

    .prologue
    const/4 v3, 0x0

    .line 102
    iget-object v4, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 103
    .local v2, "packageName":Ljava/lang/String;
    iget-object v4, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v5, "AppPkgName"

    invoke-virtual {v4, v5, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    :try_start_0
    iget-object v4, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 106
    .local v1, "packageInfo":Landroid/content/pm/PackageInfo;
    iget-object v4, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v5, "VersionCode"

    iget v6, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    iget-object v4, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v5, "VersionName"

    iget-object v6, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    iget-object v4, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v5, "Debug"

    iget-object v6, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_0

    const/4 v3, 0x1

    :cond_0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 114
    .end local v1    # "packageInfo":Landroid/content/pm/PackageInfo;
    :goto_0
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ProcessName"

    invoke-direct {p0}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getProcessName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    :try_start_1
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "m"

    iget-object v5, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mContext:Landroid/content/Context;

    invoke-direct {p0, v5}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getIMEI(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 121
    :goto_1
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.product.board"

    const-string v5, "ro.product.board"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.bootloader"

    const-string v5, "ro.bootloader"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.product.brand"

    const-string v5, "ro.product.brand"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.product.cpu.abi"

    const-string v5, "ro.product.cpu.abi"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.product.cpu.abi2"

    const-string v5, "ro.product.cpu.abi2"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.product.device"

    const-string v5, "ro.product.device"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.display.id"

    const-string v5, "ro.build.display.id"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.fingerprint"

    const-string v5, "ro.build.fingerprint"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.hardware"

    const-string v5, "ro.hardware"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.host"

    const-string v5, "ro.build.host"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.id"

    const-string v5, "ro.build.id"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.product.manufacturer"

    const-string v5, "ro.product.manufacturer"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.product.model"

    const-string v5, "ro.product.model"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.product.name"

    const-string v5, "ro.product.name"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "gsm.version.baseband"

    const-string v5, "gsm.version.baseband"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.tags"

    const-string v5, "ro.build.tags"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.type"

    const-string v5, "ro.build.type"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.user"

    const-string v5, "ro.build.user"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.version.codename"

    const-string v5, "ro.build.version.codename"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.version.incremental"

    const-string v5, "ro.build.version.incremental"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.version.release"

    const-string v5, "ro.build.version.release"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "ro.build.version.sdk"

    const-string v5, "ro.build.version.sdk"

    const-string v6, "unknown"

    invoke-direct {p0, v5, v6}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    return-void

    .line 109
    :catch_0
    move-exception v0

    .line 110
    .local v0, "e":Ljava/lang/Exception;
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "VersionCode"

    const/4 v5, -0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "VersionName"

    const-string v5, "null"

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mCrashInfo:Ljava/util/LinkedHashMap;

    const-string v4, "Debug"

    const-string v5, "Unkown"

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 118
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v3

    goto/16 :goto_1
.end method

.method private initNewLogFile(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "logDir"    # Ljava/lang/String;

    .prologue
    .line 96
    new-instance v0, Ljava/io/File;

    const-string v1, "MyCrashLog.newlog"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    .local v0, "fileNew":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private saveCrashInfo2DataDirEx(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 4
    .param p1, "newLogFile"    # Ljava/lang/String;
    .param p2, "jsonCrashInfo"    # Lorg/json/JSONObject;

    .prologue
    .line 65
    if-eqz p2, :cond_0

    .line 66
    invoke-direct {p0, p1}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getCrashJasonArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 67
    .local v0, "jsonArray":Lorg/json/JSONArray;
    invoke-virtual {v0, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 68
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/qihoo/appstore/crash/FileUtils;->writeBytesToFile(Ljava/io/File;[BZ)Z

    .line 70
    .end local v0    # "jsonArray":Lorg/json/JSONArray;
    :cond_0
    return-void
.end method


# virtual methods
.method public register(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 39
    if-eqz p1, :cond_0

    .line 40
    iput-object p1, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mContext:Landroid/content/Context;

    .line 41
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mOldHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 42
    iget-object v0, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mOldHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eq v0, p0, :cond_0

    .line 43
    invoke-direct {p0}, Lcom/qihoo/appstore/crash/MyCrashHandler;->initCrashInfo()V

    .line 44
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 47
    :cond_0
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 5
    .param p1, "thread"    # Ljava/lang/Thread;
    .param p2, "ex"    # Ljava/lang/Throwable;

    .prologue
    .line 52
    const/4 v3, 0x1

    :try_start_0
    new-array v0, v3, [Ljava/lang/String;

    .line 53
    .local v0, "crashInfo":[Ljava/lang/String;
    invoke-direct {p0, p2, v0}, Lcom/qihoo/appstore/crash/MyCrashHandler;->getCrashJson(Ljava/lang/Throwable;[Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 54
    .local v1, "crashJson":Lorg/json/JSONObject;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/UpdateLib/CrashLog"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/qihoo/appstore/crash/MyCrashHandler;->initNewLogFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 55
    .local v2, "newLogFile":Ljava/lang/String;
    invoke-direct {p0, v2, v1}, Lcom/qihoo/appstore/crash/MyCrashHandler;->saveCrashInfo2DataDirEx(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mOldHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v3, :cond_0

    .line 59
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mOldHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v3, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 62
    .end local v0    # "crashInfo":[Ljava/lang/String;
    .end local v1    # "crashJson":Lorg/json/JSONObject;
    .end local v2    # "newLogFile":Ljava/lang/String;
    :cond_0
    :goto_0
    return-void

    .line 56
    :catch_0
    move-exception v3

    .line 58
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mOldHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v3, :cond_0

    .line 59
    iget-object v3, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mOldHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v3, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 58
    :catchall_0
    move-exception v3

    iget-object v4, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mOldHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v4, :cond_1

    .line 59
    iget-object v4, p0, Lcom/qihoo/appstore/crash/MyCrashHandler;->mOldHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v4, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_1
    throw v3
.end method

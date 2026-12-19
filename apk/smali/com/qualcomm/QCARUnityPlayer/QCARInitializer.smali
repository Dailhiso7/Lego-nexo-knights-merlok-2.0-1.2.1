.class public Lcom/qualcomm/QCARUnityPlayer/QCARInitializer;
.super Ljava/lang/Object;
.source "QCARInitializer.java"


# static fields
.field private static final NATIVE_LIB_QCAR:Ljava/lang/String; = "Vuforia"

.field private static final NATIVE_LIB_QCARWRAPPER:Ljava/lang/String; = "QCARWrapper"

.field private static final NATIVE_LIB_UNITYPLAYER:Ljava/lang/String; = "QCARUnityPlayer"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initPlatform()V
    .locals 0

    .prologue
    .line 46
    invoke-static {}, Lcom/qualcomm/QCARUnityPlayer/QCARInitializer;->initPlatformNative()V

    .line 47
    return-void
.end method

.method private static native initPlatformNative()V
.end method

.method public static initQCAR(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 2
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "licenseKey"    # Ljava/lang/String;

    .prologue
    .line 53
    const-string v1, "Initializing Vuforia..."

    invoke-static {v1}, Lcom/qualcomm/QCARUnityPlayer/DebugLog;->LOGD(Ljava/lang/String;)V

    .line 56
    const/4 v1, 0x2

    invoke-static {p0, v1, p1}, Lcom/qualcomm/QCAR/QCAR;->setInitParameters(Landroid/app/Activity;ILjava/lang/String;)V

    .line 58
    const/4 v0, -0x1

    .line 67
    .local v0, "progressValue":I
    :cond_0
    invoke-static {}, Lcom/qualcomm/QCAR/QCAR;->init()I

    move-result v0

    .line 74
    if-ltz v0, :cond_1

    const/16 v1, 0x64

    if-lt v0, v1, :cond_0

    .line 76
    :cond_1
    if-gez v0, :cond_2

    .line 78
    const-string v1, "QCAR initialization failed"

    invoke-static {v1}, Lcom/qualcomm/QCARUnityPlayer/DebugLog;->LOGE(Ljava/lang/String;)V

    .line 83
    .end local v0    # "progressValue":I
    :goto_0
    return v0

    .restart local v0    # "progressValue":I
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static loadLibrary(Ljava/lang/String;)Z
    .locals 4
    .param p0, "nLibName"    # Ljava/lang/String;

    .prologue
    .line 92
    :try_start_0
    invoke-static {p0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1

    .line 94
    const/4 v2, 0x1

    .line 107
    :goto_0
    return v2

    .line 96
    :catch_0
    move-exception v1

    .line 98
    .local v1, "ulee":Ljava/lang/UnsatisfiedLinkError;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The library lib"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".so could not be loaded: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/UnsatisfiedLinkError;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/qualcomm/QCARUnityPlayer/DebugLog;->LOGE(Ljava/lang/String;)V

    .line 107
    .end local v1    # "ulee":Ljava/lang/UnsatisfiedLinkError;
    :goto_1
    const/4 v2, 0x0

    goto :goto_0

    .line 101
    :catch_1
    move-exception v0

    .line 103
    .local v0, "se":Ljava/lang/SecurityException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The library lib"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".so was not allowed to be loaded"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/qualcomm/QCARUnityPlayer/DebugLog;->LOGE(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public static loadNativeLibraries()V
    .locals 1

    .prologue
    .line 37
    const-string v0, "Vuforia"

    invoke-static {v0}, Lcom/qualcomm/QCARUnityPlayer/QCARInitializer;->loadLibrary(Ljava/lang/String;)Z

    .line 38
    const-string v0, "QCARWrapper"

    invoke-static {v0}, Lcom/qualcomm/QCARUnityPlayer/QCARInitializer;->loadLibrary(Ljava/lang/String;)Z

    .line 39
    const-string v0, "QCARUnityPlayer"

    invoke-static {v0}, Lcom/qualcomm/QCARUnityPlayer/QCARInitializer;->loadLibrary(Ljava/lang/String;)Z

    .line 40
    return-void
.end method

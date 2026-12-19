.class public Lcom/qualcomm/vuforia/CameraDevice;
.super Ljava/lang/Object;
.source "CameraDevice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qualcomm/vuforia/CameraDevice$CAMERA;,
        Lcom/qualcomm/vuforia/CameraDevice$FOCUS_MODE;,
        Lcom/qualcomm/vuforia/CameraDevice$MODE;
    }
.end annotation


# instance fields
.field protected swigCMemOwn:Z

.field private swigCPtr:J


# direct methods
.method protected constructor <init>(JZ)V
    .locals 1
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/CameraDevice;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/CameraDevice;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    goto :goto_0
.end method

.method public static getInstance()Lcom/qualcomm/vuforia/CameraDevice;
    .locals 4

    .prologue
    .line 48
    invoke-static {}, Lcom/qualcomm/vuforia/Vuforia;->wasInitializedJava()Z

    move-result v0

    if-nez v0, :cond_0

    .line 49
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Use of the Java Vuforia APIs requires initalization via the com.qualcomm.vuforia.Vuforia class"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 50
    :cond_0
    new-instance v0, Lcom/qualcomm/vuforia/CameraDevice;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_getInstance()J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/CameraDevice;-><init>(JZ)V

    return-object v0
.end method


# virtual methods
.method public deinit()Z
    .locals 2

    .prologue
    .line 62
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_deinit(JLcom/qualcomm/vuforia/CameraDevice;)Z

    move-result v0

    return v0
.end method

.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 29
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_CameraDevice(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    :cond_1
    monitor-exit p0

    return-void

    .line 29
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 41
    const/4 v0, 0x0

    .line 42
    .local v0, "equal":Z
    instance-of v1, p1, Lcom/qualcomm/vuforia/CameraDevice;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/CameraDevice;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_1

    const/4 v0, 0x1

    .line 44
    :cond_0
    :goto_0
    return v0

    .line 43
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected finalize()V
    .locals 0

    .prologue
    .line 25
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/CameraDevice;->delete()V

    .line 26
    return-void
.end method

.method public getCameraCalibration()Lcom/qualcomm/vuforia/CameraCalibration;
    .locals 4

    .prologue
    .line 86
    new-instance v0, Lcom/qualcomm/vuforia/CameraCalibration;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_getCameraCalibration(JLcom/qualcomm/vuforia/CameraDevice;)J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/CameraCalibration;-><init>(JZ)V

    return-object v0
.end method

.method public getNumVideoModes()I
    .locals 2

    .prologue
    .line 74
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_getNumVideoModes(JLcom/qualcomm/vuforia/CameraDevice;)I

    move-result v0

    return v0
.end method

.method public getVideoMode(I)Lcom/qualcomm/vuforia/VideoMode;
    .locals 4
    .param p1, "nIndex"    # I

    .prologue
    .line 78
    new-instance v0, Lcom/qualcomm/vuforia/VideoMode;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v2, v3, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_getVideoMode(JLcom/qualcomm/vuforia/CameraDevice;I)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/VideoMode;-><init>(JZ)V

    return-object v0
.end method

.method public init()Z
    .locals 2

    .prologue
    .line 58
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_init__SWIG_1(JLcom/qualcomm/vuforia/CameraDevice;)Z

    move-result v0

    return v0
.end method

.method public init(I)Z
    .locals 2
    .param p1, "camera"    # I

    .prologue
    .line 54
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_init__SWIG_0(JLcom/qualcomm/vuforia/CameraDevice;I)Z

    move-result v0

    return v0
.end method

.method public selectVideoMode(I)Z
    .locals 2
    .param p1, "index"    # I

    .prologue
    .line 82
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_selectVideoMode(JLcom/qualcomm/vuforia/CameraDevice;I)Z

    move-result v0

    return v0
.end method

.method public setFlashTorchMode(Z)Z
    .locals 2
    .param p1, "on"    # Z

    .prologue
    .line 90
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_setFlashTorchMode(JLcom/qualcomm/vuforia/CameraDevice;Z)Z

    move-result v0

    return v0
.end method

.method public setFocusMode(I)Z
    .locals 2
    .param p1, "focusMode"    # I

    .prologue
    .line 94
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_setFocusMode(JLcom/qualcomm/vuforia/CameraDevice;I)Z

    move-result v0

    return v0
.end method

.method public start()Z
    .locals 2

    .prologue
    .line 66
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_start(JLcom/qualcomm/vuforia/CameraDevice;)Z

    move-result v0

    return v0
.end method

.method public stop()Z
    .locals 2

    .prologue
    .line 70
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraDevice;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraDevice_stop(JLcom/qualcomm/vuforia/CameraDevice;)Z

    move-result v0

    return v0
.end method

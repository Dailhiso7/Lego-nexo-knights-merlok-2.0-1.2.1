.class public Lcom/qualcomm/vuforia/Eyewear;
.super Ljava/lang/Object;
.source "Eyewear.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qualcomm/vuforia/Eyewear$ORIENTATION;
    }
.end annotation


# static fields
.field public static final EYEWEAR_PROFILE_ACTIVE:I = -0x1

.field public static final EYEWEAR_PROFILE_DEFAULT:I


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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/Eyewear;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/Eyewear;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    goto :goto_0
.end method

.method public static getInstance()Lcom/qualcomm/vuforia/Eyewear;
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
    new-instance v0, Lcom/qualcomm/vuforia/Eyewear;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_getInstance()J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Eyewear;-><init>(JZ)V

    return-object v0
.end method


# virtual methods
.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 29
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_Eyewear(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/Eyewear;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/Eyewear;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/Eyewear;->delete()V

    .line 26
    return-void
.end method

.method public getCalibrator()Lcom/qualcomm/vuforia/EyewearUserCalibrator;
    .locals 4

    .prologue
    .line 110
    new-instance v0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_getCalibrator(JLcom/qualcomm/vuforia/Eyewear;)J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/EyewearUserCalibrator;-><init>(JZ)V

    return-object v0
.end method

.method public getDefaultSceneScale()F
    .locals 2

    .prologue
    .line 82
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_getDefaultSceneScale(JLcom/qualcomm/vuforia/Eyewear;)F

    move-result v0

    return v0
.end method

.method public getOrthographicProjectionMatrix()Lcom/qualcomm/vuforia/Matrix44F;
    .locals 4

    .prologue
    .line 106
    new-instance v0, Lcom/qualcomm/vuforia/Matrix44F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_getOrthographicProjectionMatrix(JLcom/qualcomm/vuforia/Eyewear;)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Matrix44F;-><init>(JZ)V

    return-object v0
.end method

.method public getProfileManager()Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;
    .locals 4

    .prologue
    .line 94
    new-instance v0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_getProfileManager(JLcom/qualcomm/vuforia/Eyewear;)J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;-><init>(JZ)V

    return-object v0
.end method

.method public getProjectionMatrix(I)Lcom/qualcomm/vuforia/Matrix44F;
    .locals 4
    .param p1, "eyeID"    # I

    .prologue
    .line 102
    new-instance v0, Lcom/qualcomm/vuforia/Matrix44F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v2, v3, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_getProjectionMatrix__SWIG_1(JLcom/qualcomm/vuforia/Eyewear;I)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Matrix44F;-><init>(JZ)V

    return-object v0
.end method

.method public getProjectionMatrix(II)Lcom/qualcomm/vuforia/Matrix44F;
    .locals 4
    .param p1, "eyeID"    # I
    .param p2, "profileID"    # I

    .prologue
    .line 98
    new-instance v0, Lcom/qualcomm/vuforia/Matrix44F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v2, v3, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_getProjectionMatrix__SWIG_0(JLcom/qualcomm/vuforia/Eyewear;II)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Matrix44F;-><init>(JZ)V

    return-object v0
.end method

.method public getScreenOrientation()I
    .locals 2

    .prologue
    .line 62
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_getScreenOrientation(JLcom/qualcomm/vuforia/Eyewear;)I

    move-result v0

    return v0
.end method

.method public isPredictiveTrackingEnabled()Z
    .locals 2

    .prologue
    .line 86
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_isPredictiveTrackingEnabled(JLcom/qualcomm/vuforia/Eyewear;)Z

    move-result v0

    return v0
.end method

.method public isSeeThru()Z
    .locals 2

    .prologue
    .line 58
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_isSeeThru(JLcom/qualcomm/vuforia/Eyewear;)Z

    move-result v0

    return v0
.end method

.method public isStereoCapable()Z
    .locals 2

    .prologue
    .line 66
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_isStereoCapable(JLcom/qualcomm/vuforia/Eyewear;)Z

    move-result v0

    return v0
.end method

.method public isStereoEnabled()Z
    .locals 2

    .prologue
    .line 70
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_isStereoEnabled(JLcom/qualcomm/vuforia/Eyewear;)Z

    move-result v0

    return v0
.end method

.method public isStereoGLOnly()Z
    .locals 2

    .prologue
    .line 74
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_isStereoGLOnly(JLcom/qualcomm/vuforia/Eyewear;)Z

    move-result v0

    return v0
.end method

.method public isSupportedDeviceDetected()Z
    .locals 2

    .prologue
    .line 54
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_isSupportedDeviceDetected(JLcom/qualcomm/vuforia/Eyewear;)Z

    move-result v0

    return v0
.end method

.method public setPredictiveTracking(Z)Z
    .locals 2
    .param p1, "enable"    # Z

    .prologue
    .line 90
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_setPredictiveTracking(JLcom/qualcomm/vuforia/Eyewear;Z)Z

    move-result v0

    return v0
.end method

.method public setStereo(Z)Z
    .locals 2
    .param p1, "enable"    # Z

    .prologue
    .line 78
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Eyewear;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->Eyewear_setStereo(JLcom/qualcomm/vuforia/Eyewear;Z)Z

    move-result v0

    return v0
.end method

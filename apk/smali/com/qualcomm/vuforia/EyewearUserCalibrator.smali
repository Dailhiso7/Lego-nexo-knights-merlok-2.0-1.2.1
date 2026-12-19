.class public Lcom/qualcomm/vuforia/EyewearUserCalibrator;
.super Ljava/lang/Object;
.source "EyewearUserCalibrator.java"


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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/EyewearUserCalibrator;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/EyewearUserCalibrator;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCPtr:J

    goto :goto_0
.end method

.method private getProjectionMatrix([Lcom/qualcomm/vuforia/EyewearCalibrationReading;ILcom/qualcomm/vuforia/Matrix44F;)Z
    .locals 8
    .param p1, "reading"    # [Lcom/qualcomm/vuforia/EyewearCalibrationReading;
    .param p2, "numReadings"    # I
    .param p3, "calibrationResult"    # Lcom/qualcomm/vuforia/Matrix44F;

    .prologue
    .line 61
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->cArrayUnwrap([Lcom/qualcomm/vuforia/EyewearCalibrationReading;)[J

    move-result-object v3

    invoke-static {p3}, Lcom/qualcomm/vuforia/Matrix44F;->getCPtr(Lcom/qualcomm/vuforia/Matrix44F;)J

    move-result-wide v5

    move-object v2, p0

    move v4, p2

    move-object v7, p3

    invoke-static/range {v0 .. v7}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearUserCalibrator_getProjectionMatrix(JLcom/qualcomm/vuforia/EyewearUserCalibrator;[JIJLcom/qualcomm/vuforia/Matrix44F;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 29
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_EyewearUserCalibrator(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCPtr:J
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

.method protected finalize()V
    .locals 0

    .prologue
    .line 25
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->delete()V

    .line 26
    return-void
.end method

.method public getMaxScaleHint()F
    .locals 2

    .prologue
    .line 53
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearUserCalibrator_getMaxScaleHint(JLcom/qualcomm/vuforia/EyewearUserCalibrator;)F

    move-result v0

    return v0
.end method

.method public getMinScaleHint()F
    .locals 2

    .prologue
    .line 49
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearUserCalibrator_getMinScaleHint(JLcom/qualcomm/vuforia/EyewearUserCalibrator;)F

    move-result v0

    return v0
.end method

.method public getProjectionMatrix([Lcom/qualcomm/vuforia/EyewearCalibrationReading;Lcom/qualcomm/vuforia/Matrix44F;)Z
    .locals 1
    .param p1, "reading"    # [Lcom/qualcomm/vuforia/EyewearCalibrationReading;
    .param p2, "calibrationResult"    # Lcom/qualcomm/vuforia/Matrix44F;

    .prologue
    .line 41
    array-length v0, p1

    invoke-direct {p0, p1, v0, p2}, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->getProjectionMatrix([Lcom/qualcomm/vuforia/EyewearCalibrationReading;ILcom/qualcomm/vuforia/Matrix44F;)Z

    move-result v0

    return v0
.end method

.method public init(IIII)Z
    .locals 7
    .param p1, "surfaceWidth"    # I
    .param p2, "surfaceHeight"    # I
    .param p3, "targetWidth"    # I
    .param p4, "targetHeight"    # I

    .prologue
    .line 45
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCPtr:J

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-static/range {v0 .. v6}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearUserCalibrator_init(JLcom/qualcomm/vuforia/EyewearUserCalibrator;IIII)Z

    move-result v0

    return v0
.end method

.method public isStereoStretched()Z
    .locals 2

    .prologue
    .line 57
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearUserCalibrator;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearUserCalibrator_isStereoStretched(JLcom/qualcomm/vuforia/EyewearUserCalibrator;)Z

    move-result v0

    return v0
.end method

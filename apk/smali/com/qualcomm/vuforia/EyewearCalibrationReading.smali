.class public Lcom/qualcomm/vuforia/EyewearCalibrationReading;
.super Ljava/lang/Object;
.source "EyewearCalibrationReading.java"


# instance fields
.field protected swigCMemOwn:Z

.field private swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    .line 88
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_EyewearCalibrationReading()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/EyewearCalibrationReading;-><init>(JZ)V

    .line 89
    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 1
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static cArrayUnwrap([Lcom/qualcomm/vuforia/EyewearCalibrationReading;)[J
    .locals 4
    .param p0, "arrayWrapper"    # [Lcom/qualcomm/vuforia/EyewearCalibrationReading;

    .prologue
    .line 41
    array-length v2, p0

    new-array v0, v2, [J

    .line 42
    .local v0, "cArray":[J
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 43
    aget-object v2, p0, v1

    invoke-static {v2}, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->getCPtr(Lcom/qualcomm/vuforia/EyewearCalibrationReading;)J

    move-result-wide v2

    aput-wide v2, v0, v1

    .line 42
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 44
    :cond_0
    return-object v0
.end method

.method protected static cArrayWrap([JZ)[Lcom/qualcomm/vuforia/EyewearCalibrationReading;
    .locals 6
    .param p0, "cArray"    # [J
    .param p1, "cMemoryOwn"    # Z

    .prologue
    .line 48
    array-length v2, p0

    new-array v0, v2, [Lcom/qualcomm/vuforia/EyewearCalibrationReading;

    .line 49
    .local v0, "arrayWrapper":[Lcom/qualcomm/vuforia/EyewearCalibrationReading;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 50
    new-instance v2, Lcom/qualcomm/vuforia/EyewearCalibrationReading;

    aget-wide v4, p0, v1

    invoke-direct {v2, v4, v5, p1}, Lcom/qualcomm/vuforia/EyewearCalibrationReading;-><init>(JZ)V

    aput-object v2, v0, v1

    .line 49
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 51
    :cond_0
    return-object v0
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/EyewearCalibrationReading;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/EyewearCalibrationReading;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    goto :goto_0
.end method


# virtual methods
.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 29
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_EyewearCalibrationReading(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J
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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->delete()V

    .line 26
    return-void
.end method

.method public getCenterX()F
    .locals 2

    .prologue
    .line 76
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationReading_CenterX_get(JLcom/qualcomm/vuforia/EyewearCalibrationReading;)F

    move-result v0

    return v0
.end method

.method public getCenterY()F
    .locals 2

    .prologue
    .line 84
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationReading_CenterY_get(JLcom/qualcomm/vuforia/EyewearCalibrationReading;)F

    move-result v0

    return v0
.end method

.method public getPose()Lcom/qualcomm/vuforia/Matrix34F;
    .locals 4

    .prologue
    .line 59
    iget-wide v2, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationReading_Pose_get(JLcom/qualcomm/vuforia/EyewearCalibrationReading;)J

    move-result-wide v0

    .line 60
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/Matrix34F;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/Matrix34F;-><init>(JZ)V

    goto :goto_0
.end method

.method public getScale()F
    .locals 2

    .prologue
    .line 68
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationReading_Scale_get(JLcom/qualcomm/vuforia/EyewearCalibrationReading;)F

    move-result v0

    return v0
.end method

.method public setCenterX(F)V
    .locals 2
    .param p1, "value"    # F

    .prologue
    .line 72
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationReading_CenterX_set(JLcom/qualcomm/vuforia/EyewearCalibrationReading;F)V

    .line 73
    return-void
.end method

.method public setCenterY(F)V
    .locals 2
    .param p1, "value"    # F

    .prologue
    .line 80
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationReading_CenterY_set(JLcom/qualcomm/vuforia/EyewearCalibrationReading;F)V

    .line 81
    return-void
.end method

.method public setPose(Lcom/qualcomm/vuforia/Matrix34F;)V
    .locals 6
    .param p1, "value"    # Lcom/qualcomm/vuforia/Matrix34F;

    .prologue
    .line 55
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Matrix34F;->getCPtr(Lcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationReading_Pose_set(JLcom/qualcomm/vuforia/EyewearCalibrationReading;JLcom/qualcomm/vuforia/Matrix34F;)V

    .line 56
    return-void
.end method

.method public setScale(F)V
    .locals 2
    .param p1, "value"    # F

    .prologue
    .line 64
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationReading;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationReading_Scale_set(JLcom/qualcomm/vuforia/EyewearCalibrationReading;F)V

    .line 65
    return-void
.end method

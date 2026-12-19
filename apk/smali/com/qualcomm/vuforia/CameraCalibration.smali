.class public Lcom/qualcomm/vuforia/CameraCalibration;
.super Ljava/lang/Object;
.source "CameraCalibration.java"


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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/CameraCalibration;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/CameraCalibration;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCPtr:J

    goto :goto_0
.end method


# virtual methods
.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 25
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 27
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCMemOwn:Z

    .line 30
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "C++ destructor does not have public access"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 32
    :cond_0
    const-wide/16 v0, 0x0

    :try_start_1
    iput-wide v0, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCPtr:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 34
    :cond_1
    monitor-exit p0

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 37
    const/4 v0, 0x0

    .line 38
    .local v0, "equal":Z
    instance-of v1, p1, Lcom/qualcomm/vuforia/CameraCalibration;

    if-eqz v1, :cond_0

    .line 39
    check-cast p1, Lcom/qualcomm/vuforia/CameraCalibration;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/CameraCalibration;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCPtr:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_1

    const/4 v0, 0x1

    .line 40
    :cond_0
    :goto_0
    return v0

    .line 39
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getDistortionParameters()Lcom/qualcomm/vuforia/Vec4F;
    .locals 4

    .prologue
    .line 56
    new-instance v0, Lcom/qualcomm/vuforia/Vec4F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraCalibration_getDistortionParameters(JLcom/qualcomm/vuforia/CameraCalibration;)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Vec4F;-><init>(JZ)V

    return-object v0
.end method

.method public getFocalLength()Lcom/qualcomm/vuforia/Vec2F;
    .locals 4

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Vec2F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraCalibration_getFocalLength(JLcom/qualcomm/vuforia/CameraCalibration;)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Vec2F;-><init>(JZ)V

    return-object v0
.end method

.method public getPrincipalPoint()Lcom/qualcomm/vuforia/Vec2F;
    .locals 4

    .prologue
    .line 52
    new-instance v0, Lcom/qualcomm/vuforia/Vec2F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraCalibration_getPrincipalPoint(JLcom/qualcomm/vuforia/CameraCalibration;)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Vec2F;-><init>(JZ)V

    return-object v0
.end method

.method public getSize()Lcom/qualcomm/vuforia/Vec2F;
    .locals 4

    .prologue
    .line 44
    new-instance v0, Lcom/qualcomm/vuforia/Vec2F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/CameraCalibration;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->CameraCalibration_getSize(JLcom/qualcomm/vuforia/CameraCalibration;)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Vec2F;-><init>(JZ)V

    return-object v0
.end method

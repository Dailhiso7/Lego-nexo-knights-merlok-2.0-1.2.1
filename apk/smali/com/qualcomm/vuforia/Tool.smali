.class public Lcom/qualcomm/vuforia/Tool;
.super Ljava/lang/Object;
.source "Tool.java"


# instance fields
.field protected swigCMemOwn:Z

.field private swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    .line 84
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Tool()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Tool;-><init>(JZ)V

    .line 85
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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/Tool;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/Tool;->swigCPtr:J

    .line 18
    return-void
.end method

.method public static convertPose2GLMatrix(Lcom/qualcomm/vuforia/Matrix34F;)Lcom/qualcomm/vuforia/Matrix44F;
    .locals 4
    .param p0, "pose"    # Lcom/qualcomm/vuforia/Matrix34F;

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Matrix44F;

    invoke-static {p0}, Lcom/qualcomm/vuforia/Matrix34F;->getCPtr(Lcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v2

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Tool_convertPose2GLMatrix(JLcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Matrix44F;-><init>(JZ)V

    return-object v0
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/Tool;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/Tool;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Tool;->swigCPtr:J

    goto :goto_0
.end method

.method public static getProjectionGL(Lcom/qualcomm/vuforia/CameraCalibration;FF)Lcom/qualcomm/vuforia/Matrix44F;
    .locals 4
    .param p0, "calib"    # Lcom/qualcomm/vuforia/CameraCalibration;
    .param p1, "nearPlane"    # F
    .param p2, "farPlane"    # F

    .prologue
    .line 52
    new-instance v0, Lcom/qualcomm/vuforia/Matrix44F;

    invoke-static {p0}, Lcom/qualcomm/vuforia/CameraCalibration;->getCPtr(Lcom/qualcomm/vuforia/CameraCalibration;)J

    move-result-wide v2

    invoke-static {v2, v3, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->Tool_getProjectionGL(JLcom/qualcomm/vuforia/CameraCalibration;FF)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Matrix44F;-><init>(JZ)V

    return-object v0
.end method

.method public static multiply(Lcom/qualcomm/vuforia/Matrix34F;Lcom/qualcomm/vuforia/Matrix34F;)Lcom/qualcomm/vuforia/Matrix34F;
    .locals 7
    .param p0, "matLeft"    # Lcom/qualcomm/vuforia/Matrix34F;
    .param p1, "matRight"    # Lcom/qualcomm/vuforia/Matrix34F;

    .prologue
    .line 60
    new-instance v6, Lcom/qualcomm/vuforia/Matrix34F;

    invoke-static {p0}, Lcom/qualcomm/vuforia/Matrix34F;->getCPtr(Lcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v0

    invoke-static {p1}, Lcom/qualcomm/vuforia/Matrix34F;->getCPtr(Lcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->Tool_multiply__SWIG_0(JLcom/qualcomm/vuforia/Matrix34F;JLcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {v6, v0, v1, v2}, Lcom/qualcomm/vuforia/Matrix34F;-><init>(JZ)V

    return-object v6
.end method

.method public static multiply(Lcom/qualcomm/vuforia/Matrix44F;Lcom/qualcomm/vuforia/Matrix44F;)Lcom/qualcomm/vuforia/Matrix44F;
    .locals 7
    .param p0, "matLeft"    # Lcom/qualcomm/vuforia/Matrix44F;
    .param p1, "matRight"    # Lcom/qualcomm/vuforia/Matrix44F;

    .prologue
    .line 64
    new-instance v6, Lcom/qualcomm/vuforia/Matrix44F;

    invoke-static {p0}, Lcom/qualcomm/vuforia/Matrix44F;->getCPtr(Lcom/qualcomm/vuforia/Matrix44F;)J

    move-result-wide v0

    invoke-static {p1}, Lcom/qualcomm/vuforia/Matrix44F;->getCPtr(Lcom/qualcomm/vuforia/Matrix44F;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->Tool_multiply__SWIG_1(JLcom/qualcomm/vuforia/Matrix44F;JLcom/qualcomm/vuforia/Matrix44F;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {v6, v0, v1, v2}, Lcom/qualcomm/vuforia/Matrix44F;-><init>(JZ)V

    return-object v6
.end method

.method public static multiply(Lcom/qualcomm/vuforia/Vec4F;Lcom/qualcomm/vuforia/Matrix44F;)Lcom/qualcomm/vuforia/Vec4F;
    .locals 7
    .param p0, "vec"    # Lcom/qualcomm/vuforia/Vec4F;
    .param p1, "mat"    # Lcom/qualcomm/vuforia/Matrix44F;

    .prologue
    .line 68
    new-instance v6, Lcom/qualcomm/vuforia/Vec4F;

    invoke-static {p0}, Lcom/qualcomm/vuforia/Vec4F;->getCPtr(Lcom/qualcomm/vuforia/Vec4F;)J

    move-result-wide v0

    invoke-static {p1}, Lcom/qualcomm/vuforia/Matrix44F;->getCPtr(Lcom/qualcomm/vuforia/Matrix44F;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->Tool_multiply__SWIG_2(JLcom/qualcomm/vuforia/Vec4F;JLcom/qualcomm/vuforia/Matrix44F;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {v6, v0, v1, v2}, Lcom/qualcomm/vuforia/Vec4F;-><init>(JZ)V

    return-object v6
.end method

.method public static multiplyGL(Lcom/qualcomm/vuforia/Matrix44F;Lcom/qualcomm/vuforia/Matrix44F;)Lcom/qualcomm/vuforia/Matrix44F;
    .locals 7
    .param p0, "matLeft"    # Lcom/qualcomm/vuforia/Matrix44F;
    .param p1, "matRight"    # Lcom/qualcomm/vuforia/Matrix44F;

    .prologue
    .line 72
    new-instance v6, Lcom/qualcomm/vuforia/Matrix44F;

    invoke-static {p0}, Lcom/qualcomm/vuforia/Matrix44F;->getCPtr(Lcom/qualcomm/vuforia/Matrix44F;)J

    move-result-wide v0

    invoke-static {p1}, Lcom/qualcomm/vuforia/Matrix44F;->getCPtr(Lcom/qualcomm/vuforia/Matrix44F;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->Tool_multiplyGL(JLcom/qualcomm/vuforia/Matrix44F;JLcom/qualcomm/vuforia/Matrix44F;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {v6, v0, v1, v2}, Lcom/qualcomm/vuforia/Matrix44F;-><init>(JZ)V

    return-object v6
.end method

.method public static projectPoint(Lcom/qualcomm/vuforia/CameraCalibration;Lcom/qualcomm/vuforia/Matrix34F;Lcom/qualcomm/vuforia/Vec3F;)Lcom/qualcomm/vuforia/Vec2F;
    .locals 10
    .param p0, "calib"    # Lcom/qualcomm/vuforia/CameraCalibration;
    .param p1, "pose"    # Lcom/qualcomm/vuforia/Matrix34F;
    .param p2, "point"    # Lcom/qualcomm/vuforia/Vec3F;

    .prologue
    .line 56
    new-instance v9, Lcom/qualcomm/vuforia/Vec2F;

    invoke-static {p0}, Lcom/qualcomm/vuforia/CameraCalibration;->getCPtr(Lcom/qualcomm/vuforia/CameraCalibration;)J

    move-result-wide v0

    invoke-static {p1}, Lcom/qualcomm/vuforia/Matrix34F;->getCPtr(Lcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v3

    invoke-static {p2}, Lcom/qualcomm/vuforia/Vec3F;->getCPtr(Lcom/qualcomm/vuforia/Vec3F;)J

    move-result-wide v6

    move-object v2, p0

    move-object v5, p1

    move-object v8, p2

    invoke-static/range {v0 .. v8}, Lcom/qualcomm/vuforia/VuforiaJNI;->Tool_projectPoint(JLcom/qualcomm/vuforia/CameraCalibration;JLcom/qualcomm/vuforia/Matrix34F;JLcom/qualcomm/vuforia/Vec3F;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {v9, v0, v1, v2}, Lcom/qualcomm/vuforia/Vec2F;-><init>(JZ)V

    return-object v9
.end method

.method public static setRotation(Lcom/qualcomm/vuforia/Matrix34F;Lcom/qualcomm/vuforia/Vec3F;F)V
    .locals 7
    .param p0, "pose"    # Lcom/qualcomm/vuforia/Matrix34F;
    .param p1, "axis"    # Lcom/qualcomm/vuforia/Vec3F;
    .param p2, "angle"    # F

    .prologue
    .line 80
    invoke-static {p0}, Lcom/qualcomm/vuforia/Matrix34F;->getCPtr(Lcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v0

    invoke-static {p1}, Lcom/qualcomm/vuforia/Vec3F;->getCPtr(Lcom/qualcomm/vuforia/Vec3F;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lcom/qualcomm/vuforia/VuforiaJNI;->Tool_setRotation(JLcom/qualcomm/vuforia/Matrix34F;JLcom/qualcomm/vuforia/Vec3F;F)V

    .line 81
    return-void
.end method

.method public static setTranslation(Lcom/qualcomm/vuforia/Matrix34F;Lcom/qualcomm/vuforia/Vec3F;)V
    .locals 6
    .param p0, "pose"    # Lcom/qualcomm/vuforia/Matrix34F;
    .param p1, "translation"    # Lcom/qualcomm/vuforia/Vec3F;

    .prologue
    .line 76
    invoke-static {p0}, Lcom/qualcomm/vuforia/Matrix34F;->getCPtr(Lcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v0

    invoke-static {p1}, Lcom/qualcomm/vuforia/Vec3F;->getCPtr(Lcom/qualcomm/vuforia/Vec3F;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->Tool_setTranslation(JLcom/qualcomm/vuforia/Matrix34F;JLcom/qualcomm/vuforia/Vec3F;)V

    .line 77
    return-void
.end method


# virtual methods
.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 29
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Tool;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/Tool;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/Tool;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Tool;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_Tool(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/Tool;->swigCPtr:J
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/Tool;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/Tool;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/Tool;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/Tool;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/Tool;->delete()V

    .line 26
    return-void
.end method

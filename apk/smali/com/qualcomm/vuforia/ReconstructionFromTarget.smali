.class public Lcom/qualcomm/vuforia/ReconstructionFromTarget;
.super Lcom/qualcomm/vuforia/Reconstruction;
.source "ReconstructionFromTarget.java"


# instance fields
.field private swigCPtr:J


# direct methods
.method protected constructor <init>(JZ)V
    .locals 3
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-static {p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->ReconstructionFromTarget_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lcom/qualcomm/vuforia/Reconstruction;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCPtr:J

    .line 17
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/ReconstructionFromTarget;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/ReconstructionFromTarget;

    .prologue
    .line 20
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCPtr:J

    goto :goto_0
.end method

.method public static getClassType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 44
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->ReconstructionFromTarget_getClassType()J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Type;-><init>(JZ)V

    return-object v0
.end method


# virtual methods
.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 24
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 26
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 28
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCMemOwn:Z

    .line 29
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "C++ destructor does not have public access"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 31
    :cond_0
    const-wide/16 v0, 0x0

    :try_start_1
    iput-wide v0, p0, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCPtr:J

    .line 33
    :cond_1
    invoke-super {p0}, Lcom/qualcomm/vuforia/Reconstruction;->delete()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 34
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/ReconstructionFromTarget;

    if-eqz v1, :cond_0

    .line 39
    check-cast p1, Lcom/qualcomm/vuforia/ReconstructionFromTarget;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCPtr:J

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

.method public getInitializationTarget()Lcom/qualcomm/vuforia/Trackable;
    .locals 7

    .prologue
    const/4 v3, 0x0

    const/4 v6, 0x0

    .line 57
    iget-wide v4, p0, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCPtr:J

    invoke-static {v4, v5, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->ReconstructionFromTarget_getInitializationTarget(JLcom/qualcomm/vuforia/ReconstructionFromTarget;)J

    move-result-wide v0

    .line 58
    .local v0, "cPtr":J
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-nez v4, :cond_1

    .line 75
    :cond_0
    :goto_0
    return-object v3

    .line 60
    :cond_1
    new-instance v2, Lcom/qualcomm/vuforia/Trackable;

    invoke-direct {v2, v0, v1, v6}, Lcom/qualcomm/vuforia/Trackable;-><init>(JZ)V

    .line 62
    .local v2, "tmp":Lcom/qualcomm/vuforia/Trackable;
    invoke-static {}, Lcom/qualcomm/vuforia/ImageTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 63
    new-instance v3, Lcom/qualcomm/vuforia/ImageTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ImageTarget;-><init>(JZ)V

    goto :goto_0

    .line 64
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/CylinderTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 65
    new-instance v3, Lcom/qualcomm/vuforia/CylinderTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/CylinderTarget;-><init>(JZ)V

    goto :goto_0

    .line 66
    :cond_3
    invoke-static {}, Lcom/qualcomm/vuforia/MultiTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 67
    new-instance v3, Lcom/qualcomm/vuforia/MultiTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MultiTarget;-><init>(JZ)V

    goto :goto_0

    .line 68
    :cond_4
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 69
    new-instance v3, Lcom/qualcomm/vuforia/ObjectTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ObjectTarget;-><init>(JZ)V

    goto :goto_0

    .line 70
    :cond_5
    invoke-static {}, Lcom/qualcomm/vuforia/Word;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 71
    new-instance v3, Lcom/qualcomm/vuforia/Word;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/Word;-><init>(JZ)V

    goto :goto_0

    .line 72
    :cond_6
    invoke-static {}, Lcom/qualcomm/vuforia/Marker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 73
    new-instance v3, Lcom/qualcomm/vuforia/Marker;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/Marker;-><init>(JZ)V

    goto :goto_0
.end method

.method public setInitializationTarget(Lcom/qualcomm/vuforia/Trackable;Lcom/qualcomm/vuforia/Box3D;)Z
    .locals 9
    .param p1, "trackable"    # Lcom/qualcomm/vuforia/Trackable;
    .param p2, "occluderVolume"    # Lcom/qualcomm/vuforia/Box3D;

    .prologue
    .line 48
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Trackable;->getCPtr(Lcom/qualcomm/vuforia/Trackable;)J

    move-result-wide v3

    invoke-static {p2}, Lcom/qualcomm/vuforia/Box3D;->getCPtr(Lcom/qualcomm/vuforia/Box3D;)J

    move-result-wide v6

    move-object v2, p0

    move-object v5, p1

    move-object v8, p2

    invoke-static/range {v0 .. v8}, Lcom/qualcomm/vuforia/VuforiaJNI;->ReconstructionFromTarget_setInitializationTarget__SWIG_0(JLcom/qualcomm/vuforia/ReconstructionFromTarget;JLcom/qualcomm/vuforia/Trackable;JLcom/qualcomm/vuforia/Box3D;)Z

    move-result v0

    return v0
.end method

.method public setInitializationTarget(Lcom/qualcomm/vuforia/Trackable;Lcom/qualcomm/vuforia/Box3D;Lcom/qualcomm/vuforia/Matrix34F;)Z
    .locals 12
    .param p1, "trackable"    # Lcom/qualcomm/vuforia/Trackable;
    .param p2, "occluderVolume"    # Lcom/qualcomm/vuforia/Box3D;
    .param p3, "offsetToOccluderPose"    # Lcom/qualcomm/vuforia/Matrix34F;

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ReconstructionFromTarget;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Trackable;->getCPtr(Lcom/qualcomm/vuforia/Trackable;)J

    move-result-wide v3

    invoke-static {p2}, Lcom/qualcomm/vuforia/Box3D;->getCPtr(Lcom/qualcomm/vuforia/Box3D;)J

    move-result-wide v6

    invoke-static {p3}, Lcom/qualcomm/vuforia/Matrix34F;->getCPtr(Lcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v9

    move-object v2, p0

    move-object v5, p1

    move-object v8, p2

    move-object v11, p3

    invoke-static/range {v0 .. v11}, Lcom/qualcomm/vuforia/VuforiaJNI;->ReconstructionFromTarget_setInitializationTarget__SWIG_1(JLcom/qualcomm/vuforia/ReconstructionFromTarget;JLcom/qualcomm/vuforia/Trackable;JLcom/qualcomm/vuforia/Box3D;JLcom/qualcomm/vuforia/Matrix34F;)Z

    move-result v0

    return v0
.end method

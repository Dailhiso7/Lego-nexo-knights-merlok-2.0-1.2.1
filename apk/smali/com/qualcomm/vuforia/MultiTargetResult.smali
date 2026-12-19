.class public Lcom/qualcomm/vuforia/MultiTargetResult;
.super Lcom/qualcomm/vuforia/ObjectTargetResult;
.source "MultiTargetResult.java"


# instance fields
.field private swigCPtr:J


# direct methods
.method protected constructor <init>(JZ)V
    .locals 3
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-static {p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTargetResult_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lcom/qualcomm/vuforia/ObjectTargetResult;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

    .line 17
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/MultiTargetResult;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/MultiTargetResult;

    .prologue
    .line 20
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

    goto :goto_0
.end method

.method public static getClassType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTargetResult_getClassType()J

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

    .line 28
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 30
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCMemOwn:Z

    .line 33
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_MultiTargetResult(J)V

    .line 35
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

    .line 37
    :cond_1
    invoke-super {p0}, Lcom/qualcomm/vuforia/ObjectTargetResult;->delete()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    monitor-exit p0

    return-void

    .line 28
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/MultiTargetResult;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/MultiTargetResult;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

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
    .line 24
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/MultiTargetResult;->delete()V

    .line 25
    return-void
.end method

.method public getNumPartResults()I
    .locals 2

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTargetResult_getNumPartResults(JLcom/qualcomm/vuforia/MultiTargetResult;)I

    move-result v0

    return v0
.end method

.method public getPartResult(I)Lcom/qualcomm/vuforia/TrackableResult;
    .locals 7
    .param p1, "idx"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v6, 0x0

    .line 61
    iget-wide v4, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

    invoke-static {v4, v5, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTargetResult_getPartResult__SWIG_0(JLcom/qualcomm/vuforia/MultiTargetResult;I)J

    move-result-wide v0

    .line 62
    .local v0, "cPtr":J
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-nez v4, :cond_1

    .line 79
    :cond_0
    :goto_0
    return-object v3

    .line 64
    :cond_1
    new-instance v2, Lcom/qualcomm/vuforia/TrackableResult;

    invoke-direct {v2, v0, v1, v6}, Lcom/qualcomm/vuforia/TrackableResult;-><init>(JZ)V

    .line 66
    .local v2, "tmp":Lcom/qualcomm/vuforia/TrackableResult;
    invoke-static {}, Lcom/qualcomm/vuforia/ImageTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 67
    new-instance v3, Lcom/qualcomm/vuforia/ImageTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ImageTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 68
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/CylinderTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 69
    new-instance v3, Lcom/qualcomm/vuforia/CylinderTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/CylinderTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 70
    :cond_3
    invoke-static {}, Lcom/qualcomm/vuforia/MultiTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 71
    new-instance v3, Lcom/qualcomm/vuforia/MultiTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MultiTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 72
    :cond_4
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 73
    new-instance v3, Lcom/qualcomm/vuforia/ObjectTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ObjectTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 74
    :cond_5
    invoke-static {}, Lcom/qualcomm/vuforia/WordResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 75
    new-instance v3, Lcom/qualcomm/vuforia/WordResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/WordResult;-><init>(JZ)V

    goto :goto_0

    .line 76
    :cond_6
    invoke-static {}, Lcom/qualcomm/vuforia/MarkerResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 77
    new-instance v3, Lcom/qualcomm/vuforia/MarkerResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MarkerResult;-><init>(JZ)V

    goto :goto_0
.end method

.method public getPartResult(Ljava/lang/String;)Lcom/qualcomm/vuforia/TrackableResult;
    .locals 7
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    const/4 v6, 0x0

    .line 84
    iget-wide v4, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

    invoke-static {v4, v5, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTargetResult_getPartResult__SWIG_1(JLcom/qualcomm/vuforia/MultiTargetResult;Ljava/lang/String;)J

    move-result-wide v0

    .line 85
    .local v0, "cPtr":J
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-nez v4, :cond_1

    .line 102
    :cond_0
    :goto_0
    return-object v3

    .line 87
    :cond_1
    new-instance v2, Lcom/qualcomm/vuforia/TrackableResult;

    invoke-direct {v2, v0, v1, v6}, Lcom/qualcomm/vuforia/TrackableResult;-><init>(JZ)V

    .line 89
    .local v2, "tmp":Lcom/qualcomm/vuforia/TrackableResult;
    invoke-static {}, Lcom/qualcomm/vuforia/ImageTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 90
    new-instance v3, Lcom/qualcomm/vuforia/ImageTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ImageTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 91
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/CylinderTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 92
    new-instance v3, Lcom/qualcomm/vuforia/CylinderTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/CylinderTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 93
    :cond_3
    invoke-static {}, Lcom/qualcomm/vuforia/MultiTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 94
    new-instance v3, Lcom/qualcomm/vuforia/MultiTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MultiTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 95
    :cond_4
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 96
    new-instance v3, Lcom/qualcomm/vuforia/ObjectTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ObjectTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 97
    :cond_5
    invoke-static {}, Lcom/qualcomm/vuforia/WordResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 98
    new-instance v3, Lcom/qualcomm/vuforia/WordResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/WordResult;-><init>(JZ)V

    goto :goto_0

    .line 99
    :cond_6
    invoke-static {}, Lcom/qualcomm/vuforia/MarkerResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 100
    new-instance v3, Lcom/qualcomm/vuforia/MarkerResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MarkerResult;-><init>(JZ)V

    goto :goto_0
.end method

.method public getTrackable()Lcom/qualcomm/vuforia/Trackable;
    .locals 4

    .prologue
    .line 52
    new-instance v0, Lcom/qualcomm/vuforia/MultiTarget;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/MultiTargetResult;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTargetResult_getTrackable(JLcom/qualcomm/vuforia/MultiTargetResult;)J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/MultiTarget;-><init>(JZ)V

    return-object v0
.end method

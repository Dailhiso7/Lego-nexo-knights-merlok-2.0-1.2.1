.class public Lcom/qualcomm/vuforia/MultiTarget;
.super Lcom/qualcomm/vuforia/ObjectTarget;
.source "MultiTarget.java"


# instance fields
.field private swigCPtr:J


# direct methods
.method protected constructor <init>(JZ)V
    .locals 3
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-static {p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTarget_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lcom/qualcomm/vuforia/ObjectTarget;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    .line 17
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/MultiTarget;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/MultiTarget;

    .prologue
    .line 20
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    goto :goto_0
.end method

.method public static getClassType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTarget_getClassType()J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Type;-><init>(JZ)V

    return-object v0
.end method


# virtual methods
.method public addPart(Lcom/qualcomm/vuforia/Trackable;)I
    .locals 6
    .param p1, "trackable"    # Lcom/qualcomm/vuforia/Trackable;

    .prologue
    .line 102
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Trackable;->getCPtr(Lcom/qualcomm/vuforia/Trackable;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTarget_addPart(JLcom/qualcomm/vuforia/MultiTarget;JLcom/qualcomm/vuforia/Trackable;)I

    move-result v0

    return v0
.end method

.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 28
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 30
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCMemOwn:Z

    .line 33
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_MultiTarget(J)V

    .line 35
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    .line 37
    :cond_1
    invoke-super {p0}, Lcom/qualcomm/vuforia/ObjectTarget;->delete()V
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/MultiTarget;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/MultiTarget;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/MultiTarget;->delete()V

    .line 25
    return-void
.end method

.method public getNumParts()I
    .locals 2

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTarget_getNumParts(JLcom/qualcomm/vuforia/MultiTarget;)I

    move-result v0

    return v0
.end method

.method public getPart(I)Lcom/qualcomm/vuforia/Trackable;
    .locals 7
    .param p1, "idx"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v6, 0x0

    .line 57
    iget-wide v4, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    invoke-static {v4, v5, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTarget_getPart__SWIG_0(JLcom/qualcomm/vuforia/MultiTarget;I)J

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

.method public getPart(Ljava/lang/String;)Lcom/qualcomm/vuforia/Trackable;
    .locals 7
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    const/4 v6, 0x0

    .line 80
    iget-wide v4, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    invoke-static {v4, v5, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTarget_getPart__SWIG_1(JLcom/qualcomm/vuforia/MultiTarget;Ljava/lang/String;)J

    move-result-wide v0

    .line 81
    .local v0, "cPtr":J
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-nez v4, :cond_1

    .line 98
    :cond_0
    :goto_0
    return-object v3

    .line 83
    :cond_1
    new-instance v2, Lcom/qualcomm/vuforia/Trackable;

    invoke-direct {v2, v0, v1, v6}, Lcom/qualcomm/vuforia/Trackable;-><init>(JZ)V

    .line 85
    .local v2, "tmp":Lcom/qualcomm/vuforia/Trackable;
    invoke-static {}, Lcom/qualcomm/vuforia/ImageTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 86
    new-instance v3, Lcom/qualcomm/vuforia/ImageTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ImageTarget;-><init>(JZ)V

    goto :goto_0

    .line 87
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/CylinderTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 88
    new-instance v3, Lcom/qualcomm/vuforia/CylinderTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/CylinderTarget;-><init>(JZ)V

    goto :goto_0

    .line 89
    :cond_3
    invoke-static {}, Lcom/qualcomm/vuforia/MultiTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 90
    new-instance v3, Lcom/qualcomm/vuforia/MultiTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MultiTarget;-><init>(JZ)V

    goto :goto_0

    .line 91
    :cond_4
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 92
    new-instance v3, Lcom/qualcomm/vuforia/ObjectTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ObjectTarget;-><init>(JZ)V

    goto :goto_0

    .line 93
    :cond_5
    invoke-static {}, Lcom/qualcomm/vuforia/Word;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 94
    new-instance v3, Lcom/qualcomm/vuforia/Word;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/Word;-><init>(JZ)V

    goto :goto_0

    .line 95
    :cond_6
    invoke-static {}, Lcom/qualcomm/vuforia/Marker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 96
    new-instance v3, Lcom/qualcomm/vuforia/Marker;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/Marker;-><init>(JZ)V

    goto :goto_0
.end method

.method public getPartOffset(ILcom/qualcomm/vuforia/Matrix34F;)Z
    .locals 7
    .param p1, "idx"    # I
    .param p2, "offset"    # Lcom/qualcomm/vuforia/Matrix34F;

    .prologue
    .line 114
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    invoke-static {p2}, Lcom/qualcomm/vuforia/Matrix34F;->getCPtr(Lcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v4

    move-object v2, p0

    move v3, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTarget_getPartOffset(JLcom/qualcomm/vuforia/MultiTarget;IJLcom/qualcomm/vuforia/Matrix34F;)Z

    move-result v0

    return v0
.end method

.method public removePart(I)Z
    .locals 2
    .param p1, "idx"    # I

    .prologue
    .line 106
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTarget_removePart(JLcom/qualcomm/vuforia/MultiTarget;I)Z

    move-result v0

    return v0
.end method

.method public setPartOffset(ILcom/qualcomm/vuforia/Matrix34F;)Z
    .locals 7
    .param p1, "idx"    # I
    .param p2, "offset"    # Lcom/qualcomm/vuforia/Matrix34F;

    .prologue
    .line 110
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MultiTarget;->swigCPtr:J

    invoke-static {p2}, Lcom/qualcomm/vuforia/Matrix34F;->getCPtr(Lcom/qualcomm/vuforia/Matrix34F;)J

    move-result-wide v4

    move-object v2, p0

    move v3, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lcom/qualcomm/vuforia/VuforiaJNI;->MultiTarget_setPartOffset(JLcom/qualcomm/vuforia/MultiTarget;IJLcom/qualcomm/vuforia/Matrix34F;)Z

    move-result v0

    return v0
.end method

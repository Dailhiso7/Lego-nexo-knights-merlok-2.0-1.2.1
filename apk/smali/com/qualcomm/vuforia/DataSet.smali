.class public Lcom/qualcomm/vuforia/DataSet;
.super Ljava/lang/Object;
.source "DataSet.java"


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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/DataSet;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    .line 18
    return-void
.end method

.method public static exists(Ljava/lang/String;I)Z
    .locals 1
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "storageType"    # I

    .prologue
    .line 48
    invoke-static {p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->DataSet_exists(Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/DataSet;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/DataSet;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    goto :goto_0
.end method


# virtual methods
.method public createMultiTarget(Ljava/lang/String;)Lcom/qualcomm/vuforia/MultiTarget;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 106
    iget-wide v2, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    invoke-static {v2, v3, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->DataSet_createMultiTarget(JLcom/qualcomm/vuforia/DataSet;Ljava/lang/String;)J

    move-result-wide v0

    .line 107
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/MultiTarget;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/MultiTarget;-><init>(JZ)V

    goto :goto_0
.end method

.method public createTrackable(Lcom/qualcomm/vuforia/TrackableSource;)Lcom/qualcomm/vuforia/Trackable;
    .locals 11
    .param p1, "source"    # Lcom/qualcomm/vuforia/TrackableSource;

    .prologue
    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 84
    iget-wide v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/TrackableSource;->getCPtr(Lcom/qualcomm/vuforia/TrackableSource;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->DataSet_createTrackable(JLcom/qualcomm/vuforia/DataSet;JLcom/qualcomm/vuforia/TrackableSource;)J

    move-result-wide v6

    .line 85
    .local v6, "cPtr":J
    const-wide/16 v0, 0x0

    cmp-long v0, v6, v0

    if-nez v0, :cond_0

    move-object v0, v9

    .line 102
    :goto_0
    return-object v0

    .line 87
    :cond_0
    new-instance v8, Lcom/qualcomm/vuforia/Trackable;

    invoke-direct {v8, v6, v7, v10}, Lcom/qualcomm/vuforia/Trackable;-><init>(JZ)V

    .line 89
    .local v8, "tmp":Lcom/qualcomm/vuforia/Trackable;
    invoke-static {}, Lcom/qualcomm/vuforia/ImageTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 90
    new-instance v0, Lcom/qualcomm/vuforia/ImageTarget;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/ImageTarget;-><init>(JZ)V

    goto :goto_0

    .line 91
    :cond_1
    invoke-static {}, Lcom/qualcomm/vuforia/CylinderTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 92
    new-instance v0, Lcom/qualcomm/vuforia/CylinderTarget;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/CylinderTarget;-><init>(JZ)V

    goto :goto_0

    .line 93
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/MultiTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 94
    new-instance v0, Lcom/qualcomm/vuforia/MultiTarget;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/MultiTarget;-><init>(JZ)V

    goto :goto_0

    .line 95
    :cond_3
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 96
    new-instance v0, Lcom/qualcomm/vuforia/ObjectTarget;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/ObjectTarget;-><init>(JZ)V

    goto :goto_0

    .line 97
    :cond_4
    invoke-static {}, Lcom/qualcomm/vuforia/Word;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 98
    new-instance v0, Lcom/qualcomm/vuforia/Word;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/Word;-><init>(JZ)V

    goto :goto_0

    .line 99
    :cond_5
    invoke-static {}, Lcom/qualcomm/vuforia/Marker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 100
    new-instance v0, Lcom/qualcomm/vuforia/Marker;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/Marker;-><init>(JZ)V

    goto :goto_0

    :cond_6
    move-object v0, v9

    .line 102
    goto :goto_0
.end method

.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 29
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_DataSet(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J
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

.method public destroy(Lcom/qualcomm/vuforia/Trackable;)Z
    .locals 6
    .param p1, "trackable"    # Lcom/qualcomm/vuforia/Trackable;

    .prologue
    .line 111
    iget-wide v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Trackable;->getCPtr(Lcom/qualcomm/vuforia/Trackable;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->DataSet_destroy(JLcom/qualcomm/vuforia/DataSet;JLcom/qualcomm/vuforia/Trackable;)Z

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 41
    const/4 v0, 0x0

    .line 42
    .local v0, "equal":Z
    instance-of v1, p1, Lcom/qualcomm/vuforia/DataSet;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/DataSet;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/DataSet;->delete()V

    .line 26
    return-void
.end method

.method public getNumTrackables()I
    .locals 2

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->DataSet_getNumTrackables(JLcom/qualcomm/vuforia/DataSet;)I

    move-result v0

    return v0
.end method

.method public getTrackable(I)Lcom/qualcomm/vuforia/Trackable;
    .locals 7
    .param p1, "idx"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v6, 0x0

    .line 61
    iget-wide v4, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    invoke-static {v4, v5, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->DataSet_getTrackable(JLcom/qualcomm/vuforia/DataSet;I)J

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
    new-instance v2, Lcom/qualcomm/vuforia/Trackable;

    invoke-direct {v2, v0, v1, v6}, Lcom/qualcomm/vuforia/Trackable;-><init>(JZ)V

    .line 66
    .local v2, "tmp":Lcom/qualcomm/vuforia/Trackable;
    invoke-static {}, Lcom/qualcomm/vuforia/ImageTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 67
    new-instance v3, Lcom/qualcomm/vuforia/ImageTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ImageTarget;-><init>(JZ)V

    goto :goto_0

    .line 68
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/CylinderTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 69
    new-instance v3, Lcom/qualcomm/vuforia/CylinderTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/CylinderTarget;-><init>(JZ)V

    goto :goto_0

    .line 70
    :cond_3
    invoke-static {}, Lcom/qualcomm/vuforia/MultiTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 71
    new-instance v3, Lcom/qualcomm/vuforia/MultiTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MultiTarget;-><init>(JZ)V

    goto :goto_0

    .line 72
    :cond_4
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 73
    new-instance v3, Lcom/qualcomm/vuforia/ObjectTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ObjectTarget;-><init>(JZ)V

    goto :goto_0

    .line 74
    :cond_5
    invoke-static {}, Lcom/qualcomm/vuforia/Word;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 75
    new-instance v3, Lcom/qualcomm/vuforia/Word;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/Word;-><init>(JZ)V

    goto :goto_0

    .line 76
    :cond_6
    invoke-static {}, Lcom/qualcomm/vuforia/Marker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 77
    new-instance v3, Lcom/qualcomm/vuforia/Marker;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/Marker;-><init>(JZ)V

    goto :goto_0
.end method

.method public hasReachedTrackableLimit()Z
    .locals 2

    .prologue
    .line 115
    iget-wide v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->DataSet_hasReachedTrackableLimit(JLcom/qualcomm/vuforia/DataSet;)Z

    move-result v0

    return v0
.end method

.method public isActive()Z
    .locals 2

    .prologue
    .line 119
    iget-wide v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->DataSet_isActive(JLcom/qualcomm/vuforia/DataSet;)Z

    move-result v0

    return v0
.end method

.method public load(Ljava/lang/String;I)Z
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "storageType"    # I

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/DataSet;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->DataSet_load(JLcom/qualcomm/vuforia/DataSet;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.class public Lcom/qualcomm/vuforia/SmartTerrainTrackable;
.super Lcom/qualcomm/vuforia/Trackable;
.source "SmartTerrainTrackable.java"


# instance fields
.field private swigCPtr:J


# direct methods
.method protected constructor <init>(JZ)V
    .locals 3
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-static {p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainTrackable_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lcom/qualcomm/vuforia/Trackable;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    .line 17
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/SmartTerrainTrackable;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/SmartTerrainTrackable;

    .prologue
    .line 20
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    goto :goto_0
.end method

.method public static getClassType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainTrackable_getClassType()J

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
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 30
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCMemOwn:Z

    .line 33
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_SmartTerrainTrackable(J)V

    .line 35
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    .line 37
    :cond_1
    invoke-super {p0}, Lcom/qualcomm/vuforia/Trackable;->delete()V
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/SmartTerrainTrackable;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/SmartTerrainTrackable;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->delete()V

    .line 25
    return-void
.end method

.method public getChild(J)Lcom/qualcomm/vuforia/SmartTerrainTrackable;
    .locals 5
    .param p1, "idx"    # J

    .prologue
    .line 74
    iget-wide v2, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    invoke-static {v2, v3, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainTrackable_getChild(JLcom/qualcomm/vuforia/SmartTerrainTrackable;J)J

    move-result-wide v0

    .line 75
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/SmartTerrainTrackable;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/SmartTerrainTrackable;-><init>(JZ)V

    goto :goto_0
.end method

.method public getChildrenCount()J
    .locals 2

    .prologue
    .line 70
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainTrackable_getChildrenCount(JLcom/qualcomm/vuforia/SmartTerrainTrackable;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getLocalPose()Lcom/qualcomm/vuforia/Matrix34F;
    .locals 4

    .prologue
    .line 61
    new-instance v0, Lcom/qualcomm/vuforia/Matrix34F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainTrackable_getLocalPose(JLcom/qualcomm/vuforia/SmartTerrainTrackable;)J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Matrix34F;-><init>(JZ)V

    return-object v0
.end method

.method public getMesh()Lcom/qualcomm/vuforia/Mesh;
    .locals 4

    .prologue
    .line 52
    iget-wide v2, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainTrackable_getMesh(JLcom/qualcomm/vuforia/SmartTerrainTrackable;)J

    move-result-wide v0

    .line 53
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/Mesh;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/Mesh;-><init>(JZ)V

    goto :goto_0
.end method

.method public getParent()Lcom/qualcomm/vuforia/SmartTerrainTrackable;
    .locals 4

    .prologue
    .line 65
    iget-wide v2, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainTrackable_getParent(JLcom/qualcomm/vuforia/SmartTerrainTrackable;)J

    move-result-wide v0

    .line 66
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/SmartTerrainTrackable;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/SmartTerrainTrackable;-><init>(JZ)V

    goto :goto_0
.end method

.method public getRevision()I
    .locals 2

    .prologue
    .line 57
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainTrackable;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainTrackable_getRevision(JLcom/qualcomm/vuforia/SmartTerrainTrackable;)I

    move-result v0

    return v0
.end method

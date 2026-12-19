.class public Lcom/qualcomm/vuforia/MarkerTracker;
.super Lcom/qualcomm/vuforia/Tracker;
.source "MarkerTracker.java"


# instance fields
.field private swigCPtr:J


# direct methods
.method protected constructor <init>(JZ)V
    .locals 3
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-static {p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->MarkerTracker_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lcom/qualcomm/vuforia/Tracker;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

    .line 17
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/MarkerTracker;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/MarkerTracker;

    .prologue
    .line 20
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

    goto :goto_0
.end method

.method public static getClassType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->MarkerTracker_getClassType()J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Type;-><init>(JZ)V

    return-object v0
.end method


# virtual methods
.method public createFrameMarker(ILjava/lang/String;Lcom/qualcomm/vuforia/Vec2F;)Lcom/qualcomm/vuforia/Marker;
    .locals 10
    .param p1, "markerId"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "size"    # Lcom/qualcomm/vuforia/Vec2F;

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

    invoke-static {p3}, Lcom/qualcomm/vuforia/Vec2F;->getCPtr(Lcom/qualcomm/vuforia/Vec2F;)J

    move-result-wide v5

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move-object v7, p3

    invoke-static/range {v0 .. v7}, Lcom/qualcomm/vuforia/VuforiaJNI;->MarkerTracker_createFrameMarker(JLcom/qualcomm/vuforia/MarkerTracker;ILjava/lang/String;JLcom/qualcomm/vuforia/Vec2F;)J

    move-result-wide v8

    .line 53
    .local v8, "cPtr":J
    const-wide/16 v0, 0x0

    cmp-long v0, v8, v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/qualcomm/vuforia/Marker;

    const/4 v1, 0x0

    invoke-direct {v0, v8, v9, v1}, Lcom/qualcomm/vuforia/Marker;-><init>(JZ)V

    goto :goto_0
.end method

.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 28
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 30
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCMemOwn:Z

    .line 33
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_MarkerTracker(J)V

    .line 35
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

    .line 37
    :cond_1
    invoke-super {p0}, Lcom/qualcomm/vuforia/Tracker;->delete()V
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

.method public destroyMarker(Lcom/qualcomm/vuforia/Marker;)Z
    .locals 6
    .param p1, "marker"    # Lcom/qualcomm/vuforia/Marker;

    .prologue
    .line 57
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Marker;->getCPtr(Lcom/qualcomm/vuforia/Marker;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->MarkerTracker_destroyMarker(JLcom/qualcomm/vuforia/MarkerTracker;JLcom/qualcomm/vuforia/Marker;)Z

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
    instance-of v1, p1, Lcom/qualcomm/vuforia/MarkerTracker;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/MarkerTracker;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/MarkerTracker;->delete()V

    .line 25
    return-void
.end method

.method public getMarker(I)Lcom/qualcomm/vuforia/Marker;
    .locals 4
    .param p1, "idx"    # I

    .prologue
    .line 65
    iget-wide v2, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

    invoke-static {v2, v3, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->MarkerTracker_getMarker(JLcom/qualcomm/vuforia/MarkerTracker;I)J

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
    new-instance v2, Lcom/qualcomm/vuforia/Marker;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/Marker;-><init>(JZ)V

    goto :goto_0
.end method

.method public getNumMarkers()I
    .locals 2

    .prologue
    .line 61
    iget-wide v0, p0, Lcom/qualcomm/vuforia/MarkerTracker;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->MarkerTracker_getNumMarkers(JLcom/qualcomm/vuforia/MarkerTracker;)I

    move-result v0

    return v0
.end method

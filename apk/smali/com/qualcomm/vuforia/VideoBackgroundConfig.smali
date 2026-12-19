.class public Lcom/qualcomm/vuforia/VideoBackgroundConfig;
.super Ljava/lang/Object;
.source "VideoBackgroundConfig.java"


# instance fields
.field protected swigCMemOwn:Z

.field private swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    .line 48
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_VideoBackgroundConfig()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/VideoBackgroundConfig;-><init>(JZ)V

    .line 49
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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/VideoBackgroundConfig;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/VideoBackgroundConfig;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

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
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_VideoBackgroundConfig(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/VideoBackgroundConfig;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/VideoBackgroundConfig;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->delete()V

    .line 26
    return-void
.end method

.method public getEnabled()Z
    .locals 2

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->VideoBackgroundConfig_Enabled_get(JLcom/qualcomm/vuforia/VideoBackgroundConfig;)Z

    move-result v0

    return v0
.end method

.method public getPosition()Lcom/qualcomm/vuforia/Vec2I;
    .locals 4

    .prologue
    .line 72
    iget-wide v2, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->VideoBackgroundConfig_Position_get(JLcom/qualcomm/vuforia/VideoBackgroundConfig;)J

    move-result-wide v0

    .line 73
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/Vec2I;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/Vec2I;-><init>(JZ)V

    goto :goto_0
.end method

.method public getReflection()I
    .locals 2

    .prologue
    .line 90
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->VideoBackgroundConfig_Reflection_get(JLcom/qualcomm/vuforia/VideoBackgroundConfig;)I

    move-result v0

    return v0
.end method

.method public getSize()Lcom/qualcomm/vuforia/Vec2I;
    .locals 4

    .prologue
    .line 81
    iget-wide v2, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->VideoBackgroundConfig_Size_get(JLcom/qualcomm/vuforia/VideoBackgroundConfig;)J

    move-result-wide v0

    .line 82
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/Vec2I;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/Vec2I;-><init>(JZ)V

    goto :goto_0
.end method

.method public getSynchronous()Z
    .locals 2

    .prologue
    .line 64
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->VideoBackgroundConfig_Synchronous_get(JLcom/qualcomm/vuforia/VideoBackgroundConfig;)Z

    move-result v0

    return v0
.end method

.method public setEnabled(Z)V
    .locals 2
    .param p1, "value"    # Z

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->VideoBackgroundConfig_Enabled_set(JLcom/qualcomm/vuforia/VideoBackgroundConfig;Z)V

    .line 53
    return-void
.end method

.method public setPosition(Lcom/qualcomm/vuforia/Vec2I;)V
    .locals 6
    .param p1, "value"    # Lcom/qualcomm/vuforia/Vec2I;

    .prologue
    .line 68
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Vec2I;->getCPtr(Lcom/qualcomm/vuforia/Vec2I;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->VideoBackgroundConfig_Position_set(JLcom/qualcomm/vuforia/VideoBackgroundConfig;JLcom/qualcomm/vuforia/Vec2I;)V

    .line 69
    return-void
.end method

.method public setReflection(I)V
    .locals 2
    .param p1, "value"    # I

    .prologue
    .line 86
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->VideoBackgroundConfig_Reflection_set(JLcom/qualcomm/vuforia/VideoBackgroundConfig;I)V

    .line 87
    return-void
.end method

.method public setSize(Lcom/qualcomm/vuforia/Vec2I;)V
    .locals 6
    .param p1, "value"    # Lcom/qualcomm/vuforia/Vec2I;

    .prologue
    .line 77
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Vec2I;->getCPtr(Lcom/qualcomm/vuforia/Vec2I;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->VideoBackgroundConfig_Size_set(JLcom/qualcomm/vuforia/VideoBackgroundConfig;JLcom/qualcomm/vuforia/Vec2I;)V

    .line 78
    return-void
.end method

.method public setSynchronous(Z)V
    .locals 2
    .param p1, "value"    # Z

    .prologue
    .line 60
    iget-wide v0, p0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->VideoBackgroundConfig_Synchronous_set(JLcom/qualcomm/vuforia/VideoBackgroundConfig;Z)V

    .line 61
    return-void
.end method

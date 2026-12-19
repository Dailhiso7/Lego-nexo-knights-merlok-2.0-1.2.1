.class public Lcom/qualcomm/vuforia/TrackableResult;
.super Ljava/lang/Object;
.source "TrackableResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qualcomm/vuforia/TrackableResult$STATUS;
    }
.end annotation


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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/TrackableResult;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/TrackableResult;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

    goto :goto_0
.end method

.method public static getClassType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->TrackableResult_getClassType()J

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

    .line 29
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_TrackableResult(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/TrackableResult;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/TrackableResult;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/TrackableResult;->delete()V

    .line 26
    return-void
.end method

.method public getPose()Lcom/qualcomm/vuforia/Matrix34F;
    .locals 4

    .prologue
    .line 87
    new-instance v0, Lcom/qualcomm/vuforia/Matrix34F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TrackableResult_getPose(JLcom/qualcomm/vuforia/TrackableResult;)J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Matrix34F;-><init>(JZ)V

    return-object v0
.end method

.method public getStatus()I
    .locals 2

    .prologue
    .line 60
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TrackableResult_getStatus(JLcom/qualcomm/vuforia/TrackableResult;)I

    move-result v0

    return v0
.end method

.method public getTrackable()Lcom/qualcomm/vuforia/Trackable;
    .locals 7

    .prologue
    const/4 v3, 0x0

    const/4 v6, 0x0

    .line 65
    iget-wide v4, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

    invoke-static {v4, v5, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TrackableResult_getTrackable(JLcom/qualcomm/vuforia/TrackableResult;)J

    move-result-wide v0

    .line 66
    .local v0, "cPtr":J
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-nez v4, :cond_1

    .line 83
    :cond_0
    :goto_0
    return-object v3

    .line 68
    :cond_1
    new-instance v2, Lcom/qualcomm/vuforia/Trackable;

    invoke-direct {v2, v0, v1, v6}, Lcom/qualcomm/vuforia/Trackable;-><init>(JZ)V

    .line 70
    .local v2, "tmp":Lcom/qualcomm/vuforia/Trackable;
    invoke-static {}, Lcom/qualcomm/vuforia/ImageTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 71
    new-instance v3, Lcom/qualcomm/vuforia/ImageTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ImageTarget;-><init>(JZ)V

    goto :goto_0

    .line 72
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/CylinderTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 73
    new-instance v3, Lcom/qualcomm/vuforia/CylinderTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/CylinderTarget;-><init>(JZ)V

    goto :goto_0

    .line 74
    :cond_3
    invoke-static {}, Lcom/qualcomm/vuforia/MultiTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 75
    new-instance v3, Lcom/qualcomm/vuforia/MultiTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MultiTarget;-><init>(JZ)V

    goto :goto_0

    .line 76
    :cond_4
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 77
    new-instance v3, Lcom/qualcomm/vuforia/ObjectTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ObjectTarget;-><init>(JZ)V

    goto :goto_0

    .line 78
    :cond_5
    invoke-static {}, Lcom/qualcomm/vuforia/Word;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 79
    new-instance v3, Lcom/qualcomm/vuforia/Word;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/Word;-><init>(JZ)V

    goto :goto_0

    .line 80
    :cond_6
    invoke-static {}, Lcom/qualcomm/vuforia/Marker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 81
    new-instance v3, Lcom/qualcomm/vuforia/Marker;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/Marker;-><init>(JZ)V

    goto :goto_0
.end method

.method public getType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 52
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TrackableResult_getType(JLcom/qualcomm/vuforia/TrackableResult;)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Type;-><init>(JZ)V

    return-object v0
.end method

.method public isOfType(Lcom/qualcomm/vuforia/Type;)Z
    .locals 6
    .param p1, "type"    # Lcom/qualcomm/vuforia/Type;

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackableResult;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Type;->getCPtr(Lcom/qualcomm/vuforia/Type;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->TrackableResult_isOfType(JLcom/qualcomm/vuforia/TrackableResult;JLcom/qualcomm/vuforia/Type;)Z

    move-result v0

    return v0
.end method

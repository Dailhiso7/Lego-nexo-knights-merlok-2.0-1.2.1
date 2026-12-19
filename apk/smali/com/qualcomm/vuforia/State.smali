.class public Lcom/qualcomm/vuforia/State;
.super Ljava/lang/Object;
.source "State.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private mFrame:Lcom/qualcomm/vuforia/Frame;

.field private mFrameMutex:Ljava/lang/Object;

.field protected swigCMemOwn:Z

.field private swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    .line 80
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_State__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/State;-><init>(JZ)V

    .line 81
    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 1
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qualcomm/vuforia/State;->mFrame:Lcom/qualcomm/vuforia/Frame;

    .line 77
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/qualcomm/vuforia/State;->mFrameMutex:Ljava/lang/Object;

    .line 16
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/State;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    .line 18
    return-void
.end method

.method public constructor <init>(Lcom/qualcomm/vuforia/State;)V
    .locals 3
    .param p1, "other"    # Lcom/qualcomm/vuforia/State;

    .prologue
    .line 84
    invoke-static {p1}, Lcom/qualcomm/vuforia/State;->getCPtr(Lcom/qualcomm/vuforia/State;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_State__SWIG_1(JLcom/qualcomm/vuforia/State;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/State;-><init>(JZ)V

    .line 85
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/State;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/State;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    goto :goto_0
.end method


# virtual methods
.method public clone()Lcom/qualcomm/vuforia/State;
    .locals 1

    .prologue
    .line 63
    new-instance v0, Lcom/qualcomm/vuforia/State;

    invoke-direct {v0, p0}, Lcom/qualcomm/vuforia/State;-><init>(Lcom/qualcomm/vuforia/State;)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .prologue
    .line 11
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/State;->clone()Lcom/qualcomm/vuforia/State;

    move-result-object v0

    return-object v0
.end method

.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 29
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_2

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/State;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/State;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_State(J)V

    .line 37
    :cond_0
    iget-object v1, p0, Lcom/qualcomm/vuforia/State;->mFrameMutex:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 39
    :try_start_1
    iget-object v0, p0, Lcom/qualcomm/vuforia/State;->mFrame:Lcom/qualcomm/vuforia/Frame;

    if-eqz v0, :cond_1

    .line 41
    iget-object v0, p0, Lcom/qualcomm/vuforia/State;->mFrame:Lcom/qualcomm/vuforia/Frame;

    invoke-virtual {v0}, Lcom/qualcomm/vuforia/Frame;->delete()V

    .line 42
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qualcomm/vuforia/State;->mFrame:Lcom/qualcomm/vuforia/Frame;

    .line 44
    :cond_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    const-wide/16 v0, 0x0

    :try_start_2
    iput-wide v0, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 48
    :cond_2
    monitor-exit p0

    return-void

    .line 44
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 29
    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 67
    const/4 v0, 0x0

    .line 68
    .local v0, "equal":Z
    instance-of v1, p1, Lcom/qualcomm/vuforia/State;

    if-eqz v1, :cond_0

    .line 69
    check-cast p1, Lcom/qualcomm/vuforia/State;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_1

    const/4 v0, 0x1

    .line 70
    :cond_0
    :goto_0
    return v0

    .line 69
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected finalize()V
    .locals 0

    .prologue
    .line 25
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/State;->delete()V

    .line 26
    return-void
.end method

.method public getFrame()Lcom/qualcomm/vuforia/Frame;
    .locals 5

    .prologue
    .line 89
    iget-object v1, p0, Lcom/qualcomm/vuforia/State;->mFrameMutex:Ljava/lang/Object;

    monitor-enter v1

    .line 91
    :try_start_0
    iget-object v0, p0, Lcom/qualcomm/vuforia/State;->mFrame:Lcom/qualcomm/vuforia/Frame;

    if-nez v0, :cond_0

    .line 92
    new-instance v0, Lcom/qualcomm/vuforia/Frame;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->State_getFrame(JLcom/qualcomm/vuforia/State;)J

    move-result-wide v2

    const/4 v4, 0x1

    invoke-direct {v0, v2, v3, v4}, Lcom/qualcomm/vuforia/Frame;-><init>(JZ)V

    iput-object v0, p0, Lcom/qualcomm/vuforia/State;->mFrame:Lcom/qualcomm/vuforia/Frame;

    .line 93
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    iget-object v0, p0, Lcom/qualcomm/vuforia/State;->mFrame:Lcom/qualcomm/vuforia/Frame;

    return-object v0

    .line 93
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getNumTrackableResults()I
    .locals 2

    .prologue
    .line 125
    iget-wide v0, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->State_getNumTrackableResults(JLcom/qualcomm/vuforia/State;)I

    move-result v0

    return v0
.end method

.method public getNumTrackables()I
    .locals 2

    .prologue
    .line 98
    iget-wide v0, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->State_getNumTrackables(JLcom/qualcomm/vuforia/State;)I

    move-result v0

    return v0
.end method

.method public getTrackable(I)Lcom/qualcomm/vuforia/Trackable;
    .locals 7
    .param p1, "idx"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v6, 0x0

    .line 103
    iget-wide v4, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    invoke-static {v4, v5, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->State_getTrackable(JLcom/qualcomm/vuforia/State;I)J

    move-result-wide v0

    .line 104
    .local v0, "cPtr":J
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-nez v4, :cond_1

    .line 121
    :cond_0
    :goto_0
    return-object v3

    .line 106
    :cond_1
    new-instance v2, Lcom/qualcomm/vuforia/Trackable;

    invoke-direct {v2, v0, v1, v6}, Lcom/qualcomm/vuforia/Trackable;-><init>(JZ)V

    .line 108
    .local v2, "tmp":Lcom/qualcomm/vuforia/Trackable;
    invoke-static {}, Lcom/qualcomm/vuforia/ImageTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 109
    new-instance v3, Lcom/qualcomm/vuforia/ImageTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ImageTarget;-><init>(JZ)V

    goto :goto_0

    .line 110
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/CylinderTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 111
    new-instance v3, Lcom/qualcomm/vuforia/CylinderTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/CylinderTarget;-><init>(JZ)V

    goto :goto_0

    .line 112
    :cond_3
    invoke-static {}, Lcom/qualcomm/vuforia/MultiTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 113
    new-instance v3, Lcom/qualcomm/vuforia/MultiTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MultiTarget;-><init>(JZ)V

    goto :goto_0

    .line 114
    :cond_4
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTarget;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 115
    new-instance v3, Lcom/qualcomm/vuforia/ObjectTarget;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ObjectTarget;-><init>(JZ)V

    goto :goto_0

    .line 116
    :cond_5
    invoke-static {}, Lcom/qualcomm/vuforia/Word;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 117
    new-instance v3, Lcom/qualcomm/vuforia/Word;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/Word;-><init>(JZ)V

    goto :goto_0

    .line 118
    :cond_6
    invoke-static {}, Lcom/qualcomm/vuforia/Marker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/Trackable;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 119
    new-instance v3, Lcom/qualcomm/vuforia/Marker;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/Marker;-><init>(JZ)V

    goto :goto_0
.end method

.method public getTrackableResult(I)Lcom/qualcomm/vuforia/TrackableResult;
    .locals 7
    .param p1, "idx"    # I

    .prologue
    const/4 v3, 0x0

    const/4 v6, 0x0

    .line 130
    iget-wide v4, p0, Lcom/qualcomm/vuforia/State;->swigCPtr:J

    invoke-static {v4, v5, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->State_getTrackableResult(JLcom/qualcomm/vuforia/State;I)J

    move-result-wide v0

    .line 131
    .local v0, "cPtr":J
    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-nez v4, :cond_1

    .line 148
    :cond_0
    :goto_0
    return-object v3

    .line 133
    :cond_1
    new-instance v2, Lcom/qualcomm/vuforia/TrackableResult;

    invoke-direct {v2, v0, v1, v6}, Lcom/qualcomm/vuforia/TrackableResult;-><init>(JZ)V

    .line 135
    .local v2, "tmp":Lcom/qualcomm/vuforia/TrackableResult;
    invoke-static {}, Lcom/qualcomm/vuforia/ImageTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 136
    new-instance v3, Lcom/qualcomm/vuforia/ImageTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ImageTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 137
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/CylinderTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 138
    new-instance v3, Lcom/qualcomm/vuforia/CylinderTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/CylinderTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 139
    :cond_3
    invoke-static {}, Lcom/qualcomm/vuforia/MultiTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 140
    new-instance v3, Lcom/qualcomm/vuforia/MultiTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MultiTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 141
    :cond_4
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTargetResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 142
    new-instance v3, Lcom/qualcomm/vuforia/ObjectTargetResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/ObjectTargetResult;-><init>(JZ)V

    goto :goto_0

    .line 143
    :cond_5
    invoke-static {}, Lcom/qualcomm/vuforia/WordResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 144
    new-instance v3, Lcom/qualcomm/vuforia/WordResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/WordResult;-><init>(JZ)V

    goto :goto_0

    .line 145
    :cond_6
    invoke-static {}, Lcom/qualcomm/vuforia/MarkerResult;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/qualcomm/vuforia/TrackableResult;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 146
    new-instance v3, Lcom/qualcomm/vuforia/MarkerResult;

    invoke-direct {v3, v0, v1, v6}, Lcom/qualcomm/vuforia/MarkerResult;-><init>(JZ)V

    goto :goto_0
.end method

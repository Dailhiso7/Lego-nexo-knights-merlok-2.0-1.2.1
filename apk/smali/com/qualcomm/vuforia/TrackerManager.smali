.class public Lcom/qualcomm/vuforia/TrackerManager;
.super Ljava/lang/Object;
.source "TrackerManager.java"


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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/TrackerManager;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/TrackerManager;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCPtr:J

    goto :goto_0
.end method

.method public static getInstance()Lcom/qualcomm/vuforia/TrackerManager;
    .locals 4

    .prologue
    .line 48
    invoke-static {}, Lcom/qualcomm/vuforia/Vuforia;->wasInitializedJava()Z

    move-result v0

    if-nez v0, :cond_0

    .line 49
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Use of the Java Vuforia APIs requires initalization via the com.qualcomm.vuforia.Vuforia class"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 50
    :cond_0
    new-instance v0, Lcom/qualcomm/vuforia/TrackerManager;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->TrackerManager_getInstance()J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/TrackerManager;-><init>(JZ)V

    return-object v0
.end method


# virtual methods
.method public deinitTracker(Lcom/qualcomm/vuforia/Type;)Z
    .locals 6
    .param p1, "type"    # Lcom/qualcomm/vuforia/Type;

    .prologue
    .line 88
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Type;->getCPtr(Lcom/qualcomm/vuforia/Type;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->TrackerManager_deinitTracker(JLcom/qualcomm/vuforia/TrackerManager;JLcom/qualcomm/vuforia/Type;)Z

    move-result v0

    return v0
.end method

.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 29
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_TrackerManager(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCPtr:J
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/TrackerManager;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/TrackerManager;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/TrackerManager;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/TrackerManager;->delete()V

    .line 26
    return-void
.end method

.method public getTracker(Lcom/qualcomm/vuforia/Type;)Lcom/qualcomm/vuforia/Tracker;
    .locals 11
    .param p1, "type"    # Lcom/qualcomm/vuforia/Type;

    .prologue
    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 72
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Type;->getCPtr(Lcom/qualcomm/vuforia/Type;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->TrackerManager_getTracker(JLcom/qualcomm/vuforia/TrackerManager;JLcom/qualcomm/vuforia/Type;)J

    move-result-wide v6

    .line 73
    .local v6, "cPtr":J
    const-wide/16 v0, 0x0

    cmp-long v0, v6, v0

    if-nez v0, :cond_0

    move-object v0, v9

    .line 84
    :goto_0
    return-object v0

    .line 75
    :cond_0
    new-instance v8, Lcom/qualcomm/vuforia/Tracker;

    invoke-direct {v8, v6, v7, v10}, Lcom/qualcomm/vuforia/Tracker;-><init>(JZ)V

    .line 77
    .local v8, "tmp":Lcom/qualcomm/vuforia/Tracker;
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTracker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Tracker;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 78
    new-instance v0, Lcom/qualcomm/vuforia/ObjectTracker;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/ObjectTracker;-><init>(JZ)V

    goto :goto_0

    .line 79
    :cond_1
    invoke-static {}, Lcom/qualcomm/vuforia/TextTracker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Tracker;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 80
    new-instance v0, Lcom/qualcomm/vuforia/TextTracker;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/TextTracker;-><init>(JZ)V

    goto :goto_0

    .line 81
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/MarkerTracker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Tracker;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 82
    new-instance v0, Lcom/qualcomm/vuforia/MarkerTracker;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/MarkerTracker;-><init>(JZ)V

    goto :goto_0

    :cond_3
    move-object v0, v9

    .line 84
    goto :goto_0
.end method

.method public initTracker(Lcom/qualcomm/vuforia/Type;)Lcom/qualcomm/vuforia/Tracker;
    .locals 11
    .param p1, "type"    # Lcom/qualcomm/vuforia/Type;

    .prologue
    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 55
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TrackerManager;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Type;->getCPtr(Lcom/qualcomm/vuforia/Type;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->TrackerManager_initTracker(JLcom/qualcomm/vuforia/TrackerManager;JLcom/qualcomm/vuforia/Type;)J

    move-result-wide v6

    .line 56
    .local v6, "cPtr":J
    const-wide/16 v0, 0x0

    cmp-long v0, v6, v0

    if-nez v0, :cond_0

    move-object v0, v9

    .line 67
    :goto_0
    return-object v0

    .line 58
    :cond_0
    new-instance v8, Lcom/qualcomm/vuforia/Tracker;

    invoke-direct {v8, v6, v7, v10}, Lcom/qualcomm/vuforia/Tracker;-><init>(JZ)V

    .line 60
    .local v8, "tmp":Lcom/qualcomm/vuforia/Tracker;
    invoke-static {}, Lcom/qualcomm/vuforia/ObjectTracker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Tracker;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 61
    new-instance v0, Lcom/qualcomm/vuforia/ObjectTracker;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/ObjectTracker;-><init>(JZ)V

    goto :goto_0

    .line 62
    :cond_1
    invoke-static {}, Lcom/qualcomm/vuforia/TextTracker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Tracker;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 63
    new-instance v0, Lcom/qualcomm/vuforia/TextTracker;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/TextTracker;-><init>(JZ)V

    goto :goto_0

    .line 64
    :cond_2
    invoke-static {}, Lcom/qualcomm/vuforia/MarkerTracker;->getClassType()Lcom/qualcomm/vuforia/Type;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/qualcomm/vuforia/Tracker;->isOfType(Lcom/qualcomm/vuforia/Type;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 65
    new-instance v0, Lcom/qualcomm/vuforia/MarkerTracker;

    invoke-direct {v0, v6, v7, v10}, Lcom/qualcomm/vuforia/MarkerTracker;-><init>(JZ)V

    goto :goto_0

    :cond_3
    move-object v0, v9

    .line 67
    goto :goto_0
.end method

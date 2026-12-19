.class public Lcom/qualcomm/vuforia/TargetFinder;
.super Ljava/lang/Object;
.source "TargetFinder.java"


# static fields
.field public static final INIT_DEFAULT:I = 0x0

.field public static final INIT_ERROR_NO_NETWORK_CONNECTION:I = -0x1

.field public static final INIT_ERROR_SERVICE_NOT_AVAILABLE:I = -0x2

.field public static final INIT_RUNNING:I = 0x1

.field public static final INIT_SUCCESS:I = 0x2

.field public static final UPDATE_ERROR_AUTHORIZATION_FAILED:I = -0x1

.field public static final UPDATE_ERROR_BAD_FRAME_QUALITY:I = -0x5

.field public static final UPDATE_ERROR_NO_NETWORK_CONNECTION:I = -0x3

.field public static final UPDATE_ERROR_PROJECT_SUSPENDED:I = -0x2

.field public static final UPDATE_ERROR_REQUEST_TIMEOUT:I = -0x8

.field public static final UPDATE_ERROR_SERVICE_NOT_AVAILABLE:I = -0x4

.field public static final UPDATE_ERROR_TIMESTAMP_OUT_OF_RANGE:I = -0x7

.field public static final UPDATE_ERROR_UPDATE_SDK:I = -0x6

.field public static final UPDATE_NO_MATCH:I = 0x0

.field public static final UPDATE_NO_REQUEST:I = 0x1

.field public static final UPDATE_RESULTS_AVAILABLE:I = 0x2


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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/TargetFinder;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/TargetFinder;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    goto :goto_0
.end method


# virtual methods
.method public clearTrackables()V
    .locals 2

    .prologue
    .line 94
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_clearTrackables(JLcom/qualcomm/vuforia/TargetFinder;)V

    .line 95
    return-void
.end method

.method public deinit()Z
    .locals 2

    .prologue
    .line 60
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_deinit(JLcom/qualcomm/vuforia/TargetFinder;)Z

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
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_TargetFinder(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J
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

.method public enableTracking(Lcom/qualcomm/vuforia/TargetSearchResult;)Lcom/qualcomm/vuforia/ImageTarget;
    .locals 8
    .param p1, "result"    # Lcom/qualcomm/vuforia/TargetSearchResult;

    .prologue
    .line 89
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/TargetSearchResult;->getCPtr(Lcom/qualcomm/vuforia/TargetSearchResult;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_enableTracking(JLcom/qualcomm/vuforia/TargetFinder;JLcom/qualcomm/vuforia/TargetSearchResult;)J

    move-result-wide v6

    .line 90
    .local v6, "cPtr":J
    const-wide/16 v0, 0x0

    cmp-long v0, v6, v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/qualcomm/vuforia/ImageTarget;

    const/4 v1, 0x0

    invoke-direct {v0, v6, v7, v1}, Lcom/qualcomm/vuforia/ImageTarget;-><init>(JZ)V

    goto :goto_0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 41
    const/4 v0, 0x0

    .line 42
    .local v0, "equal":Z
    instance-of v1, p1, Lcom/qualcomm/vuforia/TargetFinder;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/TargetFinder;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/TargetFinder;->delete()V

    .line 26
    return-void
.end method

.method public getImageTarget(I)Lcom/qualcomm/vuforia/ImageTarget;
    .locals 4
    .param p1, "idx"    # I

    .prologue
    .line 102
    iget-wide v2, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v2, v3, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_getImageTarget(JLcom/qualcomm/vuforia/TargetFinder;I)J

    move-result-wide v0

    .line 103
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/ImageTarget;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/ImageTarget;-><init>(JZ)V

    goto :goto_0
.end method

.method public getInitState()I
    .locals 2

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_getInitState(JLcom/qualcomm/vuforia/TargetFinder;)I

    move-result v0

    return v0
.end method

.method public getNumImageTargets()I
    .locals 2

    .prologue
    .line 98
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_getNumImageTargets(JLcom/qualcomm/vuforia/TargetFinder;)I

    move-result v0

    return v0
.end method

.method public getResult(I)Lcom/qualcomm/vuforia/TargetSearchResult;
    .locals 4
    .param p1, "idx"    # I

    .prologue
    .line 84
    iget-wide v2, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v2, v3, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_getResult(JLcom/qualcomm/vuforia/TargetFinder;I)J

    move-result-wide v0

    .line 85
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/TargetSearchResult;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/TargetSearchResult;-><init>(JZ)V

    goto :goto_0
.end method

.method public getResultCount()I
    .locals 2

    .prologue
    .line 80
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_getResultCount(JLcom/qualcomm/vuforia/TargetFinder;)I

    move-result v0

    return v0
.end method

.method public isRequesting()Z
    .locals 2

    .prologue
    .line 72
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_isRequesting(JLcom/qualcomm/vuforia/TargetFinder;)Z

    move-result v0

    return v0
.end method

.method public setUIPointColor(FFF)V
    .locals 6
    .param p1, "r"    # F
    .param p2, "g"    # F
    .param p3, "b"    # F

    .prologue
    .line 111
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_setUIPointColor(JLcom/qualcomm/vuforia/TargetFinder;FFF)V

    .line 112
    return-void
.end method

.method public setUIScanlineColor(FFF)V
    .locals 6
    .param p1, "r"    # F
    .param p2, "g"    # F
    .param p3, "b"    # F

    .prologue
    .line 107
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_setUIScanlineColor(JLcom/qualcomm/vuforia/TargetFinder;FFF)V

    .line 108
    return-void
.end method

.method public startInit(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2
    .param p1, "userAuth"    # Ljava/lang/String;
    .param p2, "secretAuth"    # Ljava/lang/String;

    .prologue
    .line 48
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_startInit(JLcom/qualcomm/vuforia/TargetFinder;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public startRecognition()Z
    .locals 2

    .prologue
    .line 64
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_startRecognition(JLcom/qualcomm/vuforia/TargetFinder;)Z

    move-result v0

    return v0
.end method

.method public stop()Z
    .locals 2

    .prologue
    .line 68
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_stop(JLcom/qualcomm/vuforia/TargetFinder;)Z

    move-result v0

    return v0
.end method

.method public updateSearchResults()I
    .locals 2

    .prologue
    .line 76
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_updateSearchResults(JLcom/qualcomm/vuforia/TargetFinder;)I

    move-result v0

    return v0
.end method

.method public waitUntilInitFinished()V
    .locals 2

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/qualcomm/vuforia/TargetFinder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->TargetFinder_waitUntilInitFinished(JLcom/qualcomm/vuforia/TargetFinder;)V

    .line 57
    return-void
.end method

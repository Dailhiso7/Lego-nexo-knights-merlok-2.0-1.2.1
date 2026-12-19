.class public Lcom/qualcomm/vuforia/ImageTargetBuilder;
.super Ljava/lang/Object;
.source "ImageTargetBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qualcomm/vuforia/ImageTargetBuilder$FRAME_QUALITY;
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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/ImageTargetBuilder;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/ImageTargetBuilder;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J

    goto :goto_0
.end method


# virtual methods
.method public build(Ljava/lang/String;F)Z
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "sceneSizeWidth"    # F

    .prologue
    .line 44
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTargetBuilder_build(JLcom/qualcomm/vuforia/ImageTargetBuilder;Ljava/lang/String;F)Z

    move-result v0

    return v0
.end method

.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 25
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 27
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCMemOwn:Z

    .line 30
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "C++ destructor does not have public access"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 32
    :cond_0
    const-wide/16 v0, 0x0

    :try_start_1
    iput-wide v0, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 34
    :cond_1
    monitor-exit p0

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 37
    const/4 v0, 0x0

    .line 38
    .local v0, "equal":Z
    instance-of v1, p1, Lcom/qualcomm/vuforia/ImageTargetBuilder;

    if-eqz v1, :cond_0

    .line 39
    check-cast p1, Lcom/qualcomm/vuforia/ImageTargetBuilder;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_1

    const/4 v0, 0x1

    .line 40
    :cond_0
    :goto_0
    return v0

    .line 39
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getFrameQuality()I
    .locals 2

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTargetBuilder_getFrameQuality(JLcom/qualcomm/vuforia/ImageTargetBuilder;)I

    move-result v0

    return v0
.end method

.method public getTrackableSource()Lcom/qualcomm/vuforia/TrackableSource;
    .locals 4

    .prologue
    .line 60
    iget-wide v2, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTargetBuilder_getTrackableSource(JLcom/qualcomm/vuforia/ImageTargetBuilder;)J

    move-result-wide v0

    .line 61
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/TrackableSource;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/TrackableSource;-><init>(JZ)V

    goto :goto_0
.end method

.method public startScan()V
    .locals 2

    .prologue
    .line 48
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTargetBuilder_startScan(JLcom/qualcomm/vuforia/ImageTargetBuilder;)V

    .line 49
    return-void
.end method

.method public stopScan()V
    .locals 2

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTargetBuilder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTargetBuilder_stopScan(JLcom/qualcomm/vuforia/ImageTargetBuilder;)V

    .line 53
    return-void
.end method

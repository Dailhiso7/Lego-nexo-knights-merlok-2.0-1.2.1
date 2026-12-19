.class public Lcom/qualcomm/vuforia/Reconstruction;
.super Ljava/lang/Object;
.source "Reconstruction.java"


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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/Reconstruction;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/Reconstruction;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    goto :goto_0
.end method

.method public static getClassType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 44
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->Reconstruction_getClassType()J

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

    .line 25
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 27
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 29
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCMemOwn:Z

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
    iput-wide v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/Reconstruction;

    if-eqz v1, :cond_0

    .line 39
    check-cast p1, Lcom/qualcomm/vuforia/Reconstruction;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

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

.method public getMaximumArea(Lcom/qualcomm/vuforia/Rectangle;)Z
    .locals 6
    .param p1, "rect"    # Lcom/qualcomm/vuforia/Rectangle;

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Rectangle;->getCPtr(Lcom/qualcomm/vuforia/Rectangle;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->Reconstruction_getMaximumArea(JLcom/qualcomm/vuforia/Reconstruction;JLcom/qualcomm/vuforia/Rectangle;)Z

    move-result v0

    return v0
.end method

.method public getType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Reconstruction_getType(JLcom/qualcomm/vuforia/Reconstruction;)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Type;-><init>(JZ)V

    return-object v0
.end method

.method public isReconstructing()Z
    .locals 2

    .prologue
    .line 76
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Reconstruction_isReconstructing(JLcom/qualcomm/vuforia/Reconstruction;)Z

    move-result v0

    return v0
.end method

.method public reset()Z
    .locals 2

    .prologue
    .line 72
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Reconstruction_reset(JLcom/qualcomm/vuforia/Reconstruction;)Z

    move-result v0

    return v0
.end method

.method public setMaximumArea(Lcom/qualcomm/vuforia/Rectangle;)Z
    .locals 6
    .param p1, "rect"    # Lcom/qualcomm/vuforia/Rectangle;

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Rectangle;->getCPtr(Lcom/qualcomm/vuforia/Rectangle;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->Reconstruction_setMaximumArea(JLcom/qualcomm/vuforia/Reconstruction;JLcom/qualcomm/vuforia/Rectangle;)Z

    move-result v0

    return v0
.end method

.method public setNavMeshPadding(F)V
    .locals 2
    .param p1, "padding"    # F

    .prologue
    .line 60
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->Reconstruction_setNavMeshPadding(JLcom/qualcomm/vuforia/Reconstruction;F)V

    .line 61
    return-void
.end method

.method public start()Z
    .locals 2

    .prologue
    .line 64
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Reconstruction_start(JLcom/qualcomm/vuforia/Reconstruction;)Z

    move-result v0

    return v0
.end method

.method public stop()Z
    .locals 2

    .prologue
    .line 68
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Reconstruction;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Reconstruction_stop(JLcom/qualcomm/vuforia/Reconstruction;)Z

    move-result v0

    return v0
.end method

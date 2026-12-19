.class public Lcom/qualcomm/vuforia/SmartTerrainBuilder;
.super Ljava/lang/Object;
.source "SmartTerrainBuilder.java"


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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/SmartTerrainBuilder;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/SmartTerrainBuilder;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    goto :goto_0
.end method

.method public static getClassType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_getClassType()J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Type;-><init>(JZ)V

    return-object v0
.end method


# virtual methods
.method public addReconstruction(Lcom/qualcomm/vuforia/Reconstruction;)Z
    .locals 6
    .param p1, "obj"    # Lcom/qualcomm/vuforia/Reconstruction;

    .prologue
    .line 73
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Reconstruction;->getCPtr(Lcom/qualcomm/vuforia/Reconstruction;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_addReconstruction(JLcom/qualcomm/vuforia/SmartTerrainBuilder;JLcom/qualcomm/vuforia/Reconstruction;)Z

    move-result v0

    return v0
.end method

.method public createReconstruction(Lcom/qualcomm/vuforia/Type;)Lcom/qualcomm/vuforia/Reconstruction;
    .locals 8
    .param p1, "type"    # Lcom/qualcomm/vuforia/Type;

    .prologue
    .line 60
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Type;->getCPtr(Lcom/qualcomm/vuforia/Type;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_createReconstruction(JLcom/qualcomm/vuforia/SmartTerrainBuilder;JLcom/qualcomm/vuforia/Type;)J

    move-result-wide v6

    .line 61
    .local v6, "cPtr":J
    const-wide/16 v0, 0x0

    cmp-long v0, v6, v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/qualcomm/vuforia/Reconstruction;

    const/4 v1, 0x0

    invoke-direct {v0, v6, v7, v1}, Lcom/qualcomm/vuforia/Reconstruction;-><init>(JZ)V

    goto :goto_0
.end method

.method public deinit()Z
    .locals 2

    .prologue
    .line 90
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_deinit(JLcom/qualcomm/vuforia/SmartTerrainBuilder;)Z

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
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_SmartTerrainBuilder(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J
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

.method public destroyReconstruction(Lcom/qualcomm/vuforia/Reconstruction;)Z
    .locals 6
    .param p1, "reco"    # Lcom/qualcomm/vuforia/Reconstruction;

    .prologue
    .line 65
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Reconstruction;->getCPtr(Lcom/qualcomm/vuforia/Reconstruction;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_destroyReconstruction(JLcom/qualcomm/vuforia/SmartTerrainBuilder;JLcom/qualcomm/vuforia/Reconstruction;)Z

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
    instance-of v1, p1, Lcom/qualcomm/vuforia/SmartTerrainBuilder;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/SmartTerrainBuilder;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->delete()V

    .line 26
    return-void
.end method

.method public getNumReconstructions()J
    .locals 2

    .prologue
    .line 69
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_getNumReconstructions(JLcom/qualcomm/vuforia/SmartTerrainBuilder;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getReconstruction(J)Lcom/qualcomm/vuforia/Reconstruction;
    .locals 5
    .param p1, "index"    # J

    .prologue
    .line 81
    iget-wide v2, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {v2, v3, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_getReconstruction(JLcom/qualcomm/vuforia/SmartTerrainBuilder;J)J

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
    new-instance v2, Lcom/qualcomm/vuforia/Reconstruction;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/Reconstruction;-><init>(JZ)V

    goto :goto_0
.end method

.method public getType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 52
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_getType(JLcom/qualcomm/vuforia/SmartTerrainBuilder;)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Type;-><init>(JZ)V

    return-object v0
.end method

.method public init()Z
    .locals 2

    .prologue
    .line 86
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_init(JLcom/qualcomm/vuforia/SmartTerrainBuilder;)Z

    move-result v0

    return v0
.end method

.method public isOfType(Lcom/qualcomm/vuforia/Type;)Z
    .locals 6
    .param p1, "type"    # Lcom/qualcomm/vuforia/Type;

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Type;->getCPtr(Lcom/qualcomm/vuforia/Type;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_isOfType(JLcom/qualcomm/vuforia/SmartTerrainBuilder;JLcom/qualcomm/vuforia/Type;)Z

    move-result v0

    return v0
.end method

.method public removeReconstruction(J)Z
    .locals 3
    .param p1, "index"    # J

    .prologue
    .line 77
    iget-wide v0, p0, Lcom/qualcomm/vuforia/SmartTerrainBuilder;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->SmartTerrainBuilder_removeReconstruction(JLcom/qualcomm/vuforia/SmartTerrainBuilder;J)Z

    move-result v0

    return v0
.end method

.class public Lcom/qualcomm/vuforia/ImageTarget;
.super Lcom/qualcomm/vuforia/ObjectTarget;
.source "ImageTarget.java"


# instance fields
.field private swigCPtr:J


# direct methods
.method protected constructor <init>(JZ)V
    .locals 3
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-static {p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTarget_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lcom/qualcomm/vuforia/ObjectTarget;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    .line 17
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/ImageTarget;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/ImageTarget;

    .prologue
    .line 20
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    goto :goto_0
.end method

.method public static getClassType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTarget_getClassType()J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Type;-><init>(JZ)V

    return-object v0
.end method


# virtual methods
.method public createVirtualButton(Ljava/lang/String;Lcom/qualcomm/vuforia/Area;)Lcom/qualcomm/vuforia/VirtualButton;
    .locals 10
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "area"    # Lcom/qualcomm/vuforia/Area;

    .prologue
    .line 66
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    invoke-static {p2}, Lcom/qualcomm/vuforia/Area;->getCPtr(Lcom/qualcomm/vuforia/Area;)J

    move-result-wide v4

    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTarget_createVirtualButton(JLcom/qualcomm/vuforia/ImageTarget;Ljava/lang/String;JLcom/qualcomm/vuforia/Area;)J

    move-result-wide v8

    .line 67
    .local v8, "cPtr":J
    const-wide/16 v0, 0x0

    cmp-long v0, v8, v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/qualcomm/vuforia/VirtualButton;

    const/4 v1, 0x0

    invoke-direct {v0, v8, v9, v1}, Lcom/qualcomm/vuforia/VirtualButton;-><init>(JZ)V

    goto :goto_0
.end method

.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 28
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 30
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCMemOwn:Z

    .line 33
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_ImageTarget(J)V

    .line 35
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    .line 37
    :cond_1
    invoke-super {p0}, Lcom/qualcomm/vuforia/ObjectTarget;->delete()V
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

.method public destroyVirtualButton(Lcom/qualcomm/vuforia/VirtualButton;)Z
    .locals 6
    .param p1, "button"    # Lcom/qualcomm/vuforia/VirtualButton;

    .prologue
    .line 71
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/VirtualButton;->getCPtr(Lcom/qualcomm/vuforia/VirtualButton;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTarget_destroyVirtualButton(JLcom/qualcomm/vuforia/ImageTarget;JLcom/qualcomm/vuforia/VirtualButton;)Z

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
    instance-of v1, p1, Lcom/qualcomm/vuforia/ImageTarget;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/ImageTarget;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/ImageTarget;->delete()V

    .line 25
    return-void
.end method

.method public getMetaData()Ljava/lang/String;
    .locals 2

    .prologue
    .line 75
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTarget_getMetaData(JLcom/qualcomm/vuforia/ImageTarget;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNumVirtualButtons()I
    .locals 2

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTarget_getNumVirtualButtons(JLcom/qualcomm/vuforia/ImageTarget;)I

    move-result v0

    return v0
.end method

.method public getVirtualButton(I)Lcom/qualcomm/vuforia/VirtualButton;
    .locals 4
    .param p1, "idx"    # I

    .prologue
    .line 56
    iget-wide v2, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    invoke-static {v2, v3, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTarget_getVirtualButton__SWIG_0(JLcom/qualcomm/vuforia/ImageTarget;I)J

    move-result-wide v0

    .line 57
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/VirtualButton;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/VirtualButton;-><init>(JZ)V

    goto :goto_0
.end method

.method public getVirtualButton(Ljava/lang/String;)Lcom/qualcomm/vuforia/VirtualButton;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 61
    iget-wide v2, p0, Lcom/qualcomm/vuforia/ImageTarget;->swigCPtr:J

    invoke-static {v2, v3, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->ImageTarget_getVirtualButton__SWIG_1(JLcom/qualcomm/vuforia/ImageTarget;Ljava/lang/String;)J

    move-result-wide v0

    .line 62
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/VirtualButton;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/VirtualButton;-><init>(JZ)V

    goto :goto_0
.end method

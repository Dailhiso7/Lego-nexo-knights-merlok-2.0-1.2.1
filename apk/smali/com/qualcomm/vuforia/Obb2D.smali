.class public Lcom/qualcomm/vuforia/Obb2D;
.super Ljava/lang/Object;
.source "Obb2D.java"


# instance fields
.field protected swigCMemOwn:Z

.field private swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    .line 48
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Obb2D__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Obb2D;-><init>(JZ)V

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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCPtr:J

    .line 18
    return-void
.end method

.method public constructor <init>(Lcom/qualcomm/vuforia/Obb2D;)V
    .locals 3
    .param p1, "other"    # Lcom/qualcomm/vuforia/Obb2D;

    .prologue
    .line 52
    invoke-static {p1}, Lcom/qualcomm/vuforia/Obb2D;->getCPtr(Lcom/qualcomm/vuforia/Obb2D;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Obb2D__SWIG_1(JLcom/qualcomm/vuforia/Obb2D;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Obb2D;-><init>(JZ)V

    .line 53
    return-void
.end method

.method public constructor <init>(Lcom/qualcomm/vuforia/Vec2F;Lcom/qualcomm/vuforia/Vec2F;F)V
    .locals 7
    .param p1, "nCenter"    # Lcom/qualcomm/vuforia/Vec2F;
    .param p2, "nHalfExtents"    # Lcom/qualcomm/vuforia/Vec2F;
    .param p3, "nRotation"    # F

    .prologue
    .line 56
    invoke-static {p1}, Lcom/qualcomm/vuforia/Vec2F;->getCPtr(Lcom/qualcomm/vuforia/Vec2F;)J

    move-result-wide v0

    invoke-static {p2}, Lcom/qualcomm/vuforia/Vec2F;->getCPtr(Lcom/qualcomm/vuforia/Vec2F;)J

    move-result-wide v3

    move-object v2, p1

    move-object v5, p2

    move v6, p3

    invoke-static/range {v0 .. v6}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Obb2D__SWIG_2(JLcom/qualcomm/vuforia/Vec2F;JLcom/qualcomm/vuforia/Vec2F;F)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Obb2D;-><init>(JZ)V

    .line 57
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/Obb2D;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/Obb2D;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCPtr:J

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
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_Obb2D(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCPtr:J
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/Obb2D;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/Obb2D;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/Obb2D;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/Obb2D;->delete()V

    .line 26
    return-void
.end method

.method public getCenter()Lcom/qualcomm/vuforia/Vec2F;
    .locals 4

    .prologue
    .line 60
    new-instance v0, Lcom/qualcomm/vuforia/Vec2F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Obb2D_getCenter(JLcom/qualcomm/vuforia/Obb2D;)J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Vec2F;-><init>(JZ)V

    return-object v0
.end method

.method public getHalfExtents()Lcom/qualcomm/vuforia/Vec2F;
    .locals 4

    .prologue
    .line 64
    new-instance v0, Lcom/qualcomm/vuforia/Vec2F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Obb2D_getHalfExtents(JLcom/qualcomm/vuforia/Obb2D;)J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Vec2F;-><init>(JZ)V

    return-object v0
.end method

.method public getRotation()F
    .locals 2

    .prologue
    .line 68
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Obb2D;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Obb2D_getRotation(JLcom/qualcomm/vuforia/Obb2D;)F

    move-result v0

    return v0
.end method

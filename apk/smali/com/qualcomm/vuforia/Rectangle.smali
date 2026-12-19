.class public Lcom/qualcomm/vuforia/Rectangle;
.super Lcom/qualcomm/vuforia/Area;
.source "Rectangle.java"


# instance fields
.field private swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    .line 48
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Rectangle__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Rectangle;-><init>(JZ)V

    .line 49
    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 3
    .param p1, "leftTopX"    # F
    .param p2, "leftTopY"    # F
    .param p3, "rightBottomX"    # F
    .param p4, "rightBottomY"    # F

    .prologue
    .line 56
    invoke-static {p1, p2, p3, p4}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Rectangle__SWIG_2(FFFF)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Rectangle;-><init>(JZ)V

    .line 57
    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 3
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-static {p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->Rectangle_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lcom/qualcomm/vuforia/Area;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    .line 17
    return-void
.end method

.method public constructor <init>(Lcom/qualcomm/vuforia/Rectangle;)V
    .locals 3
    .param p1, "other"    # Lcom/qualcomm/vuforia/Rectangle;

    .prologue
    .line 52
    invoke-static {p1}, Lcom/qualcomm/vuforia/Rectangle;->getCPtr(Lcom/qualcomm/vuforia/Rectangle;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Rectangle__SWIG_1(JLcom/qualcomm/vuforia/Rectangle;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Rectangle;-><init>(JZ)V

    .line 53
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/Rectangle;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/Rectangle;

    .prologue
    .line 20
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    goto :goto_0
.end method


# virtual methods
.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 28
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 30
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCMemOwn:Z

    .line 33
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_Rectangle(J)V

    .line 35
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    .line 37
    :cond_1
    invoke-super {p0}, Lcom/qualcomm/vuforia/Area;->delete()V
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

.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 41
    const/4 v0, 0x0

    .line 42
    .local v0, "equal":Z
    instance-of v1, p1, Lcom/qualcomm/vuforia/Rectangle;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/Rectangle;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/Rectangle;->delete()V

    .line 25
    return-void
.end method

.method public getAreaSize()F
    .locals 2

    .prologue
    .line 84
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Rectangle_getAreaSize(JLcom/qualcomm/vuforia/Rectangle;)F

    move-result v0

    return v0
.end method

.method public getHeight()F
    .locals 2

    .prologue
    .line 80
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Rectangle_getHeight(JLcom/qualcomm/vuforia/Rectangle;)F

    move-result v0

    return v0
.end method

.method public getLeftTopX()F
    .locals 2

    .prologue
    .line 60
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Rectangle_getLeftTopX(JLcom/qualcomm/vuforia/Rectangle;)F

    move-result v0

    return v0
.end method

.method public getLeftTopY()F
    .locals 2

    .prologue
    .line 64
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Rectangle_getLeftTopY(JLcom/qualcomm/vuforia/Rectangle;)F

    move-result v0

    return v0
.end method

.method public getRightBottomX()F
    .locals 2

    .prologue
    .line 68
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Rectangle_getRightBottomX(JLcom/qualcomm/vuforia/Rectangle;)F

    move-result v0

    return v0
.end method

.method public getRightBottomY()F
    .locals 2

    .prologue
    .line 72
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Rectangle_getRightBottomY(JLcom/qualcomm/vuforia/Rectangle;)F

    move-result v0

    return v0
.end method

.method public getType()I
    .locals 2

    .prologue
    .line 88
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Rectangle_getType(JLcom/qualcomm/vuforia/Rectangle;)I

    move-result v0

    return v0
.end method

.method public getWidth()F
    .locals 2

    .prologue
    .line 76
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Rectangle;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Rectangle_getWidth(JLcom/qualcomm/vuforia/Rectangle;)F

    move-result v0

    return v0
.end method

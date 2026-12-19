.class public Lcom/qualcomm/vuforia/Vec4F;
.super Ljava/lang/Object;
.source "Vec4F.java"


# instance fields
.field protected swigCMemOwn:Z

.field private swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    .line 48
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Vec4F__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Vec4F;-><init>(JZ)V

    .line 49
    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 3
    .param p1, "v0"    # F
    .param p2, "v1"    # F
    .param p3, "v2"    # F
    .param p4, "v3"    # F

    .prologue
    .line 56
    invoke-static {p1, p2, p3, p4}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Vec4F__SWIG_2(FFFF)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Vec4F;-><init>(JZ)V

    .line 57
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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCPtr:J

    .line 18
    return-void
.end method

.method public constructor <init>(Lcom/qualcomm/vuforia/Vec4F;)V
    .locals 3
    .param p1, "other"    # Lcom/qualcomm/vuforia/Vec4F;

    .prologue
    .line 68
    invoke-static {p1}, Lcom/qualcomm/vuforia/Vec4F;->getCPtr(Lcom/qualcomm/vuforia/Vec4F;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Vec4F__SWIG_3(JLcom/qualcomm/vuforia/Vec4F;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Vec4F;-><init>(JZ)V

    .line 69
    return-void
.end method

.method public constructor <init>([F)V
    .locals 3
    .param p1, "v"    # [F

    .prologue
    .line 52
    invoke-static {p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Vec4F__SWIG_1([F)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Vec4F;-><init>(JZ)V

    .line 53
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/Vec4F;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/Vec4F;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCPtr:J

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
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_Vec4F(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCPtr:J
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/Vec4F;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/Vec4F;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/Vec4F;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/Vec4F;->delete()V

    .line 26
    return-void
.end method

.method public getData()[F
    .locals 2

    .prologue
    .line 64
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Vec4F_data_get(JLcom/qualcomm/vuforia/Vec4F;)[F

    move-result-object v0

    return-object v0
.end method

.method public setData([F)V
    .locals 2
    .param p1, "value"    # [F

    .prologue
    .line 60
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Vec4F;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->Vec4F_data_set(JLcom/qualcomm/vuforia/Vec4F;[F)V

    .line 61
    return-void
.end method

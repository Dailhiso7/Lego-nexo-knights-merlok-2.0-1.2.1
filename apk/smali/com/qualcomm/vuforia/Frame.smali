.class public Lcom/qualcomm/vuforia/Frame;
.super Ljava/lang/Object;
.source "Frame.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field protected swigCMemOwn:Z

.field private swigCPtr:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    .line 60
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Frame__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Frame;-><init>(JZ)V

    .line 61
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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/Frame;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J

    .line 18
    return-void
.end method

.method public constructor <init>(Lcom/qualcomm/vuforia/Frame;)V
    .locals 3
    .param p1, "other"    # Lcom/qualcomm/vuforia/Frame;

    .prologue
    .line 64
    invoke-static {p1}, Lcom/qualcomm/vuforia/Frame;->getCPtr(Lcom/qualcomm/vuforia/Frame;)J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->new_Frame__SWIG_1(JLcom/qualcomm/vuforia/Frame;)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/qualcomm/vuforia/Frame;-><init>(JZ)V

    .line 65
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/Frame;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/Frame;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J

    goto :goto_0
.end method


# virtual methods
.method public clone()Lcom/qualcomm/vuforia/Frame;
    .locals 1

    .prologue
    .line 49
    new-instance v0, Lcom/qualcomm/vuforia/Frame;

    invoke-direct {v0, p0}, Lcom/qualcomm/vuforia/Frame;-><init>(Lcom/qualcomm/vuforia/Frame;)V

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/Frame;->clone()Lcom/qualcomm/vuforia/Frame;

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
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/Frame;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/Frame;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_Frame(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J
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
    .line 53
    const/4 v0, 0x0

    .line 54
    .local v0, "equal":Z
    instance-of v1, p1, Lcom/qualcomm/vuforia/Frame;

    if-eqz v1, :cond_0

    .line 55
    check-cast p1, Lcom/qualcomm/vuforia/Frame;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_1

    const/4 v0, 0x1

    .line 56
    :cond_0
    :goto_0
    return v0

    .line 55
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected finalize()V
    .locals 0

    .prologue
    .line 25
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/Frame;->delete()V

    .line 26
    return-void
.end method

.method public getImage(I)Lcom/qualcomm/vuforia/Image;
    .locals 4
    .param p1, "idx"    # I

    .prologue
    .line 80
    iget-wide v2, p0, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J

    invoke-static {v2, v3, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->Frame_getImage(JLcom/qualcomm/vuforia/Frame;I)J

    move-result-wide v0

    .line 81
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/Image;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/Image;-><init>(JZ)V

    goto :goto_0
.end method

.method public getIndex()I
    .locals 2

    .prologue
    .line 72
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Frame_getIndex(JLcom/qualcomm/vuforia/Frame;)I

    move-result v0

    return v0
.end method

.method public getNumImages()J
    .locals 2

    .prologue
    .line 76
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Frame_getNumImages(JLcom/qualcomm/vuforia/Frame;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getTimeStamp()D
    .locals 2

    .prologue
    .line 68
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Frame;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Frame_getTimeStamp(JLcom/qualcomm/vuforia/Frame;)D

    move-result-wide v0

    return-wide v0
.end method

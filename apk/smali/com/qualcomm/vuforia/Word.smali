.class public Lcom/qualcomm/vuforia/Word;
.super Lcom/qualcomm/vuforia/Trackable;
.source "Word.java"


# instance fields
.field private swigCPtr:J


# direct methods
.method protected constructor <init>(JZ)V
    .locals 3
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-static {p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->Word_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lcom/qualcomm/vuforia/Trackable;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    .line 17
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/Word;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/Word;

    .prologue
    .line 20
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    goto :goto_0
.end method

.method public static getClassType()Lcom/qualcomm/vuforia/Type;
    .locals 4

    .prologue
    .line 48
    new-instance v0, Lcom/qualcomm/vuforia/Type;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->Word_getClassType()J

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

    .line 28
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 30
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/Word;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/Word;->swigCMemOwn:Z

    .line 33
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_Word(J)V

    .line 35
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    .line 37
    :cond_1
    invoke-super {p0}, Lcom/qualcomm/vuforia/Trackable;->delete()V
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/Word;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/Word;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/Word;->delete()V

    .line 25
    return-void
.end method

.method public getLength()I
    .locals 2

    .prologue
    .line 61
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Word_getLength(JLcom/qualcomm/vuforia/Word;)I

    move-result v0

    return v0
.end method

.method public getLetterBoundingBox(I)Lcom/qualcomm/vuforia/Rectangle;
    .locals 4
    .param p1, "idx"    # I

    .prologue
    .line 78
    iget-wide v2, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    invoke-static {v2, v3, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->Word_getLetterBoundingBox(JLcom/qualcomm/vuforia/Word;I)J

    move-result-wide v0

    .line 79
    .local v0, "cPtr":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    return-object v2

    :cond_0
    new-instance v2, Lcom/qualcomm/vuforia/Rectangle;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v1, v3}, Lcom/qualcomm/vuforia/Rectangle;-><init>(JZ)V

    goto :goto_0
.end method

.method public getMask()Lcom/qualcomm/vuforia/Image;
    .locals 4

    .prologue
    .line 73
    iget-wide v2, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Word_getMask(JLcom/qualcomm/vuforia/Word;)J

    move-result-wide v0

    .line 74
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

.method public getNumCodeUnits()I
    .locals 2

    .prologue
    .line 65
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Word_getNumCodeUnits(JLcom/qualcomm/vuforia/Word;)I

    move-result v0

    return v0
.end method

.method public getSize()Lcom/qualcomm/vuforia/Vec2F;
    .locals 4

    .prologue
    .line 69
    new-instance v0, Lcom/qualcomm/vuforia/Vec2F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Word_getSize(JLcom/qualcomm/vuforia/Word;)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Vec2F;-><init>(JZ)V

    return-object v0
.end method

.method public getStringU()Ljava/lang/String;
    .locals 8

    .prologue
    .line 52
    iget-wide v6, p0, Lcom/qualcomm/vuforia/Word;->swigCPtr:J

    invoke-static {v6, v7, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Word_getStringU(JLcom/qualcomm/vuforia/Word;)[S

    move-result-object v2

    .line 53
    .local v2, "codes":[S
    if-nez v2, :cond_0

    const/4 v6, 0x0

    .line 57
    :goto_0
    return-object v6

    .line 54
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    array-length v6, v2

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 55
    .local v5, "result":Ljava/lang/StringBuilder;
    move-object v0, v2

    .local v0, "arr$":[S
    array-length v4, v0

    .local v4, "len$":I
    const/4 v3, 0x0

    .local v3, "i$":I
    :goto_1
    if-ge v3, v4, :cond_1

    aget-short v1, v0, v3

    .line 56
    .local v1, "code":S
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 55
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 57
    .end local v1    # "code":S
    :cond_1
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_0
.end method

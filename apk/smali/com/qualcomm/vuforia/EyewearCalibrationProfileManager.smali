.class public Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;
.super Ljava/lang/Object;
.source "EyewearCalibrationProfileManager.java"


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
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    goto :goto_0
.end method


# virtual methods
.method public clearProfile(I)Z
    .locals 2
    .param p1, "profileID"    # I

    .prologue
    .line 89
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationProfileManager_clearProfile(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;I)Z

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
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_EyewearCalibrationProfileManager(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->delete()V

    .line 26
    return-void
.end method

.method public getActiveProfile()I
    .locals 2

    .prologue
    .line 60
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationProfileManager_getActiveProfile(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;)I

    move-result v0

    return v0
.end method

.method public getMaxCount()I
    .locals 2

    .prologue
    .line 48
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationProfileManager_getMaxCount(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;)I

    move-result v0

    return v0
.end method

.method public getProfileName(I)Ljava/lang/String;
    .locals 8
    .param p1, "profileID"    # I

    .prologue
    .line 76
    iget-wide v6, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {v6, v7, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationProfileManager_getProfileName(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;I)[S

    move-result-object v2

    .line 77
    .local v2, "codes":[S
    if-nez v2, :cond_0

    const/4 v6, 0x0

    .line 81
    :goto_0
    return-object v6

    .line 78
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    array-length v6, v2

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 79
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

    .line 80
    .local v1, "code":S
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 79
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 81
    .end local v1    # "code":S
    :cond_1
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_0
.end method

.method public getProjectionMatrix(II)Lcom/qualcomm/vuforia/Matrix44F;
    .locals 4
    .param p1, "profileID"    # I
    .param p2, "eyeID"    # I

    .prologue
    .line 68
    new-instance v0, Lcom/qualcomm/vuforia/Matrix44F;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {v2, v3, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationProfileManager_getProjectionMatrix(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;II)J

    move-result-wide v2

    const/4 v1, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Matrix44F;-><init>(JZ)V

    return-object v0
.end method

.method public getUsedCount()I
    .locals 2

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationProfileManager_getUsedCount(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;)I

    move-result v0

    return v0
.end method

.method public isProfileUsed(I)Z
    .locals 2
    .param p1, "profileID"    # I

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationProfileManager_isProfileUsed(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;I)Z

    move-result v0

    return v0
.end method

.method public setActiveProfile(I)Z
    .locals 2
    .param p1, "profileID"    # I

    .prologue
    .line 64
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationProfileManager_setActiveProfile(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;I)Z

    move-result v0

    return v0
.end method

.method public setProfileName(ILjava/lang/String;)Z
    .locals 3
    .param p1, "profileID"    # I
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 85
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {p2}, Lcom/qualcomm/vuforia/Vuforia;->convertStringToShortArray(Ljava/lang/String;)[S

    move-result-object v2

    invoke-static {v0, v1, p0, p1, v2}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationProfileManager_setProfileName(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;I[S)Z

    move-result v0

    return v0
.end method

.method public setProjectionMatrix(IILcom/qualcomm/vuforia/Matrix44F;)Z
    .locals 8
    .param p1, "profileID"    # I
    .param p2, "eyeID"    # I
    .param p3, "projectionMatrix"    # Lcom/qualcomm/vuforia/Matrix44F;

    .prologue
    .line 72
    iget-wide v0, p0, Lcom/qualcomm/vuforia/EyewearCalibrationProfileManager;->swigCPtr:J

    invoke-static {p3}, Lcom/qualcomm/vuforia/Matrix44F;->getCPtr(Lcom/qualcomm/vuforia/Matrix44F;)J

    move-result-wide v5

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v7, p3

    invoke-static/range {v0 .. v7}, Lcom/qualcomm/vuforia/VuforiaJNI;->EyewearCalibrationProfileManager_setProjectionMatrix(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;IIJLcom/qualcomm/vuforia/Matrix44F;)Z

    move-result v0

    return v0
.end method

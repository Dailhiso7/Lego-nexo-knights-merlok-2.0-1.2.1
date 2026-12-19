.class public Lcom/qualcomm/vuforia/WordList;
.super Lcom/qualcomm/vuforia/NonCopyable;
.source "WordList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qualcomm/vuforia/WordList$FILTER_MODE;
    }
.end annotation


# instance fields
.field private swigCPtr:J


# direct methods
.method protected constructor <init>(JZ)V
    .locals 3
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-static {p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_SWIGUpcast(J)J

    move-result-wide v0

    invoke-direct {p0, v0, v1, p3}, Lcom/qualcomm/vuforia/NonCopyable;-><init>(JZ)V

    .line 16
    iput-wide p1, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    .line 17
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/WordList;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/WordList;

    .prologue
    .line 20
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    goto :goto_0
.end method


# virtual methods
.method public addWordToFilterListU(Ljava/lang/String;)Z
    .locals 3
    .param p1, "word"    # Ljava/lang/String;

    .prologue
    .line 80
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Vuforia;->convertStringToShortArray(Ljava/lang/String;)[S

    move-result-object v2

    invoke-static {v0, v1, p0, v2}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_addWordToFilterListU(JLcom/qualcomm/vuforia/WordList;[S)Z

    move-result v0

    return v0
.end method

.method public addWordU(Ljava/lang/String;)Z
    .locals 3
    .param p1, "word"    # Ljava/lang/String;

    .prologue
    .line 56
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Vuforia;->convertStringToShortArray(Ljava/lang/String;)[S

    move-result-object v2

    invoke-static {v0, v1, p0, v2}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_addWordU(JLcom/qualcomm/vuforia/WordList;[S)Z

    move-result v0

    return v0
.end method

.method public addWordsFromFile(Ljava/lang/String;I)I
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "storageType"    # I

    .prologue
    .line 52
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_addWordsFromFile(JLcom/qualcomm/vuforia/WordList;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public clearFilterList()Z
    .locals 2

    .prologue
    .line 88
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_clearFilterList(JLcom/qualcomm/vuforia/WordList;)Z

    move-result v0

    return v0
.end method

.method public containsWordU(Ljava/lang/String;)Z
    .locals 3
    .param p1, "word"    # Ljava/lang/String;

    .prologue
    .line 64
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Vuforia;->convertStringToShortArray(Ljava/lang/String;)[S

    move-result-object v2

    invoke-static {v0, v1, p0, v2}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_containsWordU(JLcom/qualcomm/vuforia/WordList;[S)Z

    move-result v0

    return v0
.end method

.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 28
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 30
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCMemOwn:Z

    .line 33
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_WordList(J)V

    .line 35
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    .line 37
    :cond_1
    invoke-super {p0}, Lcom/qualcomm/vuforia/NonCopyable;->delete()V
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
    instance-of v1, p1, Lcom/qualcomm/vuforia/WordList;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/qualcomm/vuforia/WordList;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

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
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/WordList;->delete()V

    .line 25
    return-void
.end method

.method public getFilterListWordCount()I
    .locals 2

    .prologue
    .line 96
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_getFilterListWordCount(JLcom/qualcomm/vuforia/WordList;)I

    move-result v0

    return v0
.end method

.method public getFilterListWordU(I)Ljava/lang/String;
    .locals 8
    .param p1, "i"    # I

    .prologue
    .line 100
    iget-wide v6, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {v6, v7, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_getFilterListWordU(JLcom/qualcomm/vuforia/WordList;I)[S

    move-result-object v2

    .line 101
    .local v2, "codes":[S
    if-nez v2, :cond_0

    const/4 v6, 0x0

    .line 105
    :goto_0
    return-object v6

    .line 102
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    array-length v6, v2

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 103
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

    .line 104
    .local v1, "code":S
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 103
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 105
    .end local v1    # "code":S
    :cond_1
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_0
.end method

.method public getFilterMode()I
    .locals 2

    .prologue
    .line 76
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_getFilterMode(JLcom/qualcomm/vuforia/WordList;)I

    move-result v0

    return v0
.end method

.method public loadFilterList(Ljava/lang/String;I)Z
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "storageType"    # I

    .prologue
    .line 92
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_loadFilterList(JLcom/qualcomm/vuforia/WordList;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public loadWordList(Ljava/lang/String;I)Z
    .locals 2
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "storageType"    # I

    .prologue
    .line 48
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_loadWordList(JLcom/qualcomm/vuforia/WordList;Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method public removeWordFromFilterListU(Ljava/lang/String;)Z
    .locals 3
    .param p1, "word"    # Ljava/lang/String;

    .prologue
    .line 84
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Vuforia;->convertStringToShortArray(Ljava/lang/String;)[S

    move-result-object v2

    invoke-static {v0, v1, p0, v2}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_removeWordFromFilterListU(JLcom/qualcomm/vuforia/WordList;[S)Z

    move-result v0

    return v0
.end method

.method public removeWordU(Ljava/lang/String;)Z
    .locals 3
    .param p1, "word"    # Ljava/lang/String;

    .prologue
    .line 60
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/Vuforia;->convertStringToShortArray(Ljava/lang/String;)[S

    move-result-object v2

    invoke-static {v0, v1, p0, v2}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_removeWordU(JLcom/qualcomm/vuforia/WordList;[S)Z

    move-result v0

    return v0
.end method

.method public setFilterMode(I)Z
    .locals 2
    .param p1, "mode"    # I

    .prologue
    .line 72
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_setFilterMode(JLcom/qualcomm/vuforia/WordList;I)Z

    move-result v0

    return v0
.end method

.method public unloadAllLists()Z
    .locals 2

    .prologue
    .line 68
    iget-wide v0, p0, Lcom/qualcomm/vuforia/WordList;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->WordList_unloadAllLists(JLcom/qualcomm/vuforia/WordList;)Z

    move-result v0

    return v0
.end method

.class public final Lcrittercism/android/ht;
.super Ljava/lang/Object;

# interfaces
.implements Lcrittercism/android/lc;
.implements Ljava/lang/Comparable;


# instance fields
.field final a:Lcrittercism/android/ka;

.field final b:Lcrittercism/android/ie;


# virtual methods
.method public final a_()Ljava/lang/String;
    .locals 5

    .prologue
    .line 126
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    iget-object v0, p0, Lcrittercism/android/ht;->a:Lcrittercism/android/ka;

    invoke-virtual {v0}, Lcrittercism/android/ka;->a_()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    const/4 v0, 0x1

    .line 132
    iget-object v1, p0, Lcrittercism/android/ht;->b:Lcrittercism/android/ie;

    .line 1154
    iget-object v1, v1, Lcrittercism/android/ie;->a:Ljava/util/List;

    .line 132
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v0

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/go;

    .line 133
    if-eqz v1, :cond_0

    .line 134
    const/4 v1, 0x0

    .line 2066
    :goto_1
    iget-object v0, v0, Lcrittercism/android/go;->a:Lcrittercism/android/gn;

    .line 2111
    iget-object v0, v0, Lcrittercism/android/gn;->a:Lcrittercism/android/im;

    invoke-virtual {v0}, Lcrittercism/android/im;->toString()Ljava/lang/String;

    move-result-object v0

    .line 138
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 136
    :cond_0
    const-string v4, ", "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 141
    :cond_1
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic compareTo(Ljava/lang/Object;)I
    .locals 2
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 31
    check-cast p1, Lcrittercism/android/ht;

    .line 3096
    .end local p1    # "x0":Ljava/lang/Object;
    iget-object v0, p0, Lcrittercism/android/ht;->a:Lcrittercism/android/ka;

    iget-object v1, p1, Lcrittercism/android/ht;->a:Lcrittercism/android/ka;

    invoke-virtual {v0, v1}, Lcrittercism/android/ka;->a(Lcrittercism/android/ji;)I

    move-result v0

    .line 31
    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "other"    # Ljava/lang/Object;

    .prologue
    .line 87
    instance-of v0, p1, Lcrittercism/android/ht;

    if-nez v0, :cond_0

    .line 88
    const/4 v0, 0x0

    .line 91
    .end local p1    # "other":Ljava/lang/Object;
    :goto_0
    return v0

    .restart local p1    # "other":Ljava/lang/Object;
    :cond_0
    iget-object v0, p0, Lcrittercism/android/ht;->a:Lcrittercism/android/ka;

    check-cast p1, Lcrittercism/android/ht;

    .end local p1    # "other":Ljava/lang/Object;
    iget-object v1, p1, Lcrittercism/android/ht;->a:Lcrittercism/android/ka;

    invoke-virtual {v0, v1}, Lcrittercism/android/ka;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0
.end method

.method public final hashCode()I
    .locals 1

    .prologue
    .line 82
    iget-object v0, p0, Lcrittercism/android/ht;->a:Lcrittercism/android/ka;

    invoke-virtual {v0}, Lcrittercism/android/ka;->hashCode()I

    move-result v0

    return v0
.end method

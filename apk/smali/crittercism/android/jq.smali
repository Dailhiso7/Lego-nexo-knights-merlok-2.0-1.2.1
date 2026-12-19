.class public final Lcrittercism/android/jq;
.super Lcrittercism/android/jz;


# instance fields
.field private a:Lcrittercism/android/jr;


# virtual methods
.method public final b()Lcrittercism/android/ki;
    .locals 1

    .prologue
    .line 53
    .line 1111
    iget-object v0, p0, Lcrittercism/android/jz;->b:Lcrittercism/android/ke;

    .line 1217
    iget-object v0, v0, Lcrittercism/android/ke;->s:Lcrittercism/android/ki;

    .line 53
    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .prologue
    .line 44
    const-string v0, "enum"

    return-object v0
.end method

.method public final f()Lcrittercism/android/jr;
    .locals 3

    .prologue
    .line 62
    iget-object v0, p0, Lcrittercism/android/jq;->a:Lcrittercism/android/jr;

    if-nez v0, :cond_0

    .line 63
    new-instance v0, Lcrittercism/android/jr;

    .line 2111
    iget-object v1, p0, Lcrittercism/android/jz;->b:Lcrittercism/android/ke;

    .line 2120
    iget-object v2, p0, Lcrittercism/android/jz;->c:Lcrittercism/android/kb;

    .line 63
    invoke-direct {v0, v1, v2}, Lcrittercism/android/jr;-><init>(Lcrittercism/android/ke;Lcrittercism/android/kb;)V

    iput-object v0, p0, Lcrittercism/android/jq;->a:Lcrittercism/android/jr;

    .line 66
    :cond_0
    iget-object v0, p0, Lcrittercism/android/jq;->a:Lcrittercism/android/jr;

    return-object v0
.end method

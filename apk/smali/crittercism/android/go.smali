.class public final Lcrittercism/android/go;
.super Lcrittercism/android/hs;


# instance fields
.field a:Lcrittercism/android/gn;


# virtual methods
.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 53
    sget-object v0, Lcrittercism/android/hk;->v:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 2

    .prologue
    .line 58
    .line 1278
    iget-object v0, p1, Lcrittercism/android/gx;->b:Lcrittercism/android/hr;

    .line 60
    iget-object v1, p0, Lcrittercism/android/go;->a:Lcrittercism/android/gn;

    invoke-virtual {v0, v1}, Lcrittercism/android/hr;->b(Lcrittercism/android/hs;)Lcrittercism/android/hs;

    move-result-object v0

    check-cast v0, Lcrittercism/android/gn;

    iput-object v0, p0, Lcrittercism/android/go;->a:Lcrittercism/android/gn;

    .line 61
    return-void
.end method

.method protected final a_(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 4

    .prologue
    .line 72
    iget-object v0, p0, Lcrittercism/android/go;->a:Lcrittercism/android/gn;

    invoke-virtual {v0}, Lcrittercism/android/gn;->d()I

    move-result v0

    .line 74
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 75
    const/4 v1, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "  annotations_off: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v1, v2}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 78
    :cond_0
    invoke-interface {p2, v0}, Lcrittercism/android/kl;->d(I)V

    .line 79
    return-void
.end method

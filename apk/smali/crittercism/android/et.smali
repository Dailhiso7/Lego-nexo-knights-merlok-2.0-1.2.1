.class public abstract Lcrittercism/android/et;
.super Lcrittercism/android/ep;


# direct methods
.method public constructor <init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;)V
    .locals 0

    .prologue
    .line 47
    invoke-direct {p0, p1, p2, p3}, Lcrittercism/android/ep;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    .line 48
    return-void
.end method


# virtual methods
.method protected final a(Z)Ljava/lang/String;
    .locals 5

    .prologue
    .line 71
    .line 4176
    iget-object v0, p0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 5116
    iget-object v0, v0, Lcrittercism/android/er;->d:Lcrittercism/android/ev;

    .line 6176
    iget-object v1, p0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 7134
    iget v1, v1, Lcrittercism/android/er;->a:I

    invoke-static {v1}, Lcrittercism/android/ih;->a(I)Ljava/lang/String;

    move-result-object v1

    .line 6058
    invoke-virtual {v0, p0}, Lcrittercism/android/ev;->a(Lcrittercism/android/ep;)Ljava/lang/String;

    move-result-object v2

    .line 6059
    invoke-virtual {v0, p0, p1}, Lcrittercism/android/ev;->a(Lcrittercism/android/ep;Z)Ljava/lang/String;

    move-result-object v0

    .line 6060
    new-instance v3, Ljava/lang/StringBuilder;

    const/16 v4, 0x64

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 6062
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6064
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    .line 6065
    const/16 v1, 0x20

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 6066
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6069
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    .line 6070
    const-string v1, " // "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6071
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6074
    :cond_1
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 71
    return-object v0
.end method

.method public final a(Lcrittercism/android/kl;)V
    .locals 1

    .prologue
    .line 59
    .line 2176
    iget-object v0, p0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 3116
    iget-object v0, v0, Lcrittercism/android/er;->d:Lcrittercism/android/ev;

    .line 59
    invoke-virtual {v0, p1, p0}, Lcrittercism/android/ev;->a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V

    .line 60
    return-void
.end method

.method public final c(I)Lcrittercism/android/ep;
    .locals 1

    .prologue
    .line 65
    .line 3194
    iget-object v0, p0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 65
    invoke-virtual {v0, p1}, Lcrittercism/android/ja;->c(I)Lcrittercism/android/ja;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcrittercism/android/et;->a(Lcrittercism/android/ja;)Lcrittercism/android/ep;

    move-result-object v0

    return-object v0
.end method

.method public final f()I
    .locals 1

    .prologue
    .line 53
    .line 1176
    iget-object v0, p0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 2116
    iget-object v0, v0, Lcrittercism/android/er;->d:Lcrittercism/android/ev;

    .line 53
    invoke-virtual {v0}, Lcrittercism/android/ev;->a()I

    move-result v0

    return v0
.end method

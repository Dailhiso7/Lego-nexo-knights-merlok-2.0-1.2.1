.class public final Lcrittercism/android/ia;
.super Lcrittercism/android/hh;


# direct methods
.method public constructor <init>(Lcrittercism/android/ke;)V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0, p1}, Lcrittercism/android/hh;-><init>(Lcrittercism/android/ke;)V

    .line 36
    return-void
.end method


# virtual methods
.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 41
    sget-object v0, Lcrittercism/android/hk;->c:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 2

    .prologue
    .line 53
    .line 1316
    iget-object v0, p1, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    .line 2059
    iget-object v1, p0, Lcrittercism/android/hh;->a:Lcrittercism/android/ke;

    .line 53
    invoke-virtual {v1}, Lcrittercism/android/ke;->f()Lcrittercism/android/kd;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcrittercism/android/hz;->a(Lcrittercism/android/kd;)Lcrittercism/android/hy;

    .line 54
    return-void
.end method

.method public final a(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 5

    .prologue
    .line 59
    .line 3059
    iget-object v0, p0, Lcrittercism/android/hh;->a:Lcrittercism/android/ke;

    .line 60
    invoke-virtual {v0}, Lcrittercism/android/ke;->f()Lcrittercism/android/kd;

    move-result-object v0

    .line 3316
    iget-object v1, p1, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    .line 61
    invoke-virtual {v1, v0}, Lcrittercism/android/hz;->b(Lcrittercism/android/kd;)I

    move-result v1

    .line 63
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 64
    const/4 v2, 0x0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/ia;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcrittercism/android/kd;->a_()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v2, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 65
    const/4 v0, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "  descriptor_idx: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v0, v2}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 68
    :cond_0
    invoke-interface {p2, v1}, Lcrittercism/android/kl;->d(I)V

    .line 69
    return-void
.end method

.method public final b_()I
    .locals 1

    .prologue
    .line 47
    const/4 v0, 0x4

    return v0
.end method

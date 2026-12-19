.class public final Lcrittercism/android/hx;
.super Lcrittercism/android/hs;


# instance fields
.field private final a:Lcrittercism/android/kd;


# direct methods
.method public constructor <init>(Lcrittercism/android/kd;)V
    .locals 3

    .prologue
    .line 38
    const/4 v0, 0x1

    .line 1369
    iget-object v1, p1, Lcrittercism/android/kd;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    .line 1053
    invoke-static {v1}, Lcrittercism/android/ky;->a(I)I

    move-result v1

    .line 2357
    iget-object v2, p1, Lcrittercism/android/kd;->c:Lcrittercism/android/kn;

    .line 3085
    iget v2, v2, Lcrittercism/android/kn;->c:I

    .line 1053
    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    .line 38
    invoke-direct {p0, v0, v1}, Lcrittercism/android/hs;-><init>(II)V

    .line 40
    iput-object p1, p0, Lcrittercism/android/hx;->a:Lcrittercism/android/kd;

    .line 41
    return-void
.end method


# virtual methods
.method protected final a(Lcrittercism/android/hs;)I
    .locals 2

    .prologue
    .line 95
    check-cast p1, Lcrittercism/android/hx;

    .line 97
    iget-object v0, p0, Lcrittercism/android/hx;->a:Lcrittercism/android/kd;

    iget-object v1, p1, Lcrittercism/android/hx;->a:Lcrittercism/android/kd;

    invoke-virtual {v0, v1}, Lcrittercism/android/kd;->a(Lcrittercism/android/ji;)I

    move-result v0

    return v0
.end method

.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 60
    sget-object v0, Lcrittercism/android/hk;->n:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 0

    .prologue
    .line 67
    return-void
.end method

.method public final a_(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 5

    .prologue
    .line 72
    iget-object v0, p0, Lcrittercism/android/hx;->a:Lcrittercism/android/kd;

    .line 3347
    iget-object v0, v0, Lcrittercism/android/kd;->c:Lcrittercism/android/kn;

    .line 73
    iget-object v1, p0, Lcrittercism/android/hx;->a:Lcrittercism/android/kd;

    .line 3369
    iget-object v1, v1, Lcrittercism/android/kd;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    .line 75
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 76
    invoke-static {v1}, Lcrittercism/android/ky;->a(I)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "utf16_size: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v2, v3}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 4085
    iget v2, v0, Lcrittercism/android/kn;->c:I

    .line 78
    add-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lcrittercism/android/hx;->a:Lcrittercism/android/kd;

    invoke-virtual {v3}, Lcrittercism/android/kd;->f()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v2, v3}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 81
    :cond_0
    invoke-interface {p2, v1}, Lcrittercism/android/kl;->e(I)I

    .line 82
    invoke-interface {p2, v0}, Lcrittercism/android/kl;->a(Lcrittercism/android/kn;)V

    .line 83
    const/4 v0, 0x0

    invoke-interface {p2, v0}, Lcrittercism/android/kl;->b(I)V

    .line 84
    return-void
.end method

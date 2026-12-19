.class public final Lcrittercism/android/ic;
.super Lcrittercism/android/hs;


# instance fields
.field final a:Lcrittercism/android/kk;


# direct methods
.method public constructor <init>(Lcrittercism/android/kk;)V
    .locals 2

    .prologue
    .line 48
    const/4 v0, 0x4

    invoke-interface {p1}, Lcrittercism/android/kk;->a()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x4

    invoke-direct {p0, v0, v1}, Lcrittercism/android/hs;-><init>(II)V

    .line 50
    iput-object p1, p0, Lcrittercism/android/ic;->a:Lcrittercism/android/kk;

    .line 51
    return-void
.end method


# virtual methods
.method protected final a(Lcrittercism/android/hs;)I
    .locals 2

    .prologue
    .line 117
    iget-object v0, p0, Lcrittercism/android/ic;->a:Lcrittercism/android/kk;

    .line 118
    check-cast p1, Lcrittercism/android/ic;

    iget-object v1, p1, Lcrittercism/android/ic;->a:Lcrittercism/android/kk;

    .line 120
    invoke-static {v0, v1}, Lcrittercism/android/kh;->a(Lcrittercism/android/kk;Lcrittercism/android/kk;)I

    move-result v0

    return v0
.end method

.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 62
    sget-object v0, Lcrittercism/android/hk;->i:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 4

    .prologue
    .line 67
    .line 1355
    iget-object v1, p1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 68
    iget-object v0, p0, Lcrittercism/android/ic;->a:Lcrittercism/android/kk;

    invoke-interface {v0}, Lcrittercism/android/kk;->a()I

    move-result v2

    .line 70
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_0

    .line 71
    iget-object v3, p0, Lcrittercism/android/ic;->a:Lcrittercism/android/kk;

    invoke-interface {v3, v0}, Lcrittercism/android/kk;->a(I)Lcrittercism/android/ki;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcrittercism/android/ib;->a(Lcrittercism/android/ki;)Lcrittercism/android/ia;

    .line 70
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 73
    :cond_0
    return-void
.end method

.method protected final a_(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 9

    .prologue
    const/4 v0, 0x0

    .line 93
    .line 2355
    iget-object v2, p1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 94
    iget-object v1, p0, Lcrittercism/android/ic;->a:Lcrittercism/android/kk;

    invoke-interface {v1}, Lcrittercism/android/kk;->a()I

    move-result v3

    .line 96
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 97
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/ic;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " type_list"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 98
    const/4 v1, 0x4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "  size: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v1, v4}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    move v1, v0

    .line 99
    :goto_0
    if-ge v1, v3, :cond_0

    .line 100
    iget-object v4, p0, Lcrittercism/android/ic;->a:Lcrittercism/android/kk;

    invoke-interface {v4, v1}, Lcrittercism/android/kk;->a(I)Lcrittercism/android/ki;

    move-result-object v4

    .line 101
    invoke-virtual {v2, v4}, Lcrittercism/android/ib;->b(Lcrittercism/android/ki;)I

    move-result v5

    .line 102
    const/4 v6, 0x2

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "  "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " // "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Lcrittercism/android/ki;->a_()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v6, v4}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 99
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 107
    :cond_0
    invoke-interface {p2, v3}, Lcrittercism/android/kl;->d(I)V

    .line 109
    :goto_1
    if-ge v0, v3, :cond_1

    .line 110
    iget-object v1, p0, Lcrittercism/android/ic;->a:Lcrittercism/android/kk;

    invoke-interface {v1, v0}, Lcrittercism/android/kk;->a(I)Lcrittercism/android/ki;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcrittercism/android/ib;->b(Lcrittercism/android/ki;)I

    move-result v1

    invoke-interface {p2, v1}, Lcrittercism/android/kl;->c(I)V

    .line 109
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 112
    :cond_1
    return-void
.end method

.method public final hashCode()I
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lcrittercism/android/ic;->a:Lcrittercism/android/kk;

    invoke-static {v0}, Lcrittercism/android/kh;->b(Lcrittercism/android/kk;)I

    move-result v0

    return v0
.end method

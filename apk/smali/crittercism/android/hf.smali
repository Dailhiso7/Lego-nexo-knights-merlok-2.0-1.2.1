.class public final Lcrittercism/android/hf;
.super Lcrittercism/android/hi;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0}, Lcrittercism/android/hi;-><init>()V

    .line 34
    return-void
.end method


# virtual methods
.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 39
    sget-object v0, Lcrittercism/android/hk;->a:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 0

    .prologue
    .line 52
    return-void
.end method

.method public final a(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 10

    .prologue
    const v9, 0x12345678

    const/16 v8, 0x70

    const/16 v7, 0x8

    const/4 v6, 0x4

    .line 57
    .line 1303
    iget-object v0, p1, Lcrittercism/android/gx;->d:Lcrittercism/android/hr;

    .line 57
    invoke-virtual {v0}, Lcrittercism/android/hr;->e()I

    move-result v1

    .line 1420
    iget-object v0, p1, Lcrittercism/android/gx;->b:Lcrittercism/android/hr;

    .line 1433
    iget-object v2, p1, Lcrittercism/android/gx;->d:Lcrittercism/android/hr;

    .line 60
    invoke-virtual {v0}, Lcrittercism/android/hw;->e()I

    move-result v3

    .line 61
    invoke-virtual {v2}, Lcrittercism/android/hw;->e()I

    move-result v0

    invoke-virtual {v2}, Lcrittercism/android/hw;->c_()I

    move-result v2

    add-int/2addr v0, v2

    sub-int v2, v0, v3

    .line 2153
    iget-object v0, p1, Lcrittercism/android/gx;->a:Lcrittercism/android/eh;

    .line 3030
    iget v0, v0, Lcrittercism/android/eh;->a:I

    .line 3090
    const/16 v4, 0xe

    if-lt v0, v4, :cond_1

    .line 3091
    const-string v0, "036"

    .line 3096
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "dex\n"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\u0000"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 66
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "magic: "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v5, Lcrittercism/android/kd;

    invoke-direct {v5, v4}, Lcrittercism/android/kd;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcrittercism/android/kd;->f()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v7, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 68
    const-string v0, "checksum"

    invoke-interface {p2, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 69
    const/16 v0, 0x14

    const-string v5, "signature"

    invoke-interface {p2, v0, v5}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "file_size:       "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcrittercism/android/gx;->a()I

    move-result v5

    invoke-static {v5}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "header_size:     "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "endian_tag:      "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v9}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 74
    const-string v0, "link_size:       0"

    invoke-interface {p2, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 75
    const-string v0, "link_off:        0"

    invoke-interface {p2, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "map_off:         "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 80
    :cond_0
    const/4 v0, 0x0

    :goto_1
    if-ge v0, v7, :cond_2

    .line 81
    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-interface {p2, v5}, Lcrittercism/android/kl;->b(I)V

    .line 80
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 3093
    :cond_1
    const-string v0, "035"

    goto/16 :goto_0

    .line 85
    :cond_2
    const/16 v0, 0x18

    invoke-interface {p2, v0}, Lcrittercism/android/kl;->g(I)V

    .line 87
    invoke-virtual {p1}, Lcrittercism/android/gx;->a()I

    move-result v0

    invoke-interface {p2, v0}, Lcrittercism/android/kl;->d(I)V

    .line 88
    invoke-interface {p2, v8}, Lcrittercism/android/kl;->d(I)V

    .line 89
    invoke-interface {p2, v9}, Lcrittercism/android/kl;->d(I)V

    .line 95
    invoke-interface {p2, v7}, Lcrittercism/android/kl;->g(I)V

    .line 97
    invoke-interface {p2, v1}, Lcrittercism/android/kl;->d(I)V

    .line 3316
    iget-object v0, p1, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    .line 100
    invoke-virtual {v0, p2}, Lcrittercism/android/hz;->b(Lcrittercism/android/kl;)V

    .line 3355
    iget-object v0, p1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 101
    invoke-virtual {v0, p2}, Lcrittercism/android/ib;->b(Lcrittercism/android/kl;)V

    .line 3368
    iget-object v0, p1, Lcrittercism/android/gx;->h:Lcrittercism/android/hv;

    .line 102
    invoke-virtual {v0, p2}, Lcrittercism/android/hv;->b(Lcrittercism/android/kl;)V

    .line 3381
    iget-object v0, p1, Lcrittercism/android/gx;->i:Lcrittercism/android/he;

    .line 103
    invoke-virtual {v0, p2}, Lcrittercism/android/he;->a(Lcrittercism/android/kl;)V

    .line 3394
    iget-object v0, p1, Lcrittercism/android/gx;->j:Lcrittercism/android/hq;

    .line 104
    invoke-virtual {v0, p2}, Lcrittercism/android/hq;->a(Lcrittercism/android/kl;)V

    .line 4329
    iget-object v0, p1, Lcrittercism/android/gx;->k:Lcrittercism/android/gt;

    .line 105
    invoke-virtual {v0, p2}, Lcrittercism/android/gt;->a(Lcrittercism/android/kl;)V

    .line 107
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "data_size:       "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "data_off:        "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 112
    :cond_3
    invoke-interface {p2, v2}, Lcrittercism/android/kl;->d(I)V

    .line 113
    invoke-interface {p2, v3}, Lcrittercism/android/kl;->d(I)V

    .line 114
    return-void
.end method

.method public final b_()I
    .locals 1

    .prologue
    .line 45
    const/16 v0, 0x70

    return v0
.end method

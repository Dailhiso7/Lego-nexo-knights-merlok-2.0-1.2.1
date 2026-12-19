.class public abstract Lcrittercism/android/hm;
.super Lcrittercism/android/hh;


# instance fields
.field final b:Lcrittercism/android/jz;


# direct methods
.method public constructor <init>(Lcrittercism/android/jz;)V
    .locals 1

    .prologue
    .line 39
    .line 1111
    iget-object v0, p1, Lcrittercism/android/jz;->b:Lcrittercism/android/ke;

    .line 39
    invoke-direct {p0, v0}, Lcrittercism/android/hh;-><init>(Lcrittercism/android/ke;)V

    .line 41
    iput-object p1, p0, Lcrittercism/android/hm;->b:Lcrittercism/android/jz;

    .line 42
    return-void
.end method


# virtual methods
.method public a(Lcrittercism/android/gx;)V
    .locals 2

    .prologue
    .line 53
    invoke-super {p0, p1}, Lcrittercism/android/hh;->a(Lcrittercism/android/gx;)V

    .line 1316
    iget-object v0, p1, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    .line 2107
    iget-object v1, p0, Lcrittercism/android/hm;->b:Lcrittercism/android/jz;

    .line 2120
    iget-object v1, v1, Lcrittercism/android/jz;->c:Lcrittercism/android/kb;

    .line 3114
    iget-object v1, v1, Lcrittercism/android/kb;->b:Lcrittercism/android/kd;

    .line 56
    invoke-virtual {v0, v1}, Lcrittercism/android/hz;->a(Lcrittercism/android/kd;)Lcrittercism/android/hy;

    .line 57
    return-void
.end method

.method public final a(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 9

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x2

    .line 62
    .line 3355
    iget-object v0, p1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 4316
    iget-object v1, p1, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    .line 64
    iget-object v2, p0, Lcrittercism/android/hm;->b:Lcrittercism/android/jz;

    .line 5120
    iget-object v2, v2, Lcrittercism/android/jz;->c:Lcrittercism/android/kb;

    .line 6059
    iget-object v3, p0, Lcrittercism/android/hh;->a:Lcrittercism/android/ke;

    .line 65
    invoke-virtual {v0, v3}, Lcrittercism/android/ib;->b(Lcrittercism/android/ke;)I

    move-result v0

    .line 6114
    iget-object v2, v2, Lcrittercism/android/kb;->b:Lcrittercism/android/kd;

    .line 66
    invoke-virtual {v1, v2}, Lcrittercism/android/hz;->b(Lcrittercism/android/kd;)I

    move-result v1

    .line 67
    invoke-virtual {p0, p1}, Lcrittercism/android/hm;->b(Lcrittercism/android/gx;)I

    move-result v2

    .line 69
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 70
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/hm;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcrittercism/android/hm;->b:Lcrittercism/android/jz;

    invoke-virtual {v4}, Lcrittercism/android/jz;->a_()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v8, v3}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 71
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "  class_idx: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v7, v3}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 72
    const-string v3, "  %-10s %s"

    new-array v4, v7, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/hm;->c()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x3a

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v8

    const/4 v5, 0x1

    invoke-static {v2}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v7, v3}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 74
    const/4 v3, 0x4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "  name_idx:  "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v3, v4}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 77
    :cond_0
    invoke-interface {p2, v0}, Lcrittercism/android/kl;->c(I)V

    .line 78
    invoke-interface {p2, v2}, Lcrittercism/android/kl;->c(I)V

    .line 79
    invoke-interface {p2, v1}, Lcrittercism/android/kl;->d(I)V

    .line 80
    return-void
.end method

.method protected abstract b(Lcrittercism/android/gx;)I
.end method

.method public final b_()I
    .locals 1

    .prologue
    .line 47
    const/16 v0, 0x8

    return v0
.end method

.method protected abstract c()Ljava/lang/String;
.end method

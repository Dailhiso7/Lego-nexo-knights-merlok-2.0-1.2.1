.class public final Lcrittercism/android/gy;
.super Lcrittercism/android/hs;


# instance fields
.field private final a:Lcrittercism/android/jk;

.field private b:[B


# direct methods
.method public constructor <init>(Lcrittercism/android/jk;)V
    .locals 2

    .prologue
    .line 49
    const/4 v0, 0x1

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcrittercism/android/hs;-><init>(II)V

    .line 51
    if-nez p1, :cond_0

    .line 52
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "array == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 55
    :cond_0
    iput-object p1, p0, Lcrittercism/android/gy;->a:Lcrittercism/android/jk;

    .line 56
    const/4 v0, 0x0

    iput-object v0, p0, Lcrittercism/android/gy;->b:[B

    .line 57
    return-void
.end method


# virtual methods
.method protected final a(Lcrittercism/android/hs;)I
    .locals 2

    .prologue
    .line 74
    check-cast p1, Lcrittercism/android/gy;

    .line 76
    iget-object v0, p0, Lcrittercism/android/gy;->a:Lcrittercism/android/jk;

    iget-object v1, p1, Lcrittercism/android/gy;->a:Lcrittercism/android/jk;

    invoke-virtual {v0, v1}, Lcrittercism/android/jk;->a(Lcrittercism/android/ji;)I

    move-result v0

    return v0
.end method

.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 62
    sget-object v0, Lcrittercism/android/hk;->q:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 1

    .prologue
    .line 87
    iget-object v0, p0, Lcrittercism/android/gy;->a:Lcrittercism/android/jk;

    invoke-static {p1, v0}, Lcrittercism/android/if;->a(Lcrittercism/android/gx;Lcrittercism/android/ji;)V

    .line 88
    return-void
.end method

.method protected final a(Lcrittercism/android/hw;I)V
    .locals 4

    .prologue
    .line 95
    new-instance v0, Lcrittercism/android/ko;

    invoke-direct {v0}, Lcrittercism/android/ko;-><init>()V

    .line 96
    new-instance v1, Lcrittercism/android/if;

    .line 1089
    iget-object v2, p1, Lcrittercism/android/hw;->b:Lcrittercism/android/gx;

    .line 96
    invoke-direct {v1, v2, v0}, Lcrittercism/android/if;-><init>(Lcrittercism/android/gx;Lcrittercism/android/kl;)V

    .line 98
    iget-object v2, p0, Lcrittercism/android/gy;->a:Lcrittercism/android/jk;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcrittercism/android/if;->a(Lcrittercism/android/jk;Z)V

    .line 99
    invoke-virtual {v0}, Lcrittercism/android/ko;->e()[B

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/gy;->b:[B

    .line 100
    iget-object v0, p0, Lcrittercism/android/gy;->b:[B

    array-length v0, v0

    invoke-virtual {p0, v0}, Lcrittercism/android/gy;->a(I)V

    .line 101
    return-void
.end method

.method protected final a_(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 3

    .prologue
    .line 106
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v0

    .line 108
    if-eqz v0, :cond_0

    .line 109
    const/4 v0, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/gy;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " encoded array"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 116
    new-instance v0, Lcrittercism/android/if;

    invoke-direct {v0, p1, p2}, Lcrittercism/android/if;-><init>(Lcrittercism/android/gx;Lcrittercism/android/kl;)V

    .line 117
    iget-object v1, p0, Lcrittercism/android/gy;->a:Lcrittercism/android/jk;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcrittercism/android/if;->a(Lcrittercism/android/jk;Z)V

    .line 121
    :goto_0
    return-void

    .line 119
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gy;->b:[B

    invoke-interface {p2, v0}, Lcrittercism/android/kl;->a([B)V

    goto :goto_0
.end method

.method public final hashCode()I
    .locals 1

    .prologue
    .line 68
    iget-object v0, p0, Lcrittercism/android/gy;->a:Lcrittercism/android/jk;

    invoke-virtual {v0}, Lcrittercism/android/jk;->hashCode()I

    move-result v0

    return v0
.end method

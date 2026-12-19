.class public final Lcrittercism/android/hp;
.super Lcrittercism/android/hm;


# direct methods
.method public constructor <init>(Lcrittercism/android/jl;)V
    .locals 0

    .prologue
    .line 31
    invoke-direct {p0, p1}, Lcrittercism/android/hm;-><init>(Lcrittercism/android/jz;)V

    .line 32
    return-void
.end method


# virtual methods
.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 37
    sget-object v0, Lcrittercism/android/hk;->f:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 2

    .prologue
    .line 43
    invoke-super {p0, p1}, Lcrittercism/android/hm;->a(Lcrittercism/android/gx;)V

    .line 1368
    iget-object v1, p1, Lcrittercism/android/gx;->h:Lcrittercism/android/hv;

    .line 2107
    iget-object v0, p0, Lcrittercism/android/hm;->b:Lcrittercism/android/jz;

    .line 2055
    check-cast v0, Lcrittercism/android/jl;

    .line 3061
    iget-object v0, v0, Lcrittercism/android/jl;->a:Lcrittercism/android/kg;

    .line 46
    invoke-virtual {v1, v0}, Lcrittercism/android/hv;->a(Lcrittercism/android/kg;)Lcrittercism/android/hu;

    .line 47
    return-void
.end method

.method protected final b(Lcrittercism/android/gx;)I
    .locals 2

    .prologue
    .line 61
    .line 3368
    iget-object v1, p1, Lcrittercism/android/gx;->h:Lcrittercism/android/hv;

    .line 4107
    iget-object v0, p0, Lcrittercism/android/hm;->b:Lcrittercism/android/jz;

    .line 4055
    check-cast v0, Lcrittercism/android/jl;

    .line 5061
    iget-object v0, v0, Lcrittercism/android/jl;->a:Lcrittercism/android/kg;

    .line 62
    invoke-virtual {v1, v0}, Lcrittercism/android/hv;->b(Lcrittercism/android/kg;)I

    move-result v0

    return v0
.end method

.method protected final c()Ljava/lang/String;
    .locals 1

    .prologue
    .line 68
    const-string v0, "proto_idx"

    return-object v0
.end method

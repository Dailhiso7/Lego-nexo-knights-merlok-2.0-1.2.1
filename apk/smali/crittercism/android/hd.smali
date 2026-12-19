.class public final Lcrittercism/android/hd;
.super Lcrittercism/android/hm;


# direct methods
.method public constructor <init>(Lcrittercism/android/jr;)V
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
    sget-object v0, Lcrittercism/android/hk;->e:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 2

    .prologue
    .line 43
    invoke-super {p0, p1}, Lcrittercism/android/hm;->a(Lcrittercism/android/gx;)V

    .line 1355
    iget-object v1, p1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 2107
    iget-object v0, p0, Lcrittercism/android/hm;->b:Lcrittercism/android/jz;

    .line 2055
    check-cast v0, Lcrittercism/android/jr;

    .line 46
    invoke-virtual {v0}, Lcrittercism/android/jr;->b()Lcrittercism/android/ki;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcrittercism/android/ib;->a(Lcrittercism/android/ki;)Lcrittercism/android/ia;

    .line 47
    return-void
.end method

.method protected final b(Lcrittercism/android/gx;)I
    .locals 2

    .prologue
    .line 61
    .line 2355
    iget-object v1, p1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 3107
    iget-object v0, p0, Lcrittercism/android/hm;->b:Lcrittercism/android/jz;

    .line 3055
    check-cast v0, Lcrittercism/android/jr;

    .line 62
    invoke-virtual {v0}, Lcrittercism/android/jr;->b()Lcrittercism/android/ki;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcrittercism/android/ib;->b(Lcrittercism/android/ki;)I

    move-result v0

    return v0
.end method

.method protected final c()Ljava/lang/String;
    .locals 1

    .prologue
    .line 68
    const-string v0, "type_idx"

    return-object v0
.end method

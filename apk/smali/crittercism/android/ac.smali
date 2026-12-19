.class public final Lcrittercism/android/ac;
.super Lcrittercism/android/aa;


# direct methods
.method public constructor <init>(Lcrittercism/android/v;)V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0, p1}, Lcrittercism/android/aa;-><init>(Lcrittercism/android/v;)V

    .line 9
    return-void
.end method


# virtual methods
.method protected final g()Lcrittercism/android/v;
    .locals 2

    .prologue
    .line 15
    .line 1202
    iget-boolean v0, p0, Lcrittercism/android/aa;->f:Z

    .line 15
    if-eqz v0, :cond_0

    .line 18
    new-instance v0, Lcrittercism/android/y;

    invoke-direct {v0, p0}, Lcrittercism/android/y;-><init>(Lcrittercism/android/v;)V

    .line 39
    :goto_0
    return-object v0

    .line 2161
    :cond_0
    iget-boolean v0, p0, Lcrittercism/android/aa;->d:Z

    .line 20
    if-eqz v0, :cond_1

    .line 2169
    iget v0, p0, Lcrittercism/android/aa;->e:I

    .line 20
    if-lez v0, :cond_1

    .line 23
    new-instance v0, Lcrittercism/android/w;

    .line 3169
    iget v1, p0, Lcrittercism/android/aa;->e:I

    .line 23
    invoke-direct {v0, p0, v1}, Lcrittercism/android/w;-><init>(Lcrittercism/android/v;I)V

    goto :goto_0

    .line 4132
    :cond_1
    iget-object v0, p0, Lcrittercism/android/v;->a:Lcrittercism/android/ab;

    .line 34
    invoke-virtual {p0}, Lcrittercism/android/ac;->a()I

    move-result v1

    invoke-interface {v0, v1}, Lcrittercism/android/ab;->b(I)V

    .line 5132
    iget-object v0, p0, Lcrittercism/android/v;->a:Lcrittercism/android/ab;

    .line 35
    invoke-interface {v0}, Lcrittercism/android/ab;->b()Lcrittercism/android/v;

    move-result-object v0

    goto :goto_0
.end method

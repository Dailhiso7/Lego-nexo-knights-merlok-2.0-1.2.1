.class public abstract Lcrittercism/android/fj;
.super Lcrittercism/android/ep;


# direct methods
.method public constructor <init>(Lcrittercism/android/jf;)V
    .locals 2

    .prologue
    .line 36
    sget-object v0, Lcrittercism/android/es;->a:Lcrittercism/android/er;

    sget-object v1, Lcrittercism/android/ja;->a:Lcrittercism/android/ja;

    invoke-direct {p0, v0, p1, v1}, Lcrittercism/android/ep;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    .line 37
    return-void
.end method


# virtual methods
.method public final a(Lcrittercism/android/er;)Lcrittercism/android/ep;
    .locals 2

    .prologue
    .line 54
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "unsupported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final a(Lcrittercism/android/kl;)V
    .locals 0

    .prologue
    .line 49
    return-void
.end method

.method public c(I)Lcrittercism/android/ep;
    .locals 1

    .prologue
    .line 60
    .line 1194
    iget-object v0, p0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 60
    invoke-virtual {v0, p1}, Lcrittercism/android/ja;->c(I)Lcrittercism/android/ja;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcrittercism/android/fj;->a(Lcrittercism/android/ja;)Lcrittercism/android/ep;

    move-result-object v0

    return-object v0
.end method

.method public final f()I
    .locals 1

    .prologue
    .line 42
    const/4 v0, 0x0

    return v0
.end method

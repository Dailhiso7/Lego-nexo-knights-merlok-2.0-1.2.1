.class public final Lcrittercism/android/ix;
.super Lcrittercism/android/ir;


# direct methods
.method public constructor <init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/ja;Lcrittercism/android/ji;)V
    .locals 2

    .prologue
    .line 42
    invoke-direct/range {p0 .. p5}, Lcrittercism/android/ir;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/ja;Lcrittercism/android/ji;)V

    .line 1350
    iget v0, p1, Lcrittercism/android/jc;->c:I

    .line 44
    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 45
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bogus branchingness"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 47
    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Lcrittercism/android/it$b;)V
    .locals 0

    .prologue
    .line 58
    invoke-interface {p1, p0}, Lcrittercism/android/it$b;->a(Lcrittercism/android/ix;)V

    .line 59
    return-void
.end method

.method public final c()Lcrittercism/android/kk;
    .locals 1

    .prologue
    .line 52
    sget-object v0, Lcrittercism/android/kh;->a:Lcrittercism/android/kh;

    return-object v0
.end method

.class public final Lcrittercism/android/em;
.super Lcrittercism/android/fj;


# direct methods
.method public constructor <init>(Lcrittercism/android/jf;)V
    .locals 0

    .prologue
    .line 37
    invoke-direct {p0, p1}, Lcrittercism/android/fj;-><init>(Lcrittercism/android/jf;)V

    .line 38
    return-void
.end method


# virtual methods
.method public final a(Lcrittercism/android/ja;)Lcrittercism/android/ep;
    .locals 2

    .prologue
    .line 43
    new-instance v0, Lcrittercism/android/em;

    .line 1185
    iget-object v1, p0, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 43
    invoke-direct {v0, v1}, Lcrittercism/android/em;-><init>(Lcrittercism/android/jf;)V

    return-object v0
.end method

.method protected final a()Ljava/lang/String;
    .locals 1

    .prologue
    .line 49
    const/4 v0, 0x0

    return-object v0
.end method

.method protected final a(Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 55
    const-string v0, "code-address"

    return-object v0
.end method

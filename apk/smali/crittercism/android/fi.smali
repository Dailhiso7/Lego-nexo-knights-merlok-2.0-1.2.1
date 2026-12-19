.class public abstract Lcrittercism/android/fi;
.super Lcrittercism/android/ep;


# direct methods
.method public constructor <init>(Lcrittercism/android/jf;Lcrittercism/android/ja;)V
    .locals 1

    .prologue
    .line 35
    sget-object v0, Lcrittercism/android/es;->a:Lcrittercism/android/er;

    invoke-direct {p0, v0, p1, p2}, Lcrittercism/android/ep;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    .line 36
    return-void
.end method


# virtual methods
.method public final a(Lcrittercism/android/er;)Lcrittercism/android/ep;
    .locals 2

    .prologue
    .line 41
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "unsupported"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c(I)Lcrittercism/android/ep;
    .locals 1

    .prologue
    .line 47
    .line 1194
    iget-object v0, p0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 47
    invoke-virtual {v0, p1}, Lcrittercism/android/ja;->c(I)Lcrittercism/android/ja;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcrittercism/android/fi;->a(Lcrittercism/android/ja;)Lcrittercism/android/ep;

    move-result-object v0

    return-object v0
.end method

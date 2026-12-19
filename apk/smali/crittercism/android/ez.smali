.class public final Lcrittercism/android/ez;
.super Lcrittercism/android/fj;


# instance fields
.field final a:Lcrittercism/android/iz;


# direct methods
.method private constructor <init>(Lcrittercism/android/jf;Lcrittercism/android/iz;)V
    .locals 2

    .prologue
    .line 56
    invoke-direct {p0, p1}, Lcrittercism/android/fj;-><init>(Lcrittercism/android/jf;)V

    .line 58
    if-nez p2, :cond_0

    .line 59
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "local == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 62
    :cond_0
    iput-object p2, p0, Lcrittercism/android/ez;->a:Lcrittercism/android/iz;

    .line 63
    return-void
.end method

.method public static a(Lcrittercism/android/iz;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1347
    iget-object v1, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    .line 43
    invoke-virtual {v1}, Lcrittercism/android/iv;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2337
    iget-object v1, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    .line 43
    invoke-interface {v1}, Lcrittercism/android/kj;->a_()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final a(Lcrittercism/android/ja;)Lcrittercism/android/ep;
    .locals 3

    .prologue
    .line 74
    new-instance v0, Lcrittercism/android/ez;

    .line 4185
    iget-object v1, p0, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 74
    iget-object v2, p0, Lcrittercism/android/ez;->a:Lcrittercism/android/iz;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/ez;-><init>(Lcrittercism/android/jf;Lcrittercism/android/iz;)V

    return-object v0
.end method

.method protected final a()Ljava/lang/String;
    .locals 1

    .prologue
    .line 90
    iget-object v0, p0, Lcrittercism/android/ez;->a:Lcrittercism/android/iz;

    invoke-virtual {v0}, Lcrittercism/android/iz;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected final a(Z)Ljava/lang/String;
    .locals 2

    .prologue
    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "local-start "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcrittercism/android/ez;->a:Lcrittercism/android/iz;

    invoke-static {v1}, Lcrittercism/android/ez;->a(Lcrittercism/android/iz;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c(I)Lcrittercism/android/ep;
    .locals 3

    .prologue
    .line 68
    new-instance v0, Lcrittercism/android/ez;

    .line 3185
    iget-object v1, p0, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 68
    iget-object v2, p0, Lcrittercism/android/ez;->a:Lcrittercism/android/iz;

    invoke-virtual {v2, p1}, Lcrittercism/android/iz;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcrittercism/android/ez;-><init>(Lcrittercism/android/jf;Lcrittercism/android/iz;)V

    return-object v0
.end method

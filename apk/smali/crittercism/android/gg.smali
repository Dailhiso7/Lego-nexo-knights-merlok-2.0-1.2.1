.class public final Lcrittercism/android/gg;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 34
    new-instance v0, Lcrittercism/android/gg;

    invoke-direct {v0}, Lcrittercism/android/gg;-><init>()V

    sput-object v0, Lcrittercism/android/gg;->b:Lcrittercism/android/ev;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0}, Lcrittercism/android/ev;-><init>()V

    .line 42
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .prologue
    .line 64
    const/4 v0, 0x3

    return v0
.end method

.method public final a(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1194
    iget-object v1, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 47
    invoke-static {v1}, Lcrittercism/android/gg;->b(Lcrittercism/android/ja;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcrittercism/android/gg;->f(Lcrittercism/android/ep;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/ep;Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 54
    if-eqz p2, :cond_0

    .line 55
    invoke-static {p1}, Lcrittercism/android/gg;->g(Lcrittercism/android/ep;)Ljava/lang/String;

    move-result-object v0

    .line 57
    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public final a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 99
    .line 4194
    iget-object v2, p2, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    move-object v0, p2

    .line 100
    check-cast v0, Lcrittercism/android/en;

    invoke-virtual {v0}, Lcrittercism/android/en;->b()I

    move-result v3

    .line 5124
    iget-object v0, v2, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 101
    if-nez v0, :cond_0

    move v0, v1

    .line 102
    :goto_0
    invoke-virtual {v2}, Lcrittercism/android/ja;->b()I

    move-result v1

    .line 104
    invoke-static {p2, v1}, Lcrittercism/android/gg;->a(Lcrittercism/android/ep;I)S

    move-result v1

    int-to-short v2, v3

    int-to-short v0, v0

    invoke-static {p1, v1, v2, v0}, Lcrittercism/android/gg;->a(Lcrittercism/android/kl;SSS)V

    .line 105
    return-void

    .line 101
    :cond_0
    invoke-virtual {v2, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 5327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    goto :goto_0
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 70
    instance-of v1, p1, Lcrittercism/android/en;

    if-nez v1, :cond_1

    .line 90
    :cond_0
    :goto_0
    return v0

    .line 74
    :cond_1
    check-cast p1, Lcrittercism/android/en;

    .line 75
    invoke-virtual {p1}, Lcrittercism/android/en;->b()I

    move-result v1

    .line 2107
    iget-object v2, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 78
    invoke-static {v1}, Lcrittercism/android/gg;->e(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 82
    instance-of v1, v2, Lcrittercism/android/ka;

    if-nez v1, :cond_2

    instance-of v1, v2, Lcrittercism/android/ke;

    if-eqz v1, :cond_0

    .line 2194
    :cond_2
    iget-object v1, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 3124
    iget-object v2, v1, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v2, v2

    .line 90
    if-eqz v2, :cond_3

    invoke-static {v1}, Lcrittercism/android/gg;->c(Lcrittercism/android/ja;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, v0}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    .line 3327
    iget v2, v2, Lcrittercism/android/iz;->a:I

    .line 90
    invoke-static {v2}, Lcrittercism/android/gg;->e(I)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcrittercism/android/ja;->b()I

    move-result v1

    invoke-static {v1}, Lcrittercism/android/gg;->c(I)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_3
    const/4 v0, 0x1

    goto :goto_0
.end method

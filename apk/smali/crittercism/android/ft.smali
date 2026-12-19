.class public final Lcrittercism/android/ft;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 33
    new-instance v0, Lcrittercism/android/ft;

    invoke-direct {v0}, Lcrittercism/android/ft;-><init>()V

    sput-object v0, Lcrittercism/android/ft;->b:Lcrittercism/android/ev;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 39
    invoke-direct {p0}, Lcrittercism/android/ev;-><init>()V

    .line 41
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .prologue
    .line 59
    const/4 v0, 0x2

    return v0
.end method

.method public final a(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 46
    .line 1194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 47
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcrittercism/android/ft;->d(Lcrittercism/android/ep;)Ljava/lang/String;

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
    .line 53
    invoke-static {p1}, Lcrittercism/android/ft;->e(Lcrittercism/android/ep;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
    .locals 3

    .prologue
    .line 99
    .line 5194
    iget-object v1, p2, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    move-object v0, p2

    .line 100
    check-cast v0, Lcrittercism/android/fh;

    invoke-virtual {v0}, Lcrittercism/android/fh;->b()I

    move-result v0

    .line 102
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v1

    .line 5327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 102
    invoke-static {p2, v1}, Lcrittercism/android/ft;->a(Lcrittercism/android/ep;I)S

    move-result v1

    int-to-short v0, v0

    invoke-static {p1, v1, v0}, Lcrittercism/android/ft;->a(Lcrittercism/android/kl;SS)V

    .line 105
    return-void
.end method

.method public final a(Lcrittercism/android/fh;)Z
    .locals 1

    .prologue
    .line 90
    invoke-virtual {p1}, Lcrittercism/android/fh;->b()I

    move-result v0

    .line 93
    if-eqz v0, :cond_0

    invoke-static {v0}, Lcrittercism/android/ft;->d(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 65
    .line 2194
    iget-object v2, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 67
    instance-of v3, p1, Lcrittercism/android/fh;

    if-eqz v3, :cond_0

    .line 3124
    iget-object v3, v2, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v3, v3

    .line 67
    if-ne v3, v0, :cond_0

    invoke-virtual {v2, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    .line 3327
    iget v2, v2, Lcrittercism/android/iz;->a:I

    .line 67
    invoke-static {v2}, Lcrittercism/android/ft;->c(I)Z

    move-result v2

    if-nez v2, :cond_2

    :cond_0
    move v0, v1

    .line 74
    :cond_1
    :goto_0
    return v0

    .line 73
    :cond_2
    check-cast p1, Lcrittercism/android/fh;

    .line 74
    invoke-virtual {p1}, Lcrittercism/android/fh;->g()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, p1}, Lcrittercism/android/ft;->a(Lcrittercism/android/fh;)Z

    move-result v0

    goto :goto_0
.end method

.method public final c(Lcrittercism/android/ep;)Ljava/util/BitSet;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 80
    .line 4194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 81
    new-instance v1, Ljava/util/BitSet;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/BitSet;-><init>(I)V

    .line 83
    invoke-virtual {v0, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 4327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 83
    invoke-static {v0}, Lcrittercism/android/ft;->c(I)Z

    move-result v0

    invoke-virtual {v1, v3, v0}, Ljava/util/BitSet;->set(IZ)V

    .line 84
    return-object v1
.end method

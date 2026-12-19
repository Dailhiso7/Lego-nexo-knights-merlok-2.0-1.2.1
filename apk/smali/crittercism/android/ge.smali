.class public final Lcrittercism/android/ge;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 33
    new-instance v0, Lcrittercism/android/ge;

    invoke-direct {v0}, Lcrittercism/android/ge;-><init>()V

    sput-object v0, Lcrittercism/android/ge;->b:Lcrittercism/android/ev;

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
    .line 60
    const/4 v0, 0x3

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

    move-result-object v2

    invoke-virtual {v2}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/ep;Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 54
    const-string v0, ""

    return-object v0
.end method

.method public final a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 87
    .line 7194
    iget-object v0, p2, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 89
    invoke-static {p2, v2}, Lcrittercism/android/ge;->a(Lcrittercism/android/ep;I)S

    move-result v1

    invoke-virtual {v0, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    .line 7327
    iget v2, v2, Lcrittercism/android/iz;->a:I

    .line 89
    int-to-short v2, v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 8327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 89
    int-to-short v0, v0

    invoke-static {p1, v1, v2, v0}, Lcrittercism/android/ge;->a(Lcrittercism/android/kl;SSS)V

    .line 93
    return-void
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 66
    .line 2194
    iget-object v2, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 67
    instance-of v3, p1, Lcrittercism/android/ff;

    if-eqz v3, :cond_0

    .line 3124
    iget-object v3, v2, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v3, v3

    .line 67
    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    invoke-virtual {v2, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v3

    .line 3327
    iget v3, v3, Lcrittercism/android/iz;->a:I

    .line 67
    invoke-static {v3}, Lcrittercism/android/ge;->e(I)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2, v0}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    .line 4327
    iget v2, v2, Lcrittercism/android/iz;->a:I

    .line 67
    invoke-static {v2}, Lcrittercism/android/ge;->e(I)Z

    move-result v2

    if-eqz v2, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public final c(Lcrittercism/android/ep;)Ljava/util/BitSet;
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 76
    .line 5194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 77
    new-instance v1, Ljava/util/BitSet;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/BitSet;-><init>(I)V

    .line 79
    invoke-virtual {v0, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    .line 5327
    iget v2, v2, Lcrittercism/android/iz;->a:I

    .line 79
    invoke-static {v2}, Lcrittercism/android/ge;->e(I)Z

    move-result v2

    invoke-virtual {v1, v3, v2}, Ljava/util/BitSet;->set(IZ)V

    .line 80
    invoke-virtual {v0, v4}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 6327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 80
    invoke-static {v0}, Lcrittercism/android/ge;->e(I)Z

    move-result v0

    invoke-virtual {v1, v4, v0}, Ljava/util/BitSet;->set(IZ)V

    .line 81
    return-object v1
.end method

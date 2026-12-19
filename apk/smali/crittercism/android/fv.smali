.class public final Lcrittercism/android/fv;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 36
    new-instance v0, Lcrittercism/android/fv;

    invoke-direct {v0}, Lcrittercism/android/fv;-><init>()V

    sput-object v0, Lcrittercism/android/fv;->b:Lcrittercism/android/ev;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 42
    invoke-direct {p0}, Lcrittercism/android/ev;-><init>()V

    .line 44
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .prologue
    .line 67
    const/4 v0, 0x2

    return v0
.end method

.method public final a(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 49
    .line 1194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 50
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

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcrittercism/android/fv;->f(Lcrittercism/android/ep;)Ljava/lang/String;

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
    .line 57
    if-eqz p2, :cond_0

    .line 58
    invoke-static {p1}, Lcrittercism/android/fv;->g(Lcrittercism/android/ep;)Ljava/lang/String;

    move-result-object v0

    .line 60
    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public final a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
    .locals 4

    .prologue
    .line 107
    .line 7194
    iget-object v1, p2, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    move-object v0, p2

    .line 108
    check-cast v0, Lcrittercism/android/en;

    invoke-virtual {v0}, Lcrittercism/android/en;->b()I

    move-result v0

    .line 110
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    .line 7327
    iget v2, v2, Lcrittercism/android/iz;->a:I

    .line 110
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v1

    .line 8327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 110
    invoke-static {v2, v1}, Lcrittercism/android/fv;->b(II)I

    move-result v1

    invoke-static {p2, v1}, Lcrittercism/android/fv;->a(Lcrittercism/android/ep;I)S

    move-result v1

    int-to-short v0, v0

    invoke-static {p1, v1, v0}, Lcrittercism/android/fv;->a(Lcrittercism/android/kl;SS)V

    .line 114
    return-void
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 73
    .line 2194
    iget-object v2, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 74
    instance-of v3, p1, Lcrittercism/android/en;

    if-eqz v3, :cond_0

    .line 3124
    iget-object v3, v2, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v3, v3

    .line 74
    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    invoke-virtual {v2, v0}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v3

    .line 3327
    iget v3, v3, Lcrittercism/android/iz;->a:I

    .line 74
    invoke-static {v3}, Lcrittercism/android/fv;->a(I)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    .line 4327
    iget v2, v2, Lcrittercism/android/iz;->a:I

    .line 74
    invoke-static {v2}, Lcrittercism/android/fv;->a(I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 89
    :cond_0
    :goto_0
    return v0

    .line 81
    :cond_1
    check-cast p1, Lcrittercism/android/en;

    .line 82
    invoke-virtual {p1}, Lcrittercism/android/en;->b()I

    move-result v2

    .line 84
    invoke-static {v2}, Lcrittercism/android/fv;->e(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 5107
    iget-object v2, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 89
    instance-of v3, v2, Lcrittercism/android/ke;

    if-nez v3, :cond_2

    instance-of v2, v2, Lcrittercism/android/jr;

    if-eqz v2, :cond_0

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method public final c(Lcrittercism/android/ep;)Ljava/util/BitSet;
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 96
    .line 5194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 97
    new-instance v1, Ljava/util/BitSet;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/BitSet;-><init>(I)V

    .line 99
    invoke-virtual {v0, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    .line 5327
    iget v2, v2, Lcrittercism/android/iz;->a:I

    .line 99
    invoke-static {v2}, Lcrittercism/android/fv;->a(I)Z

    move-result v2

    invoke-virtual {v1, v3, v2}, Ljava/util/BitSet;->set(IZ)V

    .line 100
    invoke-virtual {v0, v4}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 6327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 100
    invoke-static {v0}, Lcrittercism/android/fv;->a(I)Z

    move-result v0

    invoke-virtual {v1, v4, v0}, Ljava/util/BitSet;->set(IZ)V

    .line 101
    return-object v1
.end method

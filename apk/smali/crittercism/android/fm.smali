.class public final Lcrittercism/android/fm;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 35
    new-instance v0, Lcrittercism/android/fm;

    invoke-direct {v0}, Lcrittercism/android/fm;-><init>()V

    sput-object v0, Lcrittercism/android/fm;->b:Lcrittercism/android/ev;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 41
    invoke-direct {p0}, Lcrittercism/android/ev;-><init>()V

    .line 43
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .prologue
    .line 64
    const/4 v0, 0x1

    return v0
.end method

.method public final a(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 4

    .prologue
    .line 48
    .line 1194
    iget-object v1, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 49
    check-cast p1, Lcrittercism/android/en;

    .line 2107
    iget-object v0, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 49
    check-cast v0, Lcrittercism/android/jx;

    .line 51
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v1

    invoke-virtual {v1}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcrittercism/android/fm;->a(Lcrittercism/android/jx;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/ep;Z)Ljava/lang/String;
    .locals 2

    .prologue
    .line 57
    check-cast p1, Lcrittercism/android/en;

    .line 3107
    iget-object v0, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 57
    check-cast v0, Lcrittercism/android/jx;

    .line 58
    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcrittercism/android/fm;->a(Lcrittercism/android/jx;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
    .locals 3

    .prologue
    .line 103
    .line 7194
    iget-object v1, p2, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    move-object v0, p2

    .line 104
    check-cast v0, Lcrittercism/android/en;

    .line 8107
    iget-object v0, v0, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 104
    check-cast v0, Lcrittercism/android/jx;

    invoke-virtual {v0}, Lcrittercism/android/jx;->g()I

    move-result v0

    .line 107
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v1

    .line 8327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 107
    and-int/lit8 v0, v0, 0xf

    invoke-static {v1, v0}, Lcrittercism/android/fm;->b(II)I

    move-result v0

    invoke-static {p2, v0}, Lcrittercism/android/fm;->a(Lcrittercism/android/ep;I)S

    move-result v0

    .line 8592
    invoke-interface {p1, v0}, Lcrittercism/android/kl;->c(I)V

    .line 109
    return-void
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 4

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 70
    .line 3194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 72
    instance-of v3, p1, Lcrittercism/android/en;

    if-eqz v3, :cond_0

    .line 4124
    iget-object v3, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v3, v3

    .line 72
    if-ne v3, v2, :cond_0

    invoke-virtual {v0, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 4327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 72
    invoke-static {v0}, Lcrittercism/android/fm;->a(I)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    move v0, v1

    .line 87
    :goto_0
    return v0

    .line 78
    :cond_1
    check-cast p1, Lcrittercism/android/en;

    .line 5107
    iget-object v0, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 81
    instance-of v3, v0, Lcrittercism/android/jx;

    if-nez v3, :cond_2

    move v0, v1

    .line 82
    goto :goto_0

    .line 85
    :cond_2
    check-cast v0, Lcrittercism/android/jx;

    .line 87
    invoke-virtual {v0}, Lcrittercism/android/jx;->f()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Lcrittercism/android/jx;->g()I

    move-result v0

    .line 5378
    const/4 v3, -0x8

    if-lt v0, v3, :cond_3

    const/4 v3, 0x7

    if-gt v0, v3, :cond_3

    move v0, v2

    .line 87
    :goto_1
    if-eqz v0, :cond_4

    move v0, v2

    goto :goto_0

    :cond_3
    move v0, v1

    .line 5378
    goto :goto_1

    :cond_4
    move v0, v1

    .line 87
    goto :goto_0
.end method

.method public final c(Lcrittercism/android/ep;)Ljava/util/BitSet;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 93
    .line 6194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 94
    new-instance v1, Ljava/util/BitSet;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/BitSet;-><init>(I)V

    .line 96
    invoke-virtual {v0, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 6327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 96
    invoke-static {v0}, Lcrittercism/android/fm;->a(I)Z

    move-result v0

    invoke-virtual {v1, v3, v0}, Ljava/util/BitSet;->set(IZ)V

    .line 97
    return-object v1
.end method

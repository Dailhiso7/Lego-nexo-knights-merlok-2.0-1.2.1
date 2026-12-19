.class public final Lcrittercism/android/gi;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 36
    new-instance v0, Lcrittercism/android/gi;

    invoke-direct {v0}, Lcrittercism/android/gi;-><init>()V

    sput-object v0, Lcrittercism/android/gi;->b:Lcrittercism/android/ev;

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
    .line 65
    const/4 v0, 0x5

    return v0
.end method

.method public final a(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 4

    .prologue
    .line 49
    .line 1194
    iget-object v1, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 50
    check-cast p1, Lcrittercism/android/en;

    .line 2107
    iget-object v0, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 50
    check-cast v0, Lcrittercism/android/jx;

    .line 52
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

    invoke-static {v0}, Lcrittercism/android/gi;->a(Lcrittercism/android/jx;)Ljava/lang/String;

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
    .line 58
    check-cast p1, Lcrittercism/android/en;

    .line 3107
    iget-object v0, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 58
    check-cast v0, Lcrittercism/android/jx;

    .line 59
    const/16 v1, 0x40

    invoke-static {v0, v1}, Lcrittercism/android/gi;->a(Lcrittercism/android/jx;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
    .locals 8

    .prologue
    .line 97
    .line 6194
    iget-object v1, p2, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    move-object v0, p2

    .line 98
    check-cast v0, Lcrittercism/android/en;

    .line 7107
    iget-object v0, v0, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 98
    check-cast v0, Lcrittercism/android/jw;

    .line 8085
    iget-wide v6, v0, Lcrittercism/android/jw;->c:J

    .line 101
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 8327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 101
    invoke-static {p2, v0}, Lcrittercism/android/gi;->a(Lcrittercism/android/ep;I)S

    move-result v1

    .line 8712
    long-to-int v0, v6

    int-to-short v2, v0

    const/16 v0, 0x10

    shr-long v4, v6, v0

    long-to-int v0, v4

    int-to-short v3, v0

    const/16 v0, 0x20

    shr-long v4, v6, v0

    long-to-int v0, v4

    int-to-short v4, v0

    const/16 v0, 0x30

    shr-long/2addr v6, v0

    long-to-int v0, v6

    int-to-short v5, v0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcrittercism/android/ev;->a(Lcrittercism/android/kl;SSSSS)V

    .line 102
    return-void
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 71
    .line 3194
    iget-object v1, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 72
    instance-of v2, p1, Lcrittercism/android/en;

    if-eqz v2, :cond_0

    .line 4124
    iget-object v2, v1, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v2, v2

    .line 72
    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    invoke-virtual {v1, v0}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v1

    .line 4327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 72
    invoke-static {v1}, Lcrittercism/android/gi;->c(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 81
    :cond_0
    :goto_0
    return v0

    .line 78
    :cond_1
    check-cast p1, Lcrittercism/android/en;

    .line 5107
    iget-object v0, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 81
    instance-of v0, v0, Lcrittercism/android/jw;

    goto :goto_0
.end method

.method public final c(Lcrittercism/android/ep;)Ljava/util/BitSet;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 87
    .line 5194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 88
    new-instance v1, Ljava/util/BitSet;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/BitSet;-><init>(I)V

    .line 90
    invoke-virtual {v0, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 5327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 90
    invoke-static {v0}, Lcrittercism/android/gi;->c(I)Z

    move-result v0

    invoke-virtual {v1, v3, v0}, Ljava/util/BitSet;->set(IZ)V

    .line 91
    return-object v1
.end method

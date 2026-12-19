.class public final Lcrittercism/android/fn;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 33
    new-instance v0, Lcrittercism/android/fn;

    invoke-direct {v0}, Lcrittercism/android/fn;-><init>()V

    sput-object v0, Lcrittercism/android/fn;->b:Lcrittercism/android/ev;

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
    const/4 v0, 0x1

    return v0
.end method

.method public final a(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 46
    .line 1194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 47
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/iz;->g()Ljava/lang/String;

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
    .locals 2

    .prologue
    .line 85
    .line 5194
    iget-object v0, p2, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 86
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 5327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 86
    invoke-static {p2, v0}, Lcrittercism/android/fn;->a(Lcrittercism/android/ep;I)S

    move-result v0

    .line 5592
    invoke-interface {p1, v0}, Lcrittercism/android/kl;->c(I)V

    .line 87
    return-void
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 4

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
    if-ne v3, v0, :cond_0

    invoke-virtual {v2, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    .line 3327
    iget v2, v2, Lcrittercism/android/iz;->a:I

    .line 67
    invoke-static {v2}, Lcrittercism/android/fn;->c(I)Z

    move-result v2

    if-eqz v2, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public final c(Lcrittercism/android/ep;)Ljava/util/BitSet;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 75
    .line 4194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 76
    new-instance v1, Ljava/util/BitSet;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/BitSet;-><init>(I)V

    .line 78
    invoke-virtual {v0, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 4327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 78
    invoke-static {v0}, Lcrittercism/android/fn;->c(I)Z

    move-result v0

    invoke-virtual {v1, v3, v0}, Ljava/util/BitSet;->set(IZ)V

    .line 79
    return-object v1
.end method

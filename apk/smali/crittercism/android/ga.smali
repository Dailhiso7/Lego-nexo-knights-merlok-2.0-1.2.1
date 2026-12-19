.class public final Lcrittercism/android/ga;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 30
    new-instance v0, Lcrittercism/android/ga;

    invoke-direct {v0}, Lcrittercism/android/ga;-><init>()V

    sput-object v0, Lcrittercism/android/ga;->b:Lcrittercism/android/ev;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 36
    invoke-direct {p0}, Lcrittercism/android/ev;-><init>()V

    .line 38
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .prologue
    .line 55
    const/4 v0, 0x3

    return v0
.end method

.method public final a(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 43
    invoke-static {p1}, Lcrittercism/android/ga;->d(Lcrittercism/android/ep;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/ep;Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 49
    invoke-static {p1}, Lcrittercism/android/ga;->e(Lcrittercism/android/ep;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
    .locals 2

    .prologue
    .line 78
    move-object v0, p2

    check-cast v0, Lcrittercism/android/fh;

    invoke-virtual {v0}, Lcrittercism/android/fh;->b()I

    move-result v0

    .line 80
    const/4 v1, 0x0

    invoke-static {p2, v1}, Lcrittercism/android/ga;->a(Lcrittercism/android/ep;I)S

    move-result v1

    invoke-static {p1, v1, v0}, Lcrittercism/android/ga;->a(Lcrittercism/android/kl;SI)V

    .line 81
    return-void
.end method

.method public final a(Lcrittercism/android/fh;)Z
    .locals 1

    .prologue
    .line 72
    const/4 v0, 0x1

    return v0
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 1

    .prologue
    .line 61
    instance-of v0, p1, Lcrittercism/android/fh;

    if-eqz v0, :cond_0

    .line 1194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 2124
    iget-object v0, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 61
    if-eqz v0, :cond_1

    .line 63
    :cond_0
    const/4 v0, 0x0

    .line 66
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

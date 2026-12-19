.class public final Lcrittercism/android/fl;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 30
    new-instance v0, Lcrittercism/android/fl;

    invoke-direct {v0}, Lcrittercism/android/fl;-><init>()V

    sput-object v0, Lcrittercism/android/fl;->b:Lcrittercism/android/ev;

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
    .line 57
    const/4 v0, 0x1

    return v0
.end method

.method public final a(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 44
    const-string v0, ""

    return-object v0
.end method

.method public final a(Lcrittercism/android/ep;Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 51
    const-string v0, ""

    return-object v0
.end method

.method public final a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
    .locals 1

    .prologue
    .line 70
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcrittercism/android/fl;->a(Lcrittercism/android/ep;I)S

    move-result v0

    .line 2592
    invoke-interface {p1, v0}, Lcrittercism/android/kl;->c(I)V

    .line 71
    return-void
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 1

    .prologue
    .line 63
    instance-of v0, p1, Lcrittercism/android/ff;

    if-eqz v0, :cond_0

    .line 1194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 2124
    iget-object v0, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 63
    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

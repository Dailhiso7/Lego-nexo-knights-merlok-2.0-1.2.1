.class public final Lcrittercism/android/ed;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcrittercism/android/ef;

.field private final b:Lcrittercism/android/dx;

.field private c:I

.field private d:Lcrittercism/android/iz;


# direct methods
.method private constructor <init>(Lcrittercism/android/dx;Lcrittercism/android/ef;)V
    .locals 1

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/4 v0, -0x1

    iput v0, p0, Lcrittercism/android/ed;->c:I

    .line 31
    iput-object p1, p0, Lcrittercism/android/ed;->b:Lcrittercism/android/dx;

    .line 32
    iput-object p2, p0, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    .line 33
    return-void
.end method

.method static a(Lcrittercism/android/dx;Lcrittercism/android/ef;)Lcrittercism/android/ed;
    .locals 1

    .prologue
    .line 36
    new-instance v0, Lcrittercism/android/ed;

    invoke-direct {v0, p0, p1}, Lcrittercism/android/ed;-><init>(Lcrittercism/android/dx;Lcrittercism/android/ef;)V

    return-object v0
.end method


# virtual methods
.method final a()I
    .locals 1

    .prologue
    .line 54
    iget-object v0, p0, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v0, v0, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    invoke-virtual {v0}, Lcrittercism/android/ki;->e()I

    move-result v0

    return v0
.end method

.method final a(I)I
    .locals 1

    .prologue
    .line 45
    iput p1, p0, Lcrittercism/android/ed;->c:I

    .line 46
    iget-object v0, p0, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v0, v0, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    invoke-static {p1, v0}, Lcrittercism/android/iz;->a(ILcrittercism/android/kj;)Lcrittercism/android/iz;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/ed;->d:Lcrittercism/android/iz;

    .line 47
    invoke-virtual {p0}, Lcrittercism/android/ed;->a()I

    move-result v0

    return v0
.end method

.method public final b()Lcrittercism/android/iz;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcrittercism/android/ed;->d:Lcrittercism/android/iz;

    if-nez v0, :cond_0

    .line 59
    iget-object v0, p0, Lcrittercism/android/ed;->b:Lcrittercism/android/dx;

    invoke-virtual {v0}, Lcrittercism/android/dx;->a()V

    .line 60
    iget-object v0, p0, Lcrittercism/android/ed;->d:Lcrittercism/android/iz;

    if-nez v0, :cond_0

    .line 61
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 64
    :cond_0
    iget-object v0, p0, Lcrittercism/android/ed;->d:Lcrittercism/android/iz;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "v"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcrittercism/android/ed;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class public final Lcrittercism/android/jt;
.super Lcrittercism/android/jv;


# static fields
.field public static final a:Lcrittercism/android/jt;

.field public static final b:Lcrittercism/android/jt;

.field public static final c:Lcrittercism/android/jt;

.field public static final d:Lcrittercism/android/jt;

.field public static final e:Lcrittercism/android/jt;

.field public static final f:Lcrittercism/android/jt;

.field public static final g:Lcrittercism/android/jt;

.field private static final i:[Lcrittercism/android/jt;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 28
    const/16 v0, 0x1ff

    new-array v0, v0, [Lcrittercism/android/jt;

    sput-object v0, Lcrittercism/android/jt;->i:[Lcrittercism/android/jt;

    .line 31
    const/4 v0, -0x1

    invoke-static {v0}, Lcrittercism/android/jt;->a(I)Lcrittercism/android/jt;

    move-result-object v0

    sput-object v0, Lcrittercism/android/jt;->a:Lcrittercism/android/jt;

    .line 34
    const/4 v0, 0x0

    invoke-static {v0}, Lcrittercism/android/jt;->a(I)Lcrittercism/android/jt;

    move-result-object v0

    sput-object v0, Lcrittercism/android/jt;->b:Lcrittercism/android/jt;

    .line 37
    const/4 v0, 0x1

    invoke-static {v0}, Lcrittercism/android/jt;->a(I)Lcrittercism/android/jt;

    move-result-object v0

    sput-object v0, Lcrittercism/android/jt;->c:Lcrittercism/android/jt;

    .line 40
    const/4 v0, 0x2

    invoke-static {v0}, Lcrittercism/android/jt;->a(I)Lcrittercism/android/jt;

    move-result-object v0

    sput-object v0, Lcrittercism/android/jt;->d:Lcrittercism/android/jt;

    .line 43
    const/4 v0, 0x3

    invoke-static {v0}, Lcrittercism/android/jt;->a(I)Lcrittercism/android/jt;

    move-result-object v0

    sput-object v0, Lcrittercism/android/jt;->e:Lcrittercism/android/jt;

    .line 46
    const/4 v0, 0x4

    invoke-static {v0}, Lcrittercism/android/jt;->a(I)Lcrittercism/android/jt;

    move-result-object v0

    sput-object v0, Lcrittercism/android/jt;->f:Lcrittercism/android/jt;

    .line 49
    const/4 v0, 0x5

    invoke-static {v0}, Lcrittercism/android/jt;->a(I)Lcrittercism/android/jt;

    move-result-object v0

    sput-object v0, Lcrittercism/android/jt;->g:Lcrittercism/android/jt;

    return-void
.end method

.method private constructor <init>(I)V
    .locals 0

    .prologue
    .line 82
    invoke-direct {p0, p1}, Lcrittercism/android/jv;-><init>(I)V

    .line 83
    return-void
.end method

.method public static a(I)Lcrittercism/android/jt;
    .locals 3

    .prologue
    .line 64
    const v0, 0x7fffffff

    and-int/2addr v0, p0

    sget-object v1, Lcrittercism/android/jt;->i:[Lcrittercism/android/jt;

    array-length v1, v1

    rem-int v1, v0, v1

    .line 65
    sget-object v0, Lcrittercism/android/jt;->i:[Lcrittercism/android/jt;

    aget-object v0, v0, v1

    .line 67
    if-eqz v0, :cond_0

    .line 2079
    iget v2, v0, Lcrittercism/android/jv;->h:I

    .line 67
    if-ne v2, p0, :cond_0

    .line 73
    :goto_0
    return-object v0

    .line 71
    :cond_0
    new-instance v0, Lcrittercism/android/jt;

    invoke-direct {v0, p0}, Lcrittercism/android/jt;-><init>(I)V

    .line 72
    sget-object v2, Lcrittercism/android/jt;->i:[Lcrittercism/android/jt;

    aput-object v0, v2, v1

    goto :goto_0
.end method


# virtual methods
.method public final a_()Ljava/lang/String;
    .locals 1

    .prologue
    .line 105
    .line 4079
    iget v0, p0, Lcrittercism/android/jv;->h:I

    .line 105
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final b()Lcrittercism/android/ki;
    .locals 1

    .prologue
    .line 94
    sget-object v0, Lcrittercism/android/ki;->f:Lcrittercism/android/ki;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .prologue
    .line 100
    const-string v0, "int"

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 88
    .line 3079
    iget v0, p0, Lcrittercism/android/jv;->h:I

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "int{0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

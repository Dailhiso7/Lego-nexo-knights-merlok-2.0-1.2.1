.class public final Lcrittercism/android/kc;
.super Lcrittercism/android/jv;


# static fields
.field public static final a:Lcrittercism/android/kc;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 28
    const/4 v0, 0x0

    invoke-static {v0}, Lcrittercism/android/kc;->a(S)Lcrittercism/android/kc;

    move-result-object v0

    sput-object v0, Lcrittercism/android/kc;->a:Lcrittercism/android/kc;

    return-void
.end method

.method private constructor <init>(S)V
    .locals 0

    .prologue
    .line 66
    invoke-direct {p0, p1}, Lcrittercism/android/jv;-><init>(I)V

    .line 67
    return-void
.end method

.method public static a(S)Lcrittercism/android/kc;
    .locals 1

    .prologue
    .line 38
    new-instance v0, Lcrittercism/android/kc;

    invoke-direct {v0, p0}, Lcrittercism/android/kc;-><init>(S)V

    return-object v0
.end method


# virtual methods
.method public final a_()Ljava/lang/String;
    .locals 1

    .prologue
    .line 89
    .line 2079
    iget v0, p0, Lcrittercism/android/jv;->h:I

    .line 89
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final b()Lcrittercism/android/ki;
    .locals 1

    .prologue
    .line 78
    sget-object v0, Lcrittercism/android/ki;->h:Lcrittercism/android/ki;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .prologue
    .line 84
    const-string v0, "short"

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 72
    .line 1079
    iget v0, p0, Lcrittercism/android/jv;->h:I

    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "short{0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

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

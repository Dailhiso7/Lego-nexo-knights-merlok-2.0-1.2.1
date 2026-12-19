.class public final Lcrittercism/android/jm;
.super Lcrittercism/android/jv;


# static fields
.field public static final a:Lcrittercism/android/jm;

.field public static final b:Lcrittercism/android/jm;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 27
    new-instance v0, Lcrittercism/android/jm;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcrittercism/android/jm;-><init>(Z)V

    sput-object v0, Lcrittercism/android/jm;->a:Lcrittercism/android/jm;

    .line 30
    new-instance v0, Lcrittercism/android/jm;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcrittercism/android/jm;-><init>(Z)V

    sput-object v0, Lcrittercism/android/jm;->b:Lcrittercism/android/jm;

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 1

    .prologue
    .line 66
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-direct {p0, v0}, Lcrittercism/android/jv;-><init>(I)V

    .line 67
    return-void

    .line 66
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static a(Z)Lcrittercism/android/jm;
    .locals 1

    .prologue
    .line 40
    if-eqz p0, :cond_0

    sget-object v0, Lcrittercism/android/jm;->b:Lcrittercism/android/jm;

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcrittercism/android/jm;->a:Lcrittercism/android/jm;

    goto :goto_0
.end method

.method private i()Z
    .locals 1

    .prologue
    .line 97
    .line 1079
    iget v0, p0, Lcrittercism/android/jv;->h:I

    .line 97
    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public final a_()Ljava/lang/String;
    .locals 1

    .prologue
    .line 88
    invoke-direct {p0}, Lcrittercism/android/jm;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "true"

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "false"

    goto :goto_0
.end method

.method public final b()Lcrittercism/android/ki;
    .locals 1

    .prologue
    .line 77
    sget-object v0, Lcrittercism/android/ki;->a:Lcrittercism/android/ki;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .prologue
    .line 83
    const-string v0, "boolean"

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 72
    invoke-direct {p0}, Lcrittercism/android/jm;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "boolean{true}"

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "boolean{false}"

    goto :goto_0
.end method

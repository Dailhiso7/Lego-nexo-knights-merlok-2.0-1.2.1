.class public final Lcrittercism/android/cf;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:I


# direct methods
.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 2

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    sget v0, Lcrittercism/android/cg;->d:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcrittercism/android/cf;->a:I

    .line 5
    sget-object v0, Lcrittercism/android/ce;->a:Lcrittercism/android/ce;

    invoke-virtual {v0}, Lcrittercism/android/ce;->ordinal()I

    move-result v0

    iput v0, p0, Lcrittercism/android/cf;->b:I

    .line 24
    if-eqz p1, :cond_0

    .line 25
    invoke-static {p1}, Lcrittercism/android/cg;->a(Ljava/lang/Throwable;)I

    move-result v0

    iput v0, p0, Lcrittercism/android/cf;->a:I

    .line 26
    iget v0, p0, Lcrittercism/android/cf;->a:I

    sget v1, Lcrittercism/android/cg;->d:I

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_1

    .line 27
    invoke-static {p1}, Lcrittercism/android/ce;->a(Ljava/lang/Throwable;)Lcrittercism/android/ce;

    move-result-object v0

    .line 1074
    iget v0, v0, Lcrittercism/android/ce;->C:I

    .line 27
    iput v0, p0, Lcrittercism/android/cf;->b:I

    .line 32
    :cond_0
    :goto_0
    return-void

    .line 29
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcrittercism/android/cf;->b:I

    goto :goto_0
.end method

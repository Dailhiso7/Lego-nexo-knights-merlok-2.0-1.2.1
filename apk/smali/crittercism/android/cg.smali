.class public final Lcrittercism/android/cg;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:I

.field public static final enum b:I

.field public static final enum c:I

.field public static final enum d:I

.field public static final enum e:I

.field private static final synthetic f:[I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v0, 0x5

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    .line 8
    sput v3, Lcrittercism/android/cg;->a:I

    .line 9
    sput v4, Lcrittercism/android/cg;->b:I

    .line 10
    sput v5, Lcrittercism/android/cg;->c:I

    .line 11
    sput v6, Lcrittercism/android/cg;->d:I

    .line 12
    sput v0, Lcrittercism/android/cg;->e:I

    .line 3
    new-array v0, v0, [I

    const/4 v1, 0x0

    sget v2, Lcrittercism/android/cg;->a:I

    aput v2, v0, v1

    sget v1, Lcrittercism/android/cg;->b:I

    aput v1, v0, v3

    sget v1, Lcrittercism/android/cg;->c:I

    aput v1, v0, v4

    sget v1, Lcrittercism/android/cg;->d:I

    aput v1, v0, v5

    sget v1, Lcrittercism/android/cg;->e:I

    aput v1, v0, v6

    sput-object v0, Lcrittercism/android/cg;->f:[I

    return-void
.end method

.method public static a(Ljava/lang/Throwable;)I
    .locals 2

    .prologue
    .line 14
    sget v0, Lcrittercism/android/cg;->d:I

    add-int/lit8 v0, v0, -0x1

    .line 15
    instance-of v1, p0, Lcom/crittercism/error/CRXMLHttpRequestException;

    if-eqz v1, :cond_0

    .line 19
    sget v0, Lcrittercism/android/cg;->e:I

    add-int/lit8 v0, v0, -0x1

    .line 21
    :cond_0
    return v0
.end method

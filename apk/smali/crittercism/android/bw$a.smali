.class public final Lcrittercism/android/bw$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/bw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation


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

    .line 34
    sput v3, Lcrittercism/android/bw$a;->a:I

    sput v4, Lcrittercism/android/bw$a;->b:I

    sput v5, Lcrittercism/android/bw$a;->c:I

    sput v6, Lcrittercism/android/bw$a;->d:I

    sput v0, Lcrittercism/android/bw$a;->e:I

    .line 33
    new-array v0, v0, [I

    const/4 v1, 0x0

    sget v2, Lcrittercism/android/bw$a;->a:I

    aput v2, v0, v1

    sget v1, Lcrittercism/android/bw$a;->b:I

    aput v1, v0, v3

    sget v1, Lcrittercism/android/bw$a;->c:I

    aput v1, v0, v4

    sget v1, Lcrittercism/android/bw$a;->d:I

    aput v1, v0, v5

    sget v1, Lcrittercism/android/bw$a;->e:I

    aput v1, v0, v6

    sput-object v0, Lcrittercism/android/bw$a;->f:[I

    return-void
.end method

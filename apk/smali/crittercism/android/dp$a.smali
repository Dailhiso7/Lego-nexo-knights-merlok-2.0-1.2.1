.class public final Lcrittercism/android/dp$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/dp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation


# static fields
.field public static final enum a:I

.field public static final enum b:I

.field public static final enum c:I

.field private static final synthetic d:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v0, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    .line 14
    sput v3, Lcrittercism/android/dp$a;->a:I

    .line 15
    sput v4, Lcrittercism/android/dp$a;->b:I

    .line 16
    sput v0, Lcrittercism/android/dp$a;->c:I

    .line 13
    new-array v0, v0, [I

    const/4 v1, 0x0

    sget v2, Lcrittercism/android/dp$a;->a:I

    aput v2, v0, v1

    sget v1, Lcrittercism/android/dp$a;->b:I

    aput v1, v0, v3

    sget v1, Lcrittercism/android/dp$a;->c:I

    aput v1, v0, v4

    sput-object v0, Lcrittercism/android/dp$a;->d:[I

    return-void
.end method

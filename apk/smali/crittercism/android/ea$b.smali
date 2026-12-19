.class final Lcrittercism/android/ea$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/ea;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field final a:Lcrittercism/android/ee;

.field final b:I

.field final c:Lcrittercism/android/dx;


# direct methods
.method public constructor <init>(Lcrittercism/android/ee;I)V
    .locals 1

    .prologue
    .line 524
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 525
    iput-object p1, p0, Lcrittercism/android/ea$b;->a:Lcrittercism/android/ee;

    .line 526
    iput p2, p0, Lcrittercism/android/ea$b;->b:I

    .line 527
    new-instance v0, Lcrittercism/android/dx;

    invoke-direct {v0, p0}, Lcrittercism/android/dx;-><init>(Lcrittercism/android/ea$b;)V

    iput-object v0, p0, Lcrittercism/android/ea$b;->c:Lcrittercism/android/dx;

    .line 528
    return-void
.end method

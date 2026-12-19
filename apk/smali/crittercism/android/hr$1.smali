.class final Lcrittercism/android/hr$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/hr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2
    .param p1, "x0"    # Ljava/lang/Object;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 55
    check-cast p1, Lcrittercism/android/hs;

    .end local p1    # "x0":Ljava/lang/Object;
    check-cast p2, Lcrittercism/android/hs;

    .line 1057
    .end local p2    # "x1":Ljava/lang/Object;
    invoke-virtual {p1}, Lcrittercism/android/hs;->a()Lcrittercism/android/hk;

    move-result-object v0

    .line 1058
    invoke-virtual {p2}, Lcrittercism/android/hs;->a()Lcrittercism/android/hk;

    move-result-object v1

    .line 1059
    invoke-virtual {v0, v1}, Lcrittercism/android/hk;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    .line 55
    return v0
.end method

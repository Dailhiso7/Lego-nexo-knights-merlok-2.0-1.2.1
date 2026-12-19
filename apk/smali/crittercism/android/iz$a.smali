.class final Lcrittercism/android/iz$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/iz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:I

.field b:Lcrittercism/android/kj;

.field c:Lcrittercism/android/iv;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 601
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(B)V
    .locals 0

    .prologue
    .line 601
    invoke-direct {p0}, Lcrittercism/android/iz$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "other"    # Ljava/lang/Object;

    .prologue
    .line 643
    instance-of v0, p1, Lcrittercism/android/iz;

    if-nez v0, :cond_0

    .line 644
    const/4 v0, 0x0

    .line 648
    .end local p1    # "other":Ljava/lang/Object;
    :goto_0
    return v0

    .line 647
    .restart local p1    # "other":Ljava/lang/Object;
    :cond_0
    check-cast p1, Lcrittercism/android/iz;

    .line 648
    .end local p1    # "other":Ljava/lang/Object;
    iget v0, p0, Lcrittercism/android/iz$a;->a:I

    iget-object v1, p0, Lcrittercism/android/iz$a;->b:Lcrittercism/android/kj;

    iget-object v2, p0, Lcrittercism/android/iz$a;->c:Lcrittercism/android/iv;

    invoke-static {p1, v0, v1, v2}, Lcrittercism/android/iz;->a(Lcrittercism/android/iz;ILcrittercism/android/kj;Lcrittercism/android/iv;)Z

    move-result v0

    goto :goto_0
.end method

.method public final hashCode()I
    .locals 3

    .prologue
    .line 654
    iget v0, p0, Lcrittercism/android/iz$a;->a:I

    iget-object v1, p0, Lcrittercism/android/iz$a;->b:Lcrittercism/android/kj;

    iget-object v2, p0, Lcrittercism/android/iz$a;->c:Lcrittercism/android/iv;

    invoke-static {v0, v1, v2}, Lcrittercism/android/iz;->b(ILcrittercism/android/kj;Lcrittercism/android/iv;)I

    move-result v0

    return v0
.end method

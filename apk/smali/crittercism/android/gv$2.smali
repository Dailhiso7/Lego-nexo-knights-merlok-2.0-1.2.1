.class final Lcrittercism/android/gv$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcrittercism/android/gv;->c()Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcrittercism/android/gv;


# direct methods
.method constructor <init>(Lcrittercism/android/gv;)V
    .locals 0

    .prologue
    .line 552
    iput-object p1, p0, Lcrittercism/android/gv$2;->a:Lcrittercism/android/gv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2
    .param p1, "x0"    # Ljava/lang/Object;
    .param p2, "x1"    # Ljava/lang/Object;

    .prologue
    .line 552
    check-cast p1, Lcrittercism/android/ex$b;

    .end local p1    # "x0":Ljava/lang/Object;
    check-cast p2, Lcrittercism/android/ex$b;

    .line 2268
    .end local p2    # "x1":Ljava/lang/Object;
    iget-object v0, p1, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 2327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 3268
    iget-object v1, p2, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 3327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 1554
    sub-int/2addr v0, v1

    .line 552
    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 558
    if-ne p1, p0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

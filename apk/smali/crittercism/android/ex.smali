.class public final Lcrittercism/android/ex;
.super Lcrittercism/android/ks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcrittercism/android/ex$c;,
        Lcrittercism/android/ex$b;,
        Lcrittercism/android/ex$a;
    }
.end annotation


# static fields
.field public static final a:Lcrittercism/android/ex;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 37
    new-instance v0, Lcrittercism/android/ex;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcrittercism/android/ex;-><init>(I)V

    sput-object v0, Lcrittercism/android/ex;->a:Lcrittercism/android/ex;

    return-void
.end method

.method private constructor <init>(I)V
    .locals 0

    .prologue
    .line 48
    invoke-direct {p0, p1}, Lcrittercism/android/ks;-><init>(I)V

    .line 49
    return-void
.end method

.method public static a(Lcrittercism/android/eq;)Lcrittercism/android/ex;
    .locals 11

    .prologue
    const/4 v2, 0x0

    .line 327
    .line 1124
    iget-object v0, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v4, v0

    .line 345
    new-instance v5, Lcrittercism/android/ex$c;

    invoke-direct {v5, v4}, Lcrittercism/android/ex$c;-><init>(I)V

    move v3, v2

    .line 347
    :goto_0
    if-ge v3, v4, :cond_6

    .line 348
    invoke-virtual {p0, v3}, Lcrittercism/android/eq;->a(I)Lcrittercism/android/ep;

    move-result-object v1

    .line 350
    instance-of v0, v1, Lcrittercism/android/ey;

    if-eqz v0, :cond_3

    move-object v0, v1

    .line 351
    check-cast v0, Lcrittercism/android/ey;

    .line 2068
    iget-object v6, v0, Lcrittercism/android/ey;->a:Lcrittercism/android/jb;

    .line 353
    invoke-virtual {v1}, Lcrittercism/android/ep;->d()I

    move-result v1

    .line 3132
    iget-object v0, v6, Lcrittercism/android/jb;->b:[Lcrittercism/android/iz;

    array-length v7, v0

    .line 2542
    add-int/lit8 v0, v7, -0x1

    invoke-virtual {v5, v1, v0}, Lcrittercism/android/ex$c;->a(II)V

    move v0, v2

    .line 2544
    :goto_1
    if-ge v0, v7, :cond_4

    .line 2545
    iget-object v8, v5, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    invoke-virtual {v8, v0}, Lcrittercism/android/jb;->a(I)Lcrittercism/android/iz;

    move-result-object v8

    .line 2546
    invoke-virtual {v6, v0}, Lcrittercism/android/jb;->a(I)Lcrittercism/android/iz;

    move-result-object v9

    invoke-static {v9}, Lcrittercism/android/ex$c;->a(Lcrittercism/android/iz;)Lcrittercism/android/iz;

    move-result-object v9

    .line 2548
    if-nez v8, :cond_1

    .line 2549
    if-eqz v9, :cond_0

    .line 2550
    invoke-virtual {v5, v1, v9}, Lcrittercism/android/ex$c;->a(ILcrittercism/android/iz;)V

    .line 2544
    :cond_0
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2552
    :cond_1
    if-nez v9, :cond_2

    .line 2553
    invoke-virtual {v5, v1, v8}, Lcrittercism/android/ex$c;->b(ILcrittercism/android/iz;)V

    goto :goto_2

    .line 2554
    :cond_2
    invoke-virtual {v9, v8}, Lcrittercism/android/iz;->a(Lcrittercism/android/iz;)Z

    move-result v10

    if-nez v10, :cond_0

    .line 2555
    invoke-virtual {v5, v1, v8}, Lcrittercism/android/ex$c;->b(ILcrittercism/android/iz;)V

    .line 2556
    invoke-virtual {v5, v1, v9}, Lcrittercism/android/ex$c;->a(ILcrittercism/android/iz;)V

    goto :goto_2

    .line 354
    :cond_3
    instance-of v0, v1, Lcrittercism/android/ez;

    if-eqz v0, :cond_5

    move-object v0, v1

    .line 355
    check-cast v0, Lcrittercism/android/ez;

    .line 4084
    iget-object v0, v0, Lcrittercism/android/ez;->a:Lcrittercism/android/iz;

    .line 356
    invoke-virtual {v1}, Lcrittercism/android/ep;->d()I

    move-result v1

    invoke-virtual {v5, v1, v0}, Lcrittercism/android/ex$c;->a(ILcrittercism/android/iz;)V

    .line 347
    :cond_4
    :goto_3
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_0

    .line 357
    :cond_5
    instance-of v0, v1, Lcrittercism/android/ew;

    if-eqz v0, :cond_4

    move-object v0, v1

    .line 358
    check-cast v0, Lcrittercism/android/ew;

    .line 5076
    iget-object v0, v0, Lcrittercism/android/ew;->a:Lcrittercism/android/iz;

    .line 359
    invoke-virtual {v1}, Lcrittercism/android/ep;->d()I

    move-result v1

    invoke-virtual {v5, v1, v0}, Lcrittercism/android/ex$c;->b(ILcrittercism/android/iz;)V

    goto :goto_3

    .line 5906
    :cond_6
    const v0, 0x7fffffff

    invoke-virtual {v5, v0, v2}, Lcrittercism/android/ex$c;->a(II)V

    .line 5908
    iget-object v0, v5, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 5909
    iget v1, v5, Lcrittercism/android/ex$c;->b:I

    sub-int v4, v0, v1

    .line 5911
    if-nez v4, :cond_7

    .line 5912
    sget-object v0, Lcrittercism/android/ex;->a:Lcrittercism/android/ex;

    :goto_4
    return-object v0

    .line 5923
    :cond_7
    new-array v6, v4, [Lcrittercism/android/ex$b;

    .line 5925
    if-ne v0, v4, :cond_9

    .line 5926
    iget-object v0, v5, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 5936
    :cond_8
    invoke-static {v6}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 5938
    new-instance v0, Lcrittercism/android/ex;

    invoke-direct {v0, v4}, Lcrittercism/android/ex;-><init>(I)V

    move v1, v2

    .line 5940
    :goto_5
    if-ge v1, v4, :cond_a

    .line 5941
    aget-object v3, v6, v1

    .line 6070
    invoke-virtual {v0, v1, v3}, Lcrittercism/android/ex;->a(ILjava/lang/Object;)V

    .line 5940
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 5929
    :cond_9
    iget-object v0, v5, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v1, v2

    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ex$b;

    .line 5930
    if-eqz v0, :cond_b

    .line 5931
    add-int/lit8 v3, v1, 0x1

    aput-object v0, v6, v1

    move v0, v3

    :goto_7
    move v1, v0

    goto :goto_6

    .line 7049
    :cond_a
    iput-boolean v2, v0, Lcrittercism/android/kz;->L:Z

    goto :goto_4

    :cond_b
    move v0, v1

    goto :goto_7
.end method


# virtual methods
.method public final a(I)Lcrittercism/android/ex$b;
    .locals 1

    .prologue
    .line 60
    invoke-virtual {p0, p1}, Lcrittercism/android/ex;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ex$b;

    return-object v0
.end method

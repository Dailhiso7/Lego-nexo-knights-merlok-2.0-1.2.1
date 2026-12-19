.class public final Lcrittercism/android/ex$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/ex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field final a:Ljava/util/ArrayList;

.field b:I

.field c:Lcrittercism/android/jb;

.field private d:[I

.field private e:I


# direct methods
.method public constructor <init>(I)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 479
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 480
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    .line 481
    iput v1, p0, Lcrittercism/android/ex$c;->b:I

    .line 482
    iput-object v2, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    .line 483
    iput-object v2, p0, Lcrittercism/android/ex$c;->d:[I

    .line 484
    iput v1, p0, Lcrittercism/android/ex$c;->e:I

    .line 485
    return-void
.end method

.method static a(Lcrittercism/android/iz;)Lcrittercism/android/iz;
    .locals 3

    .prologue
    .line 834
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcrittercism/android/iz;->b()Lcrittercism/android/ki;

    move-result-object v0

    sget-object v1, Lcrittercism/android/ki;->j:Lcrittercism/android/ki;

    if-ne v0, v1, :cond_0

    .line 835
    sget-object v0, Lcrittercism/android/ki;->o:Lcrittercism/android/ki;

    .line 6498
    iget v1, p0, Lcrittercism/android/iz;->a:I

    iget-object v2, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    invoke-static {v1, v0, v2}, Lcrittercism/android/iz;->a(ILcrittercism/android/kj;Lcrittercism/android/iv;)Lcrittercism/android/iz;

    move-result-object p0

    .line 838
    :cond_0
    return-object p0
.end method

.method private a(ILcrittercism/android/ex$a;Lcrittercism/android/iz;)V
    .locals 3

    .prologue
    .line 851
    .line 7327
    iget v0, p3, Lcrittercism/android/iz;->a:I

    .line 853
    iget-object v1, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    new-instance v2, Lcrittercism/android/ex$b;

    invoke-direct {v2, p1, p2, p3}, Lcrittercism/android/ex$b;-><init>(ILcrittercism/android/ex$a;Lcrittercism/android/iz;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 855
    sget-object v1, Lcrittercism/android/ex$a;->a:Lcrittercism/android/ex$a;

    if-ne p2, v1, :cond_0

    .line 856
    iget-object v1, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    invoke-virtual {v1, p3}, Lcrittercism/android/jb;->b(Lcrittercism/android/iz;)V

    .line 857
    iget-object v1, p0, Lcrittercism/android/ex$c;->d:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    .line 862
    :goto_0
    return-void

    .line 859
    :cond_0
    iget-object v1, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    invoke-virtual {v1, p3}, Lcrittercism/android/jb;->a(Lcrittercism/android/iz;)V

    .line 860
    iget-object v1, p0, Lcrittercism/android/ex$c;->d:[I

    iget-object v2, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    aput v2, v1, v0

    goto :goto_0
.end method

.method private a(ILcrittercism/android/iz;Lcrittercism/android/ex$a;)V
    .locals 8

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 713
    .line 3327
    iget v0, p2, Lcrittercism/android/iz;->a:I

    .line 715
    invoke-static {p2}, Lcrittercism/android/ex$c;->a(Lcrittercism/android/iz;)Lcrittercism/android/iz;

    move-result-object v5

    .line 716
    invoke-virtual {p0, p1, v0}, Lcrittercism/android/ex$c;->a(II)V

    .line 718
    iget-object v4, p0, Lcrittercism/android/ex$c;->d:[I

    aget v0, v4, v0

    .line 720
    if-ltz v0, :cond_1

    .line 734
    :cond_0
    :goto_0
    return-void

    .line 3753
    :cond_1
    iget-object v0, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v4, v0

    .line 3757
    :goto_1
    if-ltz v4, :cond_4

    .line 3758
    iget-object v0, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ex$b;

    .line 3760
    if-eqz v0, :cond_3

    .line 4212
    iget v6, v0, Lcrittercism/android/ex$b;->a:I

    .line 3764
    if-eq v6, p1, :cond_2

    move v0, v1

    .line 729
    :goto_2
    if-nez v0, :cond_0

    .line 733
    invoke-direct {p0, p1, p3, v5}, Lcrittercism/android/ex$c;->a(ILcrittercism/android/ex$a;Lcrittercism/android/iz;)V

    goto :goto_0

    .line 3769
    :cond_2
    invoke-virtual {v0, v5}, Lcrittercism/android/ex$b;->a(Lcrittercism/android/iz;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 3757
    :cond_3
    add-int/lit8 v0, v4, -0x1

    move v4, v0

    goto :goto_1

    .line 3779
    :cond_4
    iget-object v0, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    invoke-virtual {v0, v5}, Lcrittercism/android/jb;->a(Lcrittercism/android/iz;)V

    .line 3780
    iget-object v0, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v4, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 3781
    iget v0, p0, Lcrittercism/android/ex$c;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcrittercism/android/ex$c;->b:I

    .line 4327
    iget v6, v5, Lcrittercism/android/iz;->a:I

    .line 3788
    add-int/lit8 v0, v4, -0x1

    move-object v7, v3

    move v3, v0

    move-object v0, v7

    :goto_3
    if-ltz v3, :cond_5

    .line 3789
    iget-object v0, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ex$b;

    .line 3791
    if-eqz v0, :cond_7

    .line 5277
    iget-object v4, v0, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 5327
    iget v4, v4, Lcrittercism/android/iz;->a:I

    .line 3795
    if-ne v4, v6, :cond_7

    move v1, v2

    .line 3801
    :cond_5
    if-eqz v1, :cond_6

    .line 3803
    iget-object v1, p0, Lcrittercism/android/ex$c;->d:[I

    aput v3, v1, v6

    .line 6212
    iget v1, v0, Lcrittercism/android/ex$b;->a:I

    .line 3805
    if-ne v1, p1, :cond_6

    .line 3810
    iget-object v1, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    sget-object v4, Lcrittercism/android/ex$a;->b:Lcrittercism/android/ex$a;

    invoke-virtual {v0, v4}, Lcrittercism/android/ex$b;->a(Lcrittercism/android/ex$a;)Lcrittercism/android/ex$b;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_6
    move v0, v2

    .line 3815
    goto :goto_2

    .line 3788
    :cond_7
    add-int/lit8 v3, v3, -0x1

    goto :goto_3
.end method

.method private b(ILcrittercism/android/ex$a;Lcrittercism/android/iz;)V
    .locals 3

    .prologue
    .line 875
    sget-object v0, Lcrittercism/android/ex$a;->a:Lcrittercism/android/ex$a;

    if-ne p2, v0, :cond_0

    .line 876
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "shouldn\'t happen"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 8327
    :cond_0
    iget v0, p3, Lcrittercism/android/iz;->a:I

    .line 880
    iget-object v1, p0, Lcrittercism/android/ex$c;->d:[I

    aget v1, v1, v0

    .line 882
    if-ltz v1, :cond_1

    .line 884
    iget-object v0, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ex$b;

    .line 9212
    iget v2, v0, Lcrittercism/android/ex$b;->a:I

    .line 885
    if-ne v2, p1, :cond_1

    .line 9277
    iget-object v2, v0, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 885
    invoke-virtual {v2, p3}, Lcrittercism/android/iz;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 891
    iget-object v2, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Lcrittercism/android/ex$b;->a(Lcrittercism/android/ex$a;)Lcrittercism/android/ex$b;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 892
    iget-object v0, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    invoke-virtual {v0, p3}, Lcrittercism/android/jb;->a(Lcrittercism/android/iz;)V

    .line 898
    :goto_0
    return-void

    .line 897
    :cond_1
    invoke-direct {p0, p1, p3, p2}, Lcrittercism/android/ex$c;->a(ILcrittercism/android/iz;Lcrittercism/android/ex$a;)V

    goto :goto_0
.end method


# virtual methods
.method final a(II)V
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 495
    iget-object v0, p0, Lcrittercism/android/ex$c;->d:[I

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 497
    :goto_0
    iget v2, p0, Lcrittercism/android/ex$c;->e:I

    if-ne p1, v2, :cond_2

    if-nez v0, :cond_2

    .line 526
    :cond_0
    :goto_1
    return-void

    :cond_1
    move v0, v1

    .line 495
    goto :goto_0

    .line 501
    :cond_2
    iget v2, p0, Lcrittercism/android/ex$c;->e:I

    if-ge p1, v2, :cond_3

    .line 502
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "shouldn\'t happen"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 505
    :cond_3
    if-nez v0, :cond_4

    iget-object v2, p0, Lcrittercism/android/ex$c;->d:[I

    array-length v2, v2

    if-lt p2, v2, :cond_0

    .line 512
    :cond_4
    add-int/lit8 v2, p2, 0x1

    .line 513
    new-instance v3, Lcrittercism/android/jb;

    invoke-direct {v3, v2}, Lcrittercism/android/jb;-><init>(I)V

    .line 514
    new-array v2, v2, [I

    .line 515
    const/4 v4, -0x1

    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([II)V

    .line 517
    if-nez v0, :cond_5

    .line 518
    iget-object v0, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    invoke-virtual {v3, v0}, Lcrittercism/android/jb;->a(Lcrittercism/android/jb;)V

    .line 519
    iget-object v0, p0, Lcrittercism/android/ex$c;->d:[I

    iget-object v4, p0, Lcrittercism/android/ex$c;->d:[I

    array-length v4, v4

    invoke-static {v0, v1, v2, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 523
    :cond_5
    iput-object v3, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    .line 524
    iput-object v2, p0, Lcrittercism/android/ex$c;->d:[I

    goto :goto_1
.end method

.method public final a(ILcrittercism/android/iz;)V
    .locals 9

    .prologue
    const/4 v1, 0x0

    .line 577
    .line 1327
    iget v3, p2, Lcrittercism/android/iz;->a:I

    .line 579
    invoke-static {p2}, Lcrittercism/android/ex$c;->a(Lcrittercism/android/iz;)Lcrittercism/android/iz;

    move-result-object v4

    .line 580
    invoke-virtual {p0, p1, v3}, Lcrittercism/android/ex$c;->a(II)V

    .line 582
    iget-object v0, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    invoke-virtual {v0, v3}, Lcrittercism/android/jb;->a(I)Lcrittercism/android/iz;

    move-result-object v5

    .line 584
    invoke-virtual {v4, v5}, Lcrittercism/android/iz;->a(Lcrittercism/android/iz;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 685
    :goto_0
    return-void

    .line 589
    :cond_0
    iget-object v6, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    .line 2198
    iget-object v0, v6, Lcrittercism/android/jb;->b:[Lcrittercism/android/iz;

    array-length v7, v0

    .line 2200
    const/4 v0, 0x0

    move v2, v0

    :goto_1
    if-ge v2, v7, :cond_6

    .line 2201
    iget-object v0, v6, Lcrittercism/android/jb;->b:[Lcrittercism/android/iz;

    aget-object v0, v0, v2

    .line 2203
    if-eqz v0, :cond_5

    .line 2207
    invoke-virtual {v4, v0}, Lcrittercism/android/iz;->b(Lcrittercism/android/iz;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 590
    :goto_2
    if-eqz v0, :cond_1

    .line 595
    sget-object v2, Lcrittercism/android/ex$a;->d:Lcrittercism/android/ex$a;

    invoke-direct {p0, p1, v2, v0}, Lcrittercism/android/ex$c;->b(ILcrittercism/android/ex$a;Lcrittercism/android/iz;)V

    .line 598
    :cond_1
    iget-object v0, p0, Lcrittercism/android/ex$c;->d:[I

    aget v2, v0, v3

    .line 600
    if-eqz v5, :cond_7

    .line 605
    sget-object v0, Lcrittercism/android/ex$a;->c:Lcrittercism/android/ex$a;

    invoke-direct {p0, p1, v0, v5}, Lcrittercism/android/ex$c;->a(ILcrittercism/android/ex$a;Lcrittercism/android/iz;)V

    .line 655
    :cond_2
    :goto_3
    if-lez v3, :cond_3

    .line 656
    iget-object v0, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    add-int/lit8 v1, v3, -0x1

    invoke-virtual {v0, v1}, Lcrittercism/android/jb;->a(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 657
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcrittercism/android/iz;->f()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 658
    sget-object v1, Lcrittercism/android/ex$a;->f:Lcrittercism/android/ex$a;

    invoke-direct {p0, p1, v1, v0}, Lcrittercism/android/ex$c;->b(ILcrittercism/android/ex$a;Lcrittercism/android/iz;)V

    .line 669
    :cond_3
    invoke-virtual {v4}, Lcrittercism/android/iz;->f()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 670
    iget-object v0, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    add-int/lit8 v1, v3, 0x1

    invoke-virtual {v0, v1}, Lcrittercism/android/jb;->a(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 671
    if-eqz v0, :cond_4

    .line 672
    sget-object v1, Lcrittercism/android/ex$a;->e:Lcrittercism/android/ex$a;

    invoke-direct {p0, p1, v1, v0}, Lcrittercism/android/ex$c;->b(ILcrittercism/android/ex$a;Lcrittercism/android/iz;)V

    .line 684
    :cond_4
    sget-object v0, Lcrittercism/android/ex$a;->a:Lcrittercism/android/ex$a;

    invoke-direct {p0, p1, v0, v4}, Lcrittercism/android/ex$c;->a(ILcrittercism/android/ex$a;Lcrittercism/android/iz;)V

    goto :goto_0

    .line 2200
    :cond_5
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    :cond_6
    move-object v0, v1

    .line 2212
    goto :goto_2

    .line 606
    :cond_7
    if-ltz v2, :cond_2

    .line 613
    iget-object v0, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ex$b;

    .line 3212
    iget v5, v0, Lcrittercism/android/ex$b;->a:I

    .line 614
    if-ne v5, p1, :cond_2

    .line 615
    invoke-virtual {v0, v4}, Lcrittercism/android/ex$b;->a(Lcrittercism/android/iz;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 626
    iget-object v0, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 627
    iget v0, p0, Lcrittercism/android/ex$c;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcrittercism/android/ex$c;->b:I

    .line 628
    iget-object v0, p0, Lcrittercism/android/ex$c;->c:Lcrittercism/android/jb;

    invoke-virtual {v0, v4}, Lcrittercism/android/jb;->b(Lcrittercism/android/iz;)V

    .line 629
    iget-object v0, p0, Lcrittercism/android/ex$c;->d:[I

    const/4 v1, -0x1

    aput v1, v0, v3

    goto/16 :goto_0

    .line 638
    :cond_8
    sget-object v1, Lcrittercism/android/ex$a;->c:Lcrittercism/android/ex$a;

    invoke-virtual {v0, v1}, Lcrittercism/android/ex$b;->a(Lcrittercism/android/ex$a;)Lcrittercism/android/ex$b;

    move-result-object v0

    .line 640
    iget-object v1, p0, Lcrittercism/android/ex$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v2, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_3
.end method

.method public final b(ILcrittercism/android/iz;)V
    .locals 1

    .prologue
    .line 696
    sget-object v0, Lcrittercism/android/ex$a;->b:Lcrittercism/android/ex$a;

    invoke-direct {p0, p1, p2, v0}, Lcrittercism/android/ex$c;->a(ILcrittercism/android/iz;Lcrittercism/android/ex$a;)V

    .line 697
    return-void
.end method

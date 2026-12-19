.class public final Lcrittercism/android/gv;
.super Ljava/lang/Object;


# instance fields
.field a:Lcrittercism/android/kl;

.field b:Ljava/io/PrintWriter;

.field c:Ljava/lang/String;

.field d:Z

.field private final e:Lcrittercism/android/fc;

.field private final f:Lcrittercism/android/ex;

.field private final g:Lcrittercism/android/ko;

.field private final h:Lcrittercism/android/gx;

.field private final i:I

.field private final j:I

.field private final k:Lcrittercism/android/kg;

.field private final l:Z

.field private m:I

.field private n:I

.field private final o:[Lcrittercism/android/ex$b;


# direct methods
.method public constructor <init>(Lcrittercism/android/fc;Lcrittercism/android/ex;Lcrittercism/android/gx;IIZLcrittercism/android/ka;)V
    .locals 1

    .prologue
    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    const/4 v0, 0x0

    iput v0, p0, Lcrittercism/android/gv;->m:I

    .line 76
    const/4 v0, 0x1

    iput v0, p0, Lcrittercism/android/gv;->n:I

    .line 111
    iput-object p1, p0, Lcrittercism/android/gv;->e:Lcrittercism/android/fc;

    .line 112
    iput-object p2, p0, Lcrittercism/android/gv;->f:Lcrittercism/android/ex;

    .line 113
    iput-object p3, p0, Lcrittercism/android/gv;->h:Lcrittercism/android/gx;

    .line 1061
    iget-object v0, p7, Lcrittercism/android/jl;->a:Lcrittercism/android/kg;

    .line 114
    iput-object v0, p0, Lcrittercism/android/gv;->k:Lcrittercism/android/kg;

    .line 115
    iput-boolean p6, p0, Lcrittercism/android/gv;->l:Z

    .line 116
    iput p4, p0, Lcrittercism/android/gv;->i:I

    .line 117
    iput p5, p0, Lcrittercism/android/gv;->j:I

    .line 119
    new-instance v0, Lcrittercism/android/ko;

    invoke-direct {v0}, Lcrittercism/android/ko;-><init>()V

    iput-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 120
    new-array v0, p5, [Lcrittercism/android/ex$b;

    iput-object v0, p0, Lcrittercism/android/gv;->o:[Lcrittercism/android/ex$b;

    .line 121
    return-void
.end method

.method private a(I)I
    .locals 10

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 280
    iget-object v0, p0, Lcrittercism/android/gv;->f:Lcrittercism/android/ex;

    .line 5124
    iget-object v0, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v1, v0

    .line 285
    :goto_0
    if-ge p1, v1, :cond_a

    iget-object v0, p0, Lcrittercism/android/gv;->f:Lcrittercism/android/ex;

    invoke-virtual {v0, p1}, Lcrittercism/android/ex;->a(I)Lcrittercism/android/ex$b;

    move-result-object v0

    .line 5212
    iget v0, v0, Lcrittercism/android/ex$b;->a:I

    .line 285
    iget v2, p0, Lcrittercism/android/gv;->m:I

    if-ne v0, v2, :cond_a

    .line 286
    iget-object v2, p0, Lcrittercism/android/gv;->f:Lcrittercism/android/ex;

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {v2, p1}, Lcrittercism/android/ex;->a(I)Lcrittercism/android/ex$b;

    move-result-object v2

    .line 5268
    iget-object v3, v2, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 5327
    iget v3, v3, Lcrittercism/android/iz;->a:I

    .line 288
    iget-object v4, p0, Lcrittercism/android/gv;->o:[Lcrittercism/android/ex$b;

    aget-object v4, v4, v3

    .line 290
    if-eq v2, v4, :cond_b

    .line 300
    iget-object v5, p0, Lcrittercism/android/gv;->o:[Lcrittercism/android/ex$b;

    aput-object v2, v5, v3

    .line 302
    invoke-virtual {v2}, Lcrittercism/android/ex$b;->a()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 303
    if-eqz v4, :cond_3

    .line 6300
    iget-object v3, v4, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    invoke-virtual {v2, v3}, Lcrittercism/android/ex$b;->a(Lcrittercism/android/iz;)Z

    move-result v3

    .line 303
    if-eqz v3, :cond_3

    .line 309
    invoke-virtual {v4}, Lcrittercism/android/ex$b;->a()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 314
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "shouldn\'t happen"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 6614
    :cond_0
    iget-object v3, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 7145
    iget v3, v3, Lcrittercism/android/ko;->b:I

    .line 6616
    iget-object v4, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    const/4 v5, 0x6

    invoke-virtual {v4, v5}, Lcrittercism/android/ko;->b(I)V

    .line 7268
    iget-object v4, v2, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 7327
    iget v4, v4, Lcrittercism/android/iz;->a:I

    .line 6617
    invoke-direct {p0, v4}, Lcrittercism/android/gv;->d(I)V

    .line 6619
    iget-object v4, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-nez v4, :cond_1

    iget-object v4, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v4, :cond_2

    .line 6620
    :cond_1
    iget-object v4, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 8145
    iget v4, v4, Lcrittercism/android/ko;->b:I

    .line 6620
    sub-int v3, v4, v3

    const-string v4, "%04x: +local restart %s"

    new-array v5, v9, [Ljava/lang/Object;

    iget v6, p0, Lcrittercism/android/gv;->m:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v2}, Lcrittercism/android/gv;->a(Lcrittercism/android/ex$b;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v8

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v3, v2}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    :cond_2
    move p1, v0

    .line 316
    goto :goto_0

    .line 8685
    :cond_3
    invoke-virtual {v2}, Lcrittercism/android/ex$b;->c()Lcrittercism/android/kd;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 8686
    invoke-direct {p0, v2}, Lcrittercism/android/gv;->b(Lcrittercism/android/ex$b;)V

    move p1, v0

    .line 8687
    goto/16 :goto_0

    .line 8690
    :cond_4
    iget-object v3, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 9145
    iget v3, v3, Lcrittercism/android/ko;->b:I

    .line 8692
    iget-object v4, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Lcrittercism/android/ko;->b(I)V

    .line 9268
    iget-object v4, v2, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 9327
    iget v4, v4, Lcrittercism/android/iz;->a:I

    .line 8694
    invoke-direct {p0, v4}, Lcrittercism/android/gv;->d(I)V

    .line 8695
    invoke-virtual {v2}, Lcrittercism/android/ex$b;->b()Lcrittercism/android/kd;

    move-result-object v4

    invoke-direct {p0, v4}, Lcrittercism/android/gv;->a(Lcrittercism/android/kd;)V

    .line 10258
    iget-object v4, v2, Lcrittercism/android/ex$b;->d:Lcrittercism/android/ke;

    .line 8696
    invoke-direct {p0, v4}, Lcrittercism/android/gv;->a(Lcrittercism/android/ke;)V

    .line 8698
    iget-object v4, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-nez v4, :cond_5

    iget-object v4, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v4, :cond_6

    .line 8699
    :cond_5
    iget-object v4, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 11145
    iget v4, v4, Lcrittercism/android/ko;->b:I

    .line 8699
    sub-int v3, v4, v3

    const-string v4, "%04x: +local %s"

    new-array v5, v9, [Ljava/lang/Object;

    iget v6, p0, Lcrittercism/android/gv;->m:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v2}, Lcrittercism/android/gv;->a(Lcrittercism/android/ex$b;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v8

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v3, v2}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    :cond_6
    move p1, v0

    .line 318
    goto/16 :goto_0

    .line 11221
    :cond_7
    iget-object v3, v2, Lcrittercism/android/ex$b;->b:Lcrittercism/android/ex$a;

    .line 330
    sget-object v4, Lcrittercism/android/ex$a;->c:Lcrittercism/android/ex$a;

    if-eq v3, v4, :cond_9

    .line 11748
    iget-object v3, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 12145
    iget v3, v3, Lcrittercism/android/ko;->b:I

    .line 11750
    iget-object v4, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    const/4 v5, 0x5

    invoke-virtual {v4, v5}, Lcrittercism/android/ko;->b(I)V

    .line 11751
    iget-object v4, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 12268
    iget-object v5, v2, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 12327
    iget v5, v5, Lcrittercism/android/iz;->a:I

    .line 11751
    invoke-virtual {v4, v5}, Lcrittercism/android/ko;->e(I)I

    .line 11753
    iget-object v4, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-nez v4, :cond_8

    iget-object v4, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v4, :cond_9

    .line 11754
    :cond_8
    iget-object v4, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 13145
    iget v4, v4, Lcrittercism/android/ko;->b:I

    .line 11754
    sub-int v3, v4, v3

    const-string v4, "%04x: -local %s"

    new-array v5, v9, [Ljava/lang/Object;

    iget v6, p0, Lcrittercism/android/gv;->m:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v2}, Lcrittercism/android/gv;->a(Lcrittercism/android/ex$b;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v8

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v3, v2}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    :cond_9
    move p1, v0

    .line 335
    goto/16 :goto_0

    .line 337
    :cond_a
    return p1

    :cond_b
    move p1, v0

    goto/16 :goto_0
.end method

.method private static a(II)I
    .locals 2

    .prologue
    .line 833
    const/4 v0, -0x4

    if-lt p0, v0, :cond_0

    const/16 v0, 0xa

    if-le p0, v0, :cond_1

    .line 836
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Parameter out of range"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 839
    :cond_1
    add-int/lit8 v0, p0, 0x4

    mul-int/lit8 v1, p1, 0xf

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0xa

    return v0
.end method

.method private a(ILjava/util/ArrayList;)I
    .locals 3

    .prologue
    .line 351
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 353
    :goto_0
    if-ge p1, v2, :cond_0

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/fc$a;

    .line 13180
    iget v0, v0, Lcrittercism/android/fc$a;->a:I

    .line 353
    iget v1, p0, Lcrittercism/android/gv;->m:I

    if-ne v0, v1, :cond_0

    .line 355
    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/fc$a;

    invoke-direct {p0, v0}, Lcrittercism/android/gv;->a(Lcrittercism/android/fc$a;)V

    move p1, v1

    goto :goto_0

    .line 357
    :cond_0
    return p1
.end method

.method private static a(Lcrittercism/android/ex$b;)Ljava/lang/String;
    .locals 3

    .prologue
    const/16 v2, 0x20

    .line 573
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 575
    const-string v1, "v"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25268
    iget-object v1, p0, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 25327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 576
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 577
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 579
    invoke-virtual {p0}, Lcrittercism/android/ex$b;->b()Lcrittercism/android/kd;

    move-result-object v1

    .line 580
    if-nez v1, :cond_1

    .line 581
    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 585
    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 26258
    iget-object v1, p0, Lcrittercism/android/ex$b;->d:Lcrittercism/android/ke;

    .line 588
    if-nez v1, :cond_2

    .line 589
    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 594
    :goto_1
    invoke-virtual {p0}, Lcrittercism/android/ex$b;->c()Lcrittercism/android/kd;

    move-result-object v1

    .line 596
    if-eqz v1, :cond_0

    .line 597
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 598
    invoke-virtual {v1}, Lcrittercism/android/kd;->a_()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 601
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 583
    :cond_1
    invoke-virtual {v1}, Lcrittercism/android/kd;->a_()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 591
    :cond_2
    invoke-virtual {v1}, Lcrittercism/android/ke;->a_()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1
.end method

.method private a(ILjava/lang/String;)V
    .locals 2

    .prologue
    .line 131
    iget-object v0, p0, Lcrittercism/android/gv;->c:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcrittercism/android/gv;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 135
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-eqz v0, :cond_1

    .line 136
    iget-object v0, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    iget-boolean v1, p0, Lcrittercism/android/gv;->d:Z

    if-eqz v1, :cond_3

    :goto_0
    invoke-interface {v0, p1, p2}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 139
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v0, :cond_2

    .line 140
    iget-object v0, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 142
    :cond_2
    return-void

    .line 136
    :cond_3
    const/4 p1, 0x0

    goto :goto_0
.end method

.method private a(Lcrittercism/android/fc$a;)V
    .locals 7

    .prologue
    const/4 v5, 0x1

    const/4 v1, 0x0

    .line 775
    .line 29189
    iget-object v0, p1, Lcrittercism/android/fc$a;->b:Lcrittercism/android/jf;

    .line 30166
    iget v0, v0, Lcrittercism/android/jf;->b:I

    .line 30180
    iget v2, p1, Lcrittercism/android/fc$a;->a:I

    .line 781
    iget v3, p0, Lcrittercism/android/gv;->n:I

    sub-int/2addr v0, v3

    .line 782
    iget v3, p0, Lcrittercism/android/gv;->m:I

    sub-int v3, v2, v3

    .line 784
    if-gez v3, :cond_0

    .line 785
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Position entries must be in ascending address order"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 789
    :cond_0
    const/4 v2, -0x4

    if-lt v0, v2, :cond_1

    const/16 v2, 0xa

    if-le v0, v2, :cond_2

    .line 791
    :cond_1
    invoke-direct {p0, v0}, Lcrittercism/android/gv;->b(I)V

    move v0, v1

    .line 795
    :cond_2
    invoke-static {v0, v3}, Lcrittercism/android/gv;->a(II)I

    move-result v2

    .line 797
    and-int/lit16 v4, v2, -0x100

    if-lez v4, :cond_6

    .line 798
    invoke-direct {p0, v3}, Lcrittercism/android/gv;->c(I)V

    .line 800
    invoke-static {v0, v1}, Lcrittercism/android/gv;->a(II)I

    move-result v2

    .line 802
    and-int/lit16 v3, v2, -0x100

    if-lez v3, :cond_5

    .line 803
    invoke-direct {p0, v0}, Lcrittercism/android/gv;->b(I)V

    .line 805
    invoke-static {v1, v1}, Lcrittercism/android/gv;->a(II)I

    move-result v0

    move v2, v1

    move v3, v1

    .line 809
    :goto_0
    iget-object v4, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    invoke-virtual {v4, v0}, Lcrittercism/android/ko;->b(I)V

    .line 811
    iget v0, p0, Lcrittercism/android/gv;->n:I

    add-int/2addr v0, v3

    iput v0, p0, Lcrittercism/android/gv;->n:I

    .line 812
    iget v0, p0, Lcrittercism/android/gv;->m:I

    add-int/2addr v0, v2

    iput v0, p0, Lcrittercism/android/gv;->m:I

    .line 814
    iget-object v0, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-nez v0, :cond_3

    iget-object v0, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v0, :cond_4

    .line 815
    :cond_3
    const-string v0, "%04x: line %d"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    iget v3, p0, Lcrittercism/android/gv;->m:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    iget v1, p0, Lcrittercism/android/gv;->n:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v5

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v5, v0}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    .line 818
    :cond_4
    return-void

    :cond_5
    move v3, v0

    move v0, v2

    move v2, v1

    goto :goto_0

    :cond_6
    move v6, v2

    move v2, v3

    move v3, v0

    move v0, v6

    goto :goto_0
.end method

.method private a(Lcrittercism/android/kd;)V
    .locals 2

    .prologue
    .line 640
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcrittercism/android/gv;->h:Lcrittercism/android/gx;

    if-nez v0, :cond_1

    .line 641
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcrittercism/android/ko;->e(I)I

    .line 651
    :goto_0
    return-void

    .line 643
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    iget-object v1, p0, Lcrittercism/android/gv;->h:Lcrittercism/android/gx;

    .line 26316
    iget-object v1, v1, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    .line 643
    invoke-virtual {v1, p1}, Lcrittercism/android/hz;->b(Lcrittercism/android/kd;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcrittercism/android/ko;->e(I)I

    goto :goto_0
.end method

.method private a(Lcrittercism/android/ke;)V
    .locals 2

    .prologue
    .line 661
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcrittercism/android/gv;->h:Lcrittercism/android/gx;

    if-nez v0, :cond_1

    .line 662
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcrittercism/android/ko;->e(I)I

    .line 672
    :goto_0
    return-void

    .line 664
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    iget-object v1, p0, Lcrittercism/android/gv;->h:Lcrittercism/android/gx;

    .line 26355
    iget-object v1, v1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 664
    invoke-virtual {v1, p1}, Lcrittercism/android/ib;->b(Lcrittercism/android/ke;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcrittercism/android/ko;->e(I)I

    goto :goto_0
.end method

.method private a(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 12

    .prologue
    const/4 v3, 0x1

    const/4 v5, 0x0

    const/4 v2, 0x0

    .line 371
    iget-object v0, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v0, :cond_a

    :cond_0
    move v1, v3

    .line 372
    :goto_0
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 14145
    iget v4, v0, Lcrittercism/android/ko;->b:I

    .line 375
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 376
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/fc$a;

    .line 14189
    iget-object v0, v0, Lcrittercism/android/fc$a;->b:Lcrittercism/android/jf;

    .line 15166
    iget v0, v0, Lcrittercism/android/jf;->b:I

    .line 377
    iput v0, p0, Lcrittercism/android/gv;->n:I

    .line 379
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    iget v6, p0, Lcrittercism/android/gv;->n:I

    invoke-virtual {v0, v6}, Lcrittercism/android/ko;->e(I)I

    .line 381
    if-eqz v1, :cond_2

    .line 382
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 16145
    iget v0, v0, Lcrittercism/android/ko;->b:I

    .line 382
    sub-int/2addr v0, v4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "line_start: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, p0, Lcrittercism/android/gv;->n:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v4}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    .line 385
    :cond_2
    invoke-direct {p0}, Lcrittercism/android/gv;->b()I

    move-result v4

    .line 387
    iget-object v0, p0, Lcrittercism/android/gv;->k:Lcrittercism/android/kg;

    .line 16331
    iget-object v6, v0, Lcrittercism/android/kg;->c:Lcrittercism/android/kh;

    .line 17124
    iget-object v0, v6, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v7, v0

    .line 394
    iget-boolean v0, p0, Lcrittercism/android/gv;->l:Z

    if-nez v0, :cond_11

    .line 395
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ex$b;

    .line 17268
    iget-object v9, v0, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 17327
    iget v9, v9, Lcrittercism/android/iz;->a:I

    .line 396
    if-ne v4, v9, :cond_3

    .line 397
    iget-object v8, p0, Lcrittercism/android/gv;->o:[Lcrittercism/android/ex$b;

    aput-object v0, v8, v4

    .line 401
    :cond_4
    add-int/lit8 v0, v4, 0x1

    .line 405
    :goto_1
    iget-object v4, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 18145
    iget v4, v4, Lcrittercism/android/ko;->b:I

    .line 406
    iget-object v8, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    invoke-virtual {v8, v7}, Lcrittercism/android/ko;->e(I)I

    .line 408
    if-eqz v1, :cond_5

    .line 409
    iget-object v8, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 19145
    iget v8, v8, Lcrittercism/android/ko;->b:I

    .line 409
    sub-int v4, v8, v4

    const-string v8, "parameters_size: %04x"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v3, v2

    invoke-static {v8, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v4, v3}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    :cond_5
    move v3, v2

    move v4, v0

    .line 417
    :goto_2
    if-ge v3, v7, :cond_d

    .line 418
    invoke-virtual {v6, v3}, Lcrittercism/android/kh;->b(I)Lcrittercism/android/ki;

    move-result-object v8

    .line 421
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 20145
    iget v9, v0, Lcrittercism/android/ko;->b:I

    .line 423
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_6
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ex$b;

    .line 20268
    iget-object v11, v0, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 20327
    iget v11, v11, Lcrittercism/android/iz;->a:I

    .line 424
    if-ne v4, v11, :cond_6

    .line 427
    invoke-virtual {v0}, Lcrittercism/android/ex$b;->c()Lcrittercism/android/kd;

    move-result-object v10

    if-eqz v10, :cond_b

    .line 432
    invoke-direct {p0, v5}, Lcrittercism/android/gv;->a(Lcrittercism/android/kd;)V

    .line 436
    :goto_3
    iget-object v10, p0, Lcrittercism/android/gv;->o:[Lcrittercism/android/ex$b;

    aput-object v0, v10, v4

    .line 442
    :goto_4
    if-nez v0, :cond_7

    .line 448
    invoke-direct {p0, v5}, Lcrittercism/android/gv;->a(Lcrittercism/android/kd;)V

    .line 451
    :cond_7
    if-eqz v1, :cond_9

    .line 452
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcrittercism/android/ex$b;->c()Lcrittercism/android/kd;

    move-result-object v10

    if-eqz v10, :cond_c

    :cond_8
    const-string v0, "<unnamed>"

    .line 455
    :goto_5
    iget-object v10, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 21145
    iget v10, v10, Lcrittercism/android/ko;->b:I

    .line 455
    sub-int v9, v10, v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "parameter "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " v"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v9, v0}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    .line 460
    :cond_9
    invoke-virtual {v8}, Lcrittercism/android/ki;->e()I

    move-result v0

    add-int/2addr v4, v0

    .line 417
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    :cond_a
    move v1, v2

    .line 371
    goto/16 :goto_0

    .line 434
    :cond_b
    invoke-virtual {v0}, Lcrittercism/android/ex$b;->b()Lcrittercism/android/kd;

    move-result-object v10

    invoke-direct {p0, v10}, Lcrittercism/android/gv;->a(Lcrittercism/android/kd;)V

    goto :goto_3

    .line 452
    :cond_c
    invoke-virtual {v0}, Lcrittercism/android/ex$b;->b()Lcrittercism/android/kd;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/kd;->a_()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    .line 468
    :cond_d
    iget-object v0, p0, Lcrittercism/android/gv;->o:[Lcrittercism/android/ex$b;

    array-length v1, v0

    :goto_6
    if-ge v2, v1, :cond_f

    aget-object v3, v0, v2

    .line 469
    if-eqz v3, :cond_e

    .line 473
    invoke-virtual {v3}, Lcrittercism/android/ex$b;->c()Lcrittercism/android/kd;

    move-result-object v4

    .line 475
    if-eqz v4, :cond_e

    .line 476
    invoke-direct {p0, v3}, Lcrittercism/android/gv;->b(Lcrittercism/android/ex$b;)V

    .line 468
    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 479
    :cond_f
    return-void

    :cond_10
    move-object v0, v5

    goto :goto_4

    :cond_11
    move v0, v4

    goto/16 :goto_1
.end method

.method private b()I
    .locals 2

    .prologue
    .line 515
    iget v0, p0, Lcrittercism/android/gv;->j:I

    iget-object v1, p0, Lcrittercism/android/gv;->k:Lcrittercism/android/kg;

    .line 21331
    iget-object v1, v1, Lcrittercism/android/kg;->c:Lcrittercism/android/kh;

    .line 515
    invoke-virtual {v1}, Lcrittercism/android/kh;->b()I

    move-result v1

    sub-int v1, v0, v1

    iget-boolean v0, p0, Lcrittercism/android/gv;->l:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    sub-int v0, v1, v0

    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private b(I)V
    .locals 5

    .prologue
    .line 851
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 31145
    iget v0, v0, Lcrittercism/android/ko;->b:I

    .line 853
    iget-object v1, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcrittercism/android/ko;->b(I)V

    .line 854
    iget-object v1, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    invoke-virtual {v1, p1}, Lcrittercism/android/ko;->f(I)I

    .line 855
    iget v1, p0, Lcrittercism/android/gv;->n:I

    add-int/2addr v1, p1

    iput v1, p0, Lcrittercism/android/gv;->n:I

    .line 857
    iget-object v1, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v1, :cond_1

    .line 858
    :cond_0
    iget-object v1, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 32145
    iget v1, v1, Lcrittercism/android/ko;->b:I

    .line 858
    sub-int v0, v1, v0

    const-string v1, "line = %d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p0, Lcrittercism/android/gv;->n:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    .line 865
    :cond_1
    return-void
.end method

.method private b(Lcrittercism/android/ex$b;)V
    .locals 5

    .prologue
    .line 719
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 27145
    iget v0, v0, Lcrittercism/android/ko;->b:I

    .line 721
    iget-object v1, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcrittercism/android/ko;->b(I)V

    .line 27268
    iget-object v1, p1, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 27327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 723
    invoke-direct {p0, v1}, Lcrittercism/android/gv;->d(I)V

    .line 724
    invoke-virtual {p1}, Lcrittercism/android/ex$b;->b()Lcrittercism/android/kd;

    move-result-object v1

    invoke-direct {p0, v1}, Lcrittercism/android/gv;->a(Lcrittercism/android/kd;)V

    .line 28258
    iget-object v1, p1, Lcrittercism/android/ex$b;->d:Lcrittercism/android/ke;

    .line 725
    invoke-direct {p0, v1}, Lcrittercism/android/gv;->a(Lcrittercism/android/ke;)V

    .line 726
    invoke-virtual {p1}, Lcrittercism/android/ex$b;->c()Lcrittercism/android/kd;

    move-result-object v1

    invoke-direct {p0, v1}, Lcrittercism/android/gv;->a(Lcrittercism/android/kd;)V

    .line 728
    iget-object v1, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v1, :cond_1

    .line 729
    :cond_0
    iget-object v1, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 29145
    iget v1, v1, Lcrittercism/android/ko;->b:I

    .line 729
    sub-int v0, v1, v0

    const-string v1, "%04x: +localx %s"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p0, Lcrittercism/android/gv;->m:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-static {p1}, Lcrittercism/android/gv;->a(Lcrittercism/android/ex$b;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    .line 737
    :cond_1
    return-void
.end method

.method private c()Ljava/util/ArrayList;
    .locals 8

    .prologue
    .line 528
    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcrittercism/android/gv;->k:Lcrittercism/android/kg;

    .line 22331
    iget-object v0, v0, Lcrittercism/android/kg;->c:Lcrittercism/android/kh;

    .line 23124
    iget-object v0, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 528
    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 530
    invoke-direct {p0}, Lcrittercism/android/gv;->b()I

    move-result v2

    .line 531
    new-instance v3, Ljava/util/BitSet;

    iget v0, p0, Lcrittercism/android/gv;->j:I

    sub-int/2addr v0, v2

    invoke-direct {v3, v0}, Ljava/util/BitSet;-><init>(I)V

    .line 532
    iget-object v0, p0, Lcrittercism/android/gv;->f:Lcrittercism/android/ex;

    .line 24124
    iget-object v0, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v4, v0

    .line 534
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v4, :cond_1

    .line 535
    iget-object v5, p0, Lcrittercism/android/gv;->f:Lcrittercism/android/ex;

    invoke-virtual {v5, v0}, Lcrittercism/android/ex;->a(I)Lcrittercism/android/ex$b;

    move-result-object v5

    .line 24268
    iget-object v6, v5, Lcrittercism/android/ex$b;->c:Lcrittercism/android/iz;

    .line 24327
    iget v6, v6, Lcrittercism/android/iz;->a:I

    .line 538
    if-lt v6, v2, :cond_0

    .line 543
    sub-int v7, v6, v2

    invoke-virtual {v3, v7}, Ljava/util/BitSet;->get(I)Z

    move-result v7

    if-nez v7, :cond_0

    .line 547
    sub-int/2addr v6, v2

    invoke-virtual {v3, v6}, Ljava/util/BitSet;->set(I)V

    .line 548
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 534
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 552
    :cond_1
    new-instance v0, Lcrittercism/android/gv$2;

    invoke-direct {v0, p0}, Lcrittercism/android/gv$2;-><init>(Lcrittercism/android/gv;)V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 562
    return-object v1
.end method

.method private c(I)V
    .locals 5

    .prologue
    const/4 v2, 0x1

    .line 875
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 33145
    iget v0, v0, Lcrittercism/android/ko;->b:I

    .line 877
    iget-object v1, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    invoke-virtual {v1, v2}, Lcrittercism/android/ko;->b(I)V

    .line 878
    iget-object v1, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    invoke-virtual {v1, p1}, Lcrittercism/android/ko;->e(I)I

    .line 879
    iget v1, p0, Lcrittercism/android/gv;->m:I

    add-int/2addr v1, p1

    iput v1, p0, Lcrittercism/android/gv;->m:I

    .line 881
    iget-object v1, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v1, :cond_1

    .line 882
    :cond_0
    iget-object v1, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    .line 34145
    iget v1, v1, Lcrittercism/android/ko;->b:I

    .line 882
    sub-int v0, v1, v0

    const-string v1, "%04x: advance pc"

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p0, Lcrittercism/android/gv;->m:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    .line 889
    :cond_1
    return-void
.end method

.method private d(I)V
    .locals 3

    .prologue
    .line 901
    if-gez p1, :cond_0

    .line 902
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Signed value where unsigned required: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 906
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    invoke-virtual {v0, p1}, Lcrittercism/android/ko;->e(I)I

    .line 907
    return-void
.end method


# virtual methods
.method public final a()[B
    .locals 10

    .prologue
    const v1, 0x7fffffff

    const/4 v2, 0x0

    .line 154
    .line 1487
    :try_start_0
    iget-object v0, p0, Lcrittercism/android/gv;->e:Lcrittercism/android/fc;

    if-nez v0, :cond_0

    move v4, v2

    .line 1488
    :goto_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(I)V

    move v3, v2

    .line 1490
    :goto_1
    if-ge v3, v4, :cond_1

    .line 1491
    iget-object v0, p0, Lcrittercism/android/gv;->e:Lcrittercism/android/fc;

    .line 2132
    invoke-virtual {v0, v3}, Lcrittercism/android/fc;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/fc$a;

    .line 1491
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1490
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    .line 1487
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gv;->e:Lcrittercism/android/fc;

    .line 2124
    iget-object v0, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    move v4, v0

    goto :goto_0

    .line 1495
    :cond_1
    new-instance v0, Lcrittercism/android/gv$1;

    invoke-direct {v0, p0}, Lcrittercism/android/gv$1;-><init>(Lcrittercism/android/gv;)V

    invoke-static {v5, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1195
    invoke-direct {p0}, Lcrittercism/android/gv;->c()Ljava/util/ArrayList;

    move-result-object v0

    .line 1197
    invoke-direct {p0, v5, v0}, Lcrittercism/android/gv;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 1200
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    const/4 v3, 0x7

    invoke-virtual {v0, v3}, Lcrittercism/android/ko;->b(I)V

    .line 1202
    iget-object v0, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v0, :cond_3

    .line 1203
    :cond_2
    const/4 v0, 0x1

    const-string v3, "%04x: prologue end"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    iget v7, p0, Lcrittercism/android/gv;->m:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    .line 1206
    :cond_3
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 1207
    iget-object v0, p0, Lcrittercism/android/gv;->f:Lcrittercism/android/ex;

    .line 3124
    iget-object v0, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v7, v0

    move v0, v2

    .line 1219
    :goto_2
    invoke-direct {p0, v0}, Lcrittercism/android/gv;->a(I)I

    move-result v3

    .line 1220
    invoke-direct {p0, v2, v5}, Lcrittercism/android/gv;->a(ILjava/util/ArrayList;)I

    move-result v4

    .line 1230
    if-ge v3, v7, :cond_a

    .line 1231
    iget-object v0, p0, Lcrittercism/android/gv;->f:Lcrittercism/android/ex;

    invoke-virtual {v0, v3}, Lcrittercism/android/ex;->a(I)Lcrittercism/android/ex$b;

    move-result-object v0

    .line 3212
    iget v0, v0, Lcrittercism/android/ex$b;->a:I

    move v2, v0

    .line 1234
    :goto_3
    if-ge v4, v6, :cond_9

    .line 1235
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/fc$a;

    .line 4180
    iget v0, v0, Lcrittercism/android/fc$a;->a:I

    .line 1238
    :goto_4
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 1241
    if-eq v8, v1, :cond_6

    .line 1249
    iget v9, p0, Lcrittercism/android/gv;->i:I

    if-ne v8, v9, :cond_4

    if-ne v2, v1, :cond_4

    if-eq v0, v1, :cond_6

    .line 1255
    :cond_4
    if-ne v8, v0, :cond_5

    .line 1257
    add-int/lit8 v2, v4, 0x1

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/fc$a;

    invoke-direct {p0, v0}, Lcrittercism/android/gv;->a(Lcrittercism/android/fc$a;)V

    move v0, v3

    goto :goto_2

    .line 1259
    :cond_5
    iget v0, p0, Lcrittercism/android/gv;->m:I

    sub-int v0, v8, v0

    invoke-direct {p0, v0}, Lcrittercism/android/gv;->c(I)V

    move v0, v3

    move v2, v4

    .line 1261
    goto :goto_2

    .line 4914
    :cond_6
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcrittercism/android/ko;->b(I)V

    .line 4916
    iget-object v0, p0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    if-nez v0, :cond_7

    iget-object v0, p0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    if-eqz v0, :cond_8

    .line 4917
    :cond_7
    const/4 v0, 0x1

    const-string v1, "end sequence"

    invoke-direct {p0, v0, v1}, Lcrittercism/android/gv;->a(ILjava/lang/String;)V

    .line 1265
    :cond_8
    iget-object v0, p0, Lcrittercism/android/gv;->g:Lcrittercism/android/ko;

    invoke-virtual {v0}, Lcrittercism/android/ko;->e()[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 162
    return-object v0

    .line 164
    :catch_0
    move-exception v0

    const-string v1, "...while encoding debug info"

    invoke-static {v0, v1}, Lcrittercism/android/kr;->a(Ljava/lang/Throwable;Ljava/lang/String;)Lcrittercism/android/kr;

    move-result-object v0

    throw v0

    :cond_9
    move v0, v1

    goto :goto_4

    :cond_a
    move v2, v1

    goto :goto_3
.end method

.class public final Lcrittercism/android/gx;
.super Ljava/lang/Object;


# instance fields
.field a:Lcrittercism/android/eh;

.field final b:Lcrittercism/android/hr;

.field final c:Lcrittercism/android/hr;

.field final d:Lcrittercism/android/hr;

.field final e:Lcrittercism/android/hr;

.field final f:Lcrittercism/android/hz;

.field final g:Lcrittercism/android/ib;

.field final h:Lcrittercism/android/hv;

.field final i:Lcrittercism/android/he;

.field final j:Lcrittercism/android/hq;

.field public final k:Lcrittercism/android/gt;

.field final l:Lcrittercism/android/hr;

.field final m:Lcrittercism/android/hr;

.field private final n:Lcrittercism/android/hg;

.field private final o:[Lcrittercism/android/hw;

.field private p:I

.field private q:I


# direct methods
.method public constructor <init>(Lcrittercism/android/eh;)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x4

    const/4 v3, 0x1

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Lcrittercism/android/gx;->a:Lcrittercism/android/eh;

    .line 114
    new-instance v0, Lcrittercism/android/hg;

    invoke-direct {v0, p0}, Lcrittercism/android/hg;-><init>(Lcrittercism/android/gx;)V

    iput-object v0, p0, Lcrittercism/android/gx;->n:Lcrittercism/android/hg;

    .line 115
    new-instance v0, Lcrittercism/android/hr;

    sget v1, Lcrittercism/android/hr$a;->a:I

    invoke-direct {v0, v5, p0, v4, v1}, Lcrittercism/android/hr;-><init>(Ljava/lang/String;Lcrittercism/android/gx;II)V

    iput-object v0, p0, Lcrittercism/android/gx;->c:Lcrittercism/android/hr;

    .line 116
    new-instance v0, Lcrittercism/android/hr;

    const-string v1, "word_data"

    sget v2, Lcrittercism/android/hr$a;->b:I

    invoke-direct {v0, v1, p0, v4, v2}, Lcrittercism/android/hr;-><init>(Ljava/lang/String;Lcrittercism/android/gx;II)V

    iput-object v0, p0, Lcrittercism/android/gx;->b:Lcrittercism/android/hr;

    .line 117
    new-instance v0, Lcrittercism/android/hr;

    const-string v1, "string_data"

    sget v2, Lcrittercism/android/hr$a;->c:I

    invoke-direct {v0, v1, p0, v3, v2}, Lcrittercism/android/hr;-><init>(Ljava/lang/String;Lcrittercism/android/gx;II)V

    iput-object v0, p0, Lcrittercism/android/gx;->e:Lcrittercism/android/hr;

    .line 119
    new-instance v0, Lcrittercism/android/hr;

    sget v1, Lcrittercism/android/hr$a;->a:I

    invoke-direct {v0, v5, p0, v3, v1}, Lcrittercism/android/hr;-><init>(Ljava/lang/String;Lcrittercism/android/gx;II)V

    iput-object v0, p0, Lcrittercism/android/gx;->l:Lcrittercism/android/hr;

    .line 120
    new-instance v0, Lcrittercism/android/hr;

    const-string v1, "byte_data"

    sget v2, Lcrittercism/android/hr$a;->b:I

    invoke-direct {v0, v1, p0, v3, v2}, Lcrittercism/android/hr;-><init>(Ljava/lang/String;Lcrittercism/android/gx;II)V

    iput-object v0, p0, Lcrittercism/android/gx;->m:Lcrittercism/android/hr;

    .line 121
    new-instance v0, Lcrittercism/android/hz;

    invoke-direct {v0, p0}, Lcrittercism/android/hz;-><init>(Lcrittercism/android/gx;)V

    iput-object v0, p0, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    .line 122
    new-instance v0, Lcrittercism/android/ib;

    invoke-direct {v0, p0}, Lcrittercism/android/ib;-><init>(Lcrittercism/android/gx;)V

    iput-object v0, p0, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 123
    new-instance v0, Lcrittercism/android/hv;

    invoke-direct {v0, p0}, Lcrittercism/android/hv;-><init>(Lcrittercism/android/gx;)V

    iput-object v0, p0, Lcrittercism/android/gx;->h:Lcrittercism/android/hv;

    .line 124
    new-instance v0, Lcrittercism/android/he;

    invoke-direct {v0, p0}, Lcrittercism/android/he;-><init>(Lcrittercism/android/gx;)V

    iput-object v0, p0, Lcrittercism/android/gx;->i:Lcrittercism/android/he;

    .line 125
    new-instance v0, Lcrittercism/android/hq;

    invoke-direct {v0, p0}, Lcrittercism/android/hq;-><init>(Lcrittercism/android/gx;)V

    iput-object v0, p0, Lcrittercism/android/gx;->j:Lcrittercism/android/hq;

    .line 126
    new-instance v0, Lcrittercism/android/gt;

    invoke-direct {v0, p0}, Lcrittercism/android/gt;-><init>(Lcrittercism/android/gx;)V

    iput-object v0, p0, Lcrittercism/android/gx;->k:Lcrittercism/android/gt;

    .line 127
    new-instance v0, Lcrittercism/android/hr;

    const-string v1, "map"

    sget v2, Lcrittercism/android/hr$a;->a:I

    invoke-direct {v0, v1, p0, v4, v2}, Lcrittercism/android/hr;-><init>(Ljava/lang/String;Lcrittercism/android/gx;II)V

    iput-object v0, p0, Lcrittercism/android/gx;->d:Lcrittercism/android/hr;

    .line 133
    const/16 v0, 0xd

    new-array v0, v0, [Lcrittercism/android/hw;

    const/4 v1, 0x0

    iget-object v2, p0, Lcrittercism/android/gx;->n:Lcrittercism/android/hg;

    aput-object v2, v0, v1

    iget-object v1, p0, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    aput-object v1, v0, v3

    const/4 v1, 0x2

    iget-object v2, p0, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lcrittercism/android/gx;->h:Lcrittercism/android/hv;

    aput-object v2, v0, v1

    iget-object v1, p0, Lcrittercism/android/gx;->i:Lcrittercism/android/he;

    aput-object v1, v0, v4

    const/4 v1, 0x5

    iget-object v2, p0, Lcrittercism/android/gx;->j:Lcrittercism/android/hq;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, p0, Lcrittercism/android/gx;->k:Lcrittercism/android/gt;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    iget-object v2, p0, Lcrittercism/android/gx;->b:Lcrittercism/android/hr;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    iget-object v2, p0, Lcrittercism/android/gx;->c:Lcrittercism/android/hr;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    iget-object v2, p0, Lcrittercism/android/gx;->e:Lcrittercism/android/hr;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    iget-object v2, p0, Lcrittercism/android/gx;->m:Lcrittercism/android/hr;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    iget-object v2, p0, Lcrittercism/android/gx;->l:Lcrittercism/android/hr;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    iget-object v2, p0, Lcrittercism/android/gx;->d:Lcrittercism/android/hr;

    aput-object v2, v0, v1

    iput-object v0, p0, Lcrittercism/android/gx;->o:[Lcrittercism/android/hw;

    .line 138
    const/4 v0, -0x1

    iput v0, p0, Lcrittercism/android/gx;->p:I

    .line 139
    const/16 v0, 0x4f

    iput v0, p0, Lcrittercism/android/gx;->q:I

    .line 140
    return-void
.end method


# virtual methods
.method final a()I
    .locals 2

    .prologue
    .line 248
    iget v0, p0, Lcrittercism/android/gx;->p:I

    if-gez v0, :cond_0

    .line 249
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "file size not yet known"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 252
    :cond_0
    iget v0, p0, Lcrittercism/android/gx;->p:I

    return v0
.end method

.method final a(Lcrittercism/android/ji;)V
    .locals 2

    .prologue
    .line 444
    instance-of v0, p1, Lcrittercism/android/kd;

    if-eqz v0, :cond_1

    .line 445
    iget-object v0, p0, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    check-cast p1, Lcrittercism/android/kd;

    invoke-virtual {v0, p1}, Lcrittercism/android/hz;->a(Lcrittercism/android/kd;)Lcrittercism/android/hy;

    .line 457
    :cond_0
    :goto_0
    return-void

    .line 446
    :cond_1
    instance-of v0, p1, Lcrittercism/android/ke;

    if-eqz v0, :cond_2

    .line 447
    iget-object v0, p0, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    check-cast p1, Lcrittercism/android/ke;

    invoke-virtual {v0, p1}, Lcrittercism/android/ib;->a(Lcrittercism/android/ke;)Lcrittercism/android/ia;

    goto :goto_0

    .line 448
    :cond_2
    instance-of v0, p1, Lcrittercism/android/jl;

    if-eqz v0, :cond_3

    .line 449
    iget-object v0, p0, Lcrittercism/android/gx;->j:Lcrittercism/android/hq;

    check-cast p1, Lcrittercism/android/jl;

    invoke-virtual {v0, p1}, Lcrittercism/android/hq;->a(Lcrittercism/android/jl;)Lcrittercism/android/hp;

    goto :goto_0

    .line 450
    :cond_3
    instance-of v0, p1, Lcrittercism/android/jr;

    if-eqz v0, :cond_4

    .line 451
    iget-object v0, p0, Lcrittercism/android/gx;->i:Lcrittercism/android/he;

    check-cast p1, Lcrittercism/android/jr;

    invoke-virtual {v0, p1}, Lcrittercism/android/he;->a(Lcrittercism/android/jr;)Lcrittercism/android/hd;

    goto :goto_0

    .line 452
    :cond_4
    instance-of v0, p1, Lcrittercism/android/jq;

    if-eqz v0, :cond_5

    .line 453
    iget-object v0, p0, Lcrittercism/android/gx;->i:Lcrittercism/android/he;

    check-cast p1, Lcrittercism/android/jq;

    invoke-virtual {p1}, Lcrittercism/android/jq;->f()Lcrittercism/android/jr;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcrittercism/android/he;->a(Lcrittercism/android/jr;)Lcrittercism/android/hd;

    goto :goto_0

    .line 454
    :cond_5
    if-nez p1, :cond_0

    .line 455
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "cst == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b()Lcrittercism/android/ko;
    .locals 11

    .prologue
    const/16 v10, 0x14

    const/16 v9, 0xc

    const/4 v4, 0x0

    .line 502
    iget-object v2, p0, Lcrittercism/android/gx;->k:Lcrittercism/android/gt;

    invoke-virtual {v2}, Lcrittercism/android/gt;->f()V

    .line 503
    iget-object v2, p0, Lcrittercism/android/gx;->l:Lcrittercism/android/hr;

    invoke-virtual {v2}, Lcrittercism/android/hr;->f()V

    .line 504
    iget-object v2, p0, Lcrittercism/android/gx;->b:Lcrittercism/android/hr;

    invoke-virtual {v2}, Lcrittercism/android/hr;->f()V

    .line 505
    iget-object v2, p0, Lcrittercism/android/gx;->m:Lcrittercism/android/hr;

    invoke-virtual {v2}, Lcrittercism/android/hr;->f()V

    .line 506
    iget-object v2, p0, Lcrittercism/android/gx;->j:Lcrittercism/android/hq;

    invoke-virtual {v2}, Lcrittercism/android/hq;->f()V

    .line 507
    iget-object v2, p0, Lcrittercism/android/gx;->i:Lcrittercism/android/he;

    invoke-virtual {v2}, Lcrittercism/android/he;->f()V

    .line 508
    iget-object v2, p0, Lcrittercism/android/gx;->h:Lcrittercism/android/hv;

    invoke-virtual {v2}, Lcrittercism/android/hv;->f()V

    .line 509
    iget-object v2, p0, Lcrittercism/android/gx;->c:Lcrittercism/android/hr;

    invoke-virtual {v2}, Lcrittercism/android/hr;->f()V

    .line 510
    iget-object v2, p0, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    invoke-virtual {v2}, Lcrittercism/android/ib;->f()V

    .line 511
    iget-object v2, p0, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    invoke-virtual {v2}, Lcrittercism/android/hz;->f()V

    .line 512
    iget-object v2, p0, Lcrittercism/android/gx;->e:Lcrittercism/android/hr;

    invoke-virtual {v2}, Lcrittercism/android/hr;->f()V

    .line 513
    iget-object v2, p0, Lcrittercism/android/gx;->n:Lcrittercism/android/hg;

    invoke-virtual {v2}, Lcrittercism/android/hg;->f()V

    .line 517
    iget-object v2, p0, Lcrittercism/android/gx;->o:[Lcrittercism/android/hw;

    array-length v6, v2

    move v5, v4

    move v2, v4

    .line 520
    :goto_0
    if-ge v5, v6, :cond_5

    .line 521
    iget-object v3, p0, Lcrittercism/android/gx;->o:[Lcrittercism/android/hw;

    aget-object v3, v3, v5

    .line 1125
    if-gez v2, :cond_0

    .line 1126
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "fileOffset < 0"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1129
    :cond_0
    iget v7, v3, Lcrittercism/android/hw;->d:I

    if-ltz v7, :cond_1

    .line 1130
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "fileOffset already set"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1133
    :cond_1
    iget v7, v3, Lcrittercism/android/hw;->c:I

    add-int/lit8 v7, v7, -0x1

    .line 1134
    add-int v8, v2, v7

    xor-int/lit8 v7, v7, -0x1

    and-int/2addr v7, v8

    .line 1136
    iput v7, v3, Lcrittercism/android/hw;->d:I

    .line 523
    if-ge v7, v2, :cond_2

    .line 524
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "bogus placement for section "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 528
    :cond_2
    :try_start_0
    iget-object v2, p0, Lcrittercism/android/gx;->d:Lcrittercism/android/hr;

    if-ne v3, v2, :cond_3

    .line 534
    iget-object v2, p0, Lcrittercism/android/gx;->o:[Lcrittercism/android/hw;

    iget-object v8, p0, Lcrittercism/android/gx;->d:Lcrittercism/android/hr;

    invoke-static {v2, v8}, Lcrittercism/android/hl;->a([Lcrittercism/android/hw;Lcrittercism/android/hr;)V

    .line 535
    iget-object v2, p0, Lcrittercism/android/gx;->d:Lcrittercism/android/hr;

    invoke-virtual {v2}, Lcrittercism/android/hr;->f()V

    .line 538
    :cond_3
    instance-of v2, v3, Lcrittercism/android/hr;

    if-eqz v2, :cond_4

    .line 543
    move-object v0, v3

    check-cast v0, Lcrittercism/android/hr;

    move-object v2, v0

    invoke-virtual {v2}, Lcrittercism/android/hr;->d()V

    .line 546
    :cond_4
    invoke-virtual {v3}, Lcrittercism/android/hw;->c_()I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    add-int v3, v7, v2

    .line 520
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    move v2, v3

    goto :goto_0

    .line 548
    :catch_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "...while writing section "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcrittercism/android/kr;->a(Ljava/lang/Throwable;Ljava/lang/String;)Lcrittercism/android/kr;

    move-result-object v2

    throw v2

    .line 555
    :cond_5
    iput v2, p0, Lcrittercism/android/gx;->p:I

    .line 556
    iget v2, p0, Lcrittercism/android/gx;->p:I

    new-array v3, v2, [B

    .line 557
    new-instance v5, Lcrittercism/android/ko;

    invoke-direct {v5, v3}, Lcrittercism/android/ko;-><init>([B)V

    .line 563
    :goto_1
    if-ge v4, v6, :cond_8

    .line 565
    :try_start_1
    iget-object v2, p0, Lcrittercism/android/gx;->o:[Lcrittercism/android/hw;

    aget-object v2, v2, v4

    .line 566
    invoke-virtual {v2}, Lcrittercism/android/hw;->e()I

    move-result v7

    .line 2145
    iget v8, v5, Lcrittercism/android/ko;->b:I

    .line 566
    sub-int/2addr v7, v8

    .line 567
    if-gez v7, :cond_6

    .line 568
    new-instance v2, Lcrittercism/android/kr;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "excess write of "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    neg-int v5, v7

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcrittercism/android/kr;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 573
    :catch_1
    move-exception v2

    .line 575
    instance-of v3, v2, Lcrittercism/android/kr;

    if-eqz v3, :cond_7

    .line 576
    check-cast v2, Lcrittercism/android/kr;

    .line 580
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "...while writing section "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcrittercism/android/kr;->a(Ljava/lang/String;)V

    .line 581
    throw v2

    .line 571
    :cond_6
    :try_start_2
    invoke-virtual {v2}, Lcrittercism/android/hw;->e()I

    move-result v7

    .line 3145
    iget v8, v5, Lcrittercism/android/ko;->b:I

    .line 571
    sub-int/2addr v7, v8

    invoke-virtual {v5, v7}, Lcrittercism/android/ko;->g(I)V

    .line 572
    invoke-virtual {v2, v5}, Lcrittercism/android/hw;->c(Lcrittercism/android/kl;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    .line 563
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_1

    .line 578
    :cond_7
    new-instance v3, Lcrittercism/android/kr;

    invoke-direct {v3, v2}, Lcrittercism/android/kr;-><init>(Ljava/lang/Throwable;)V

    move-object v2, v3

    goto :goto_2

    .line 4145
    :cond_8
    iget v2, v5, Lcrittercism/android/ko;->b:I

    .line 585
    iget v4, p0, Lcrittercism/android/gx;->p:I

    if-eq v2, v4, :cond_9

    .line 586
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "foreshortened write"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 4629
    :cond_9
    :try_start_3
    const-string v2, "SHA-1"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    :try_end_3
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_3

    move-result-object v2

    .line 4634
    const/16 v4, 0x20

    array-length v6, v3

    add-int/lit8 v6, v6, -0x20

    invoke-virtual {v2, v3, v4, v6}, Ljava/security/MessageDigest;->update([BII)V

    .line 4637
    const/16 v4, 0xc

    const/16 v6, 0x14

    :try_start_4
    invoke-virtual {v2, v3, v4, v6}, Ljava/security/MessageDigest;->digest([BII)I

    move-result v2

    .line 4638
    if-eq v2, v10, :cond_a

    .line 4639
    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "unexpected digest write: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " bytes"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_4
    .catch Ljava/security/DigestException; {:try_start_4 .. :try_end_4} :catch_2

    .line 4642
    :catch_2
    move-exception v2

    .line 4643
    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v3

    .line 4630
    :catch_3
    move-exception v2

    .line 4631
    new-instance v3, Ljava/lang/RuntimeException;

    invoke-direct {v3, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v3

    .line 4654
    :cond_a
    new-instance v2, Ljava/util/zip/Adler32;

    invoke-direct {v2}, Ljava/util/zip/Adler32;-><init>()V

    .line 4656
    array-length v4, v3

    add-int/lit8 v4, v4, -0xc

    invoke-virtual {v2, v3, v9, v4}, Ljava/util/zip/Adler32;->update([BII)V

    .line 4658
    invoke-virtual {v2}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v6

    long-to-int v2, v6

    .line 4660
    const/16 v4, 0x8

    int-to-byte v6, v2

    aput-byte v6, v3, v4

    .line 4661
    const/16 v4, 0x9

    shr-int/lit8 v6, v2, 0x8

    int-to-byte v6, v6

    aput-byte v6, v3, v4

    .line 4662
    const/16 v4, 0xa

    shr-int/lit8 v6, v2, 0x10

    int-to-byte v6, v6

    aput-byte v6, v3, v4

    .line 4663
    const/16 v4, 0xb

    shr-int/lit8 v2, v2, 0x18

    int-to-byte v2, v2

    aput-byte v2, v3, v4

    .line 601
    return-object v5
.end method

.class public final Lcrittercism/android/fb;
.super Ljava/lang/Object;


# instance fields
.field final a:I

.field public b:Ljava/util/ArrayList;

.field public c:Z

.field public d:Z

.field e:I

.field private final f:Lcrittercism/android/eh;


# direct methods
.method public constructor <init>(Lcrittercism/android/eh;II)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lcrittercism/android/fb;->f:Lcrittercism/android/eh;

    .line 79
    iput p3, p0, Lcrittercism/android/fb;->a:I

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    .line 81
    const/4 v0, -0x1

    iput v0, p0, Lcrittercism/android/fb;->e:I

    .line 82
    iput-boolean v1, p0, Lcrittercism/android/fb;->c:Z

    .line 83
    iput-boolean v1, p0, Lcrittercism/android/fb;->d:Z

    .line 84
    return-void
.end method

.method private a(Lcrittercism/android/ep;Lcrittercism/android/er;)Lcrittercism/android/er;
    .locals 1

    .prologue
    .line 505
    :goto_0
    if-eqz p2, :cond_0

    .line 14116
    iget-object v0, p2, Lcrittercism/android/er;->d:Lcrittercism/android/ev;

    .line 506
    invoke-virtual {v0, p1}, Lcrittercism/android/ev;->b(Lcrittercism/android/ep;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 510
    iget-object v0, p0, Lcrittercism/android/fb;->f:Lcrittercism/android/eh;

    invoke-static {p2, v0}, Lcrittercism/android/es;->a(Lcrittercism/android/er;Lcrittercism/android/eh;)Lcrittercism/android/er;

    move-result-object p2

    goto :goto_0

    .line 513
    :cond_0
    return-object p2
.end method

.method public static a(Ljava/util/HashSet;Lcrittercism/android/ep;)V
    .locals 4

    .prologue
    .line 171
    instance-of v0, p1, Lcrittercism/android/en;

    if-eqz v0, :cond_1

    .line 172
    check-cast p1, Lcrittercism/android/en;

    .line 3107
    iget-object v0, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 173
    invoke-virtual {p0, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 184
    :cond_0
    :goto_0
    return-void

    .line 174
    :cond_1
    instance-of v0, p1, Lcrittercism/android/ey;

    if-eqz v0, :cond_2

    .line 175
    check-cast p1, Lcrittercism/android/ey;

    .line 4068
    iget-object v1, p1, Lcrittercism/android/ey;->a:Lcrittercism/android/jb;

    .line 176
    invoke-virtual {v1}, Lcrittercism/android/jb;->a()I

    move-result v2

    .line 177
    const/4 v0, 0x0

    :goto_1
    if-ge v0, v2, :cond_0

    .line 178
    invoke-virtual {v1, v0}, Lcrittercism/android/jb;->a(I)Lcrittercism/android/iz;

    move-result-object v3

    invoke-static {p0, v3}, Lcrittercism/android/fb;->a(Ljava/util/HashSet;Lcrittercism/android/iz;)V

    .line 177
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 180
    :cond_2
    instance-of v0, p1, Lcrittercism/android/ez;

    if-eqz v0, :cond_0

    .line 181
    check-cast p1, Lcrittercism/android/ez;

    .line 4084
    iget-object v0, p1, Lcrittercism/android/ez;->a:Lcrittercism/android/iz;

    .line 182
    invoke-static {p0, v0}, Lcrittercism/android/fb;->a(Ljava/util/HashSet;Lcrittercism/android/iz;)V

    goto :goto_0
.end method

.method private static a(Ljava/util/HashSet;Lcrittercism/android/iz;)V
    .locals 4

    .prologue
    .line 195
    if-nez p1, :cond_1

    .line 215
    :cond_0
    :goto_0
    return-void

    .line 4347
    :cond_1
    iget-object v0, p1, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    .line 5132
    iget-object v1, v0, Lcrittercism/android/iv;->a:Lcrittercism/android/kd;

    .line 5141
    iget-object v0, v0, Lcrittercism/android/iv;->b:Lcrittercism/android/kd;

    .line 202
    invoke-virtual {p1}, Lcrittercism/android/iz;->b()Lcrittercism/android/ki;

    move-result-object v2

    .line 204
    sget-object v3, Lcrittercism/android/ki;->j:Lcrittercism/android/ki;

    if-eq v2, v3, :cond_2

    .line 205
    invoke-static {v2}, Lcrittercism/android/ke;->a(Lcrittercism/android/ki;)Lcrittercism/android/ke;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 208
    :cond_2
    if-eqz v1, :cond_3

    .line 209
    invoke-virtual {p0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 212
    :cond_3
    if-eqz v0, :cond_0

    .line 213
    invoke-virtual {p0, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method private static a(Lcrittercism/android/iz;)Z
    .locals 1

    .prologue
    .line 142
    if-eqz p0, :cond_0

    .line 1347
    iget-object v0, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    .line 2132
    iget-object v0, v0, Lcrittercism/android/iv;->a:Lcrittercism/android/kd;

    .line 142
    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private b(Lcrittercism/android/ep;)Lcrittercism/android/er;
    .locals 4

    .prologue
    .line 524
    .line 14247
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    const/4 v1, 0x0

    .line 15205
    iget-object v2, p1, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 16125
    iget-boolean v2, v2, Lcrittercism/android/er;->e:Z

    .line 14247
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcrittercism/android/ja;->a(IZLjava/util/BitSet;)Lcrittercism/android/ja;

    move-result-object v0

    .line 14249
    invoke-virtual {p1, v0}, Lcrittercism/android/ep;->a(Lcrittercism/android/ja;)Lcrittercism/android/ep;

    move-result-object v0

    .line 16176
    iget-object v1, p1, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 524
    invoke-direct {p0, v0, v1}, Lcrittercism/android/fb;->a(Lcrittercism/android/ep;Lcrittercism/android/er;)Lcrittercism/android/er;

    move-result-object v0

    .line 525
    if-nez v0, :cond_0

    .line 526
    new-instance v0, Lcrittercism/android/kq;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No expanded opcode for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcrittercism/android/kq;-><init>(Ljava/lang/String;)V

    throw v0

    .line 528
    :cond_0
    return-object v0
.end method

.method private c()Z
    .locals 10

    .prologue
    const/4 v2, 0x0

    .line 679
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v2

    .line 682
    :goto_0
    if-ge v2, v3, :cond_2

    .line 683
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 684
    instance-of v1, v0, Lcrittercism/android/fh;

    if-eqz v1, :cond_3

    .line 29176
    iget-object v5, v0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    move-object v1, v0

    .line 690
    check-cast v1, Lcrittercism/android/fh;

    .line 30116
    iget-object v6, v5, Lcrittercism/android/er;->d:Lcrittercism/android/ev;

    .line 692
    invoke-virtual {v6, v1}, Lcrittercism/android/ev;->a(Lcrittercism/android/fh;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 31107
    iget v4, v5, Lcrittercism/android/er;->b:I

    .line 696
    const/16 v6, 0x28

    if-ne v4, v6, :cond_1

    .line 698
    invoke-direct {p0, v0, v5}, Lcrittercism/android/fb;->a(Lcrittercism/android/ep;Lcrittercism/android/er;)Lcrittercism/android/er;

    move-result-object v1

    .line 699
    if-nez v1, :cond_0

    .line 705
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "method too long"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 707
    :cond_0
    iget-object v4, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcrittercism/android/ep;->a(Lcrittercism/android/er;)Lcrittercism/android/ep;

    move-result-object v0

    invoke-virtual {v4, v2, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move v0, v2

    move v1, v3

    .line 746
    :goto_1
    const/4 v2, 0x1

    move v3, v1

    move v9, v2

    move v2, v0

    move v0, v9

    .line 682
    :goto_2
    add-int/lit8 v2, v2, 0x1

    move v4, v0

    goto :goto_0

    .line 728
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/em;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_1

    .line 737
    new-instance v4, Lcrittercism/android/fh;

    sget-object v5, Lcrittercism/android/es;->P:Lcrittercism/android/er;

    .line 31185
    iget-object v6, v1, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 737
    sget-object v7, Lcrittercism/android/ja;->a:Lcrittercism/android/ja;

    .line 32086
    iget-object v8, v1, Lcrittercism/android/fh;->a:Lcrittercism/android/em;

    .line 737
    invoke-direct {v4, v5, v6, v7, v8}, Lcrittercism/android/fh;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/em;)V

    .line 740
    iget-object v5, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v5, v2, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 741
    iget-object v4, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Lcrittercism/android/fh;->a(Lcrittercism/android/em;)Lcrittercism/android/fh;

    move-result-object v0

    invoke-virtual {v4, v2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 742
    add-int/lit8 v1, v3, 0x1

    .line 743
    add-int/lit8 v0, v2, 0x1

    goto :goto_1

    .line 731
    :catch_0
    move-exception v0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "unpaired TargetInsn (dangling)"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 735
    :catch_1
    move-exception v0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "unpaired TargetInsn"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 749
    :cond_2
    return v4

    :cond_3
    move v0, v4

    goto :goto_2
.end method


# virtual methods
.method public final a(Lcrittercism/android/ep;)V
    .locals 6

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 223
    iget-object v2, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5245
    iget-boolean v2, p0, Lcrittercism/android/fb;->c:Z

    if-nez v2, :cond_0

    .line 6185
    iget-object v2, p1, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 7166
    iget v2, v2, Lcrittercism/android/jf;->b:I

    .line 5247
    if-ltz v2, :cond_0

    .line 5248
    iput-boolean v1, p0, Lcrittercism/android/fb;->c:Z

    .line 5252
    :cond_0
    iget-boolean v2, p0, Lcrittercism/android/fb;->d:Z

    if-nez v2, :cond_2

    .line 8115
    instance-of v2, p1, Lcrittercism/android/ey;

    if-eqz v2, :cond_4

    .line 8116
    check-cast p1, Lcrittercism/android/ey;

    .line 9068
    iget-object v3, p1, Lcrittercism/android/ey;->a:Lcrittercism/android/jb;

    .line 8117
    invoke-virtual {v3}, Lcrittercism/android/jb;->a()I

    move-result v4

    move v2, v0

    .line 8118
    :goto_0
    if-ge v2, v4, :cond_1

    .line 8119
    invoke-virtual {v3, v2}, Lcrittercism/android/jb;->a(I)Lcrittercism/android/iz;

    move-result-object v5

    invoke-static {v5}, Lcrittercism/android/fb;->a(Lcrittercism/android/iz;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v0, v1

    .line 5253
    :cond_1
    :goto_1
    if-eqz v0, :cond_2

    .line 5254
    iput-boolean v1, p0, Lcrittercism/android/fb;->d:Z

    .line 225
    :cond_2
    return-void

    .line 8118
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 8123
    :cond_4
    instance-of v2, p1, Lcrittercism/android/ez;

    if-eqz v2, :cond_1

    .line 8124
    check-cast p1, Lcrittercism/android/ez;

    .line 9084
    iget-object v2, p1, Lcrittercism/android/ez;->a:Lcrittercism/android/iz;

    .line 8125
    invoke-static {v2}, Lcrittercism/android/fb;->a(Lcrittercism/android/iz;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v0, v1

    .line 8126
    goto :goto_1
.end method

.method final a([Lcrittercism/android/er;)V
    .locals 13

    .prologue
    const/4 v2, 0x0

    .line 396
    iget v0, p0, Lcrittercism/android/fb;->e:I

    if-gez v0, :cond_1

    move v1, v2

    .line 9447
    :goto_0
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    .line 9455
    iget v3, p0, Lcrittercism/android/fb;->e:I

    move v7, v2

    .line 9457
    :goto_1
    if-ge v7, v8, :cond_7

    .line 9458
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 9459
    aget-object v4, p1, v7

    .line 9460
    invoke-direct {p0, v0, v4}, Lcrittercism/android/fb;->a(Lcrittercism/android/ep;Lcrittercism/android/er;)Lcrittercism/android/er;

    move-result-object v9

    .line 9462
    if-nez v9, :cond_6

    .line 9467
    invoke-direct {p0, v0}, Lcrittercism/android/fb;->b(Lcrittercism/android/ep;)Lcrittercism/android/er;

    move-result-object v4

    .line 10116
    iget-object v4, v4, Lcrittercism/android/er;->d:Lcrittercism/android/ev;

    .line 9468
    invoke-virtual {v4, v0}, Lcrittercism/android/ev;->c(Lcrittercism/android/ep;)Ljava/util/BitSet;

    move-result-object v10

    .line 11205
    iget-object v4, v0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 12125
    iget-boolean v5, v4, Lcrittercism/android/er;->e:Z

    .line 10222
    iget-object v4, v0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 13124
    iget-object v4, v4, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v11, v4

    .line 10226
    if-eqz v5, :cond_b

    invoke-virtual {v10, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v4

    if-nez v4, :cond_b

    .line 10227
    iget-object v4, v0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    invoke-virtual {v4, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v4

    invoke-virtual {v4}, Lcrittercism/android/iz;->e()I

    move-result v4

    move v6, v4

    .line 10230
    :goto_2
    if-eqz v5, :cond_2

    const/4 v4, 0x1

    :goto_3
    move v5, v4

    move v4, v2

    :goto_4
    if-ge v5, v11, :cond_3

    .line 10231
    invoke-virtual {v10, v5}, Ljava/util/BitSet;->get(I)Z

    move-result v12

    if-nez v12, :cond_0

    .line 10232
    iget-object v12, v0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    invoke-virtual {v12, v5}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v12

    invoke-virtual {v12}, Lcrittercism/android/iz;->e()I

    move-result v12

    add-int/2addr v4, v12

    .line 10230
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 396
    :cond_1
    iget v0, p0, Lcrittercism/android/fb;->e:I

    move v1, v0

    goto :goto_0

    :cond_2
    move v4, v2

    .line 10230
    goto :goto_3

    .line 10236
    :cond_3
    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 9470
    if-le v0, v3, :cond_4

    move v3, v0

    .line 9477
    :cond_4
    :goto_5
    aput-object v9, p1, v7

    .line 9457
    :cond_5
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_1

    .line 9473
    :cond_6
    if-eq v4, v9, :cond_5

    goto :goto_5

    .line 404
    :cond_7
    if-ge v1, v3, :cond_a

    .line 408
    sub-int v4, v3, v1

    .line 409
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v1, v2

    .line 411
    :goto_6
    if-ge v1, v5, :cond_9

    .line 419
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 420
    instance-of v6, v0, Lcrittercism/android/em;

    if-nez v6, :cond_8

    .line 425
    iget-object v6, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Lcrittercism/android/ep;->c(I)Lcrittercism/android/ep;

    move-result-object v0

    invoke-virtual {v6, v1, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 411
    :cond_8
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_6

    :cond_9
    move v1, v3

    .line 430
    goto/16 :goto_0

    .line 432
    :cond_a
    iput v1, p0, Lcrittercism/android/fb;->e:I

    .line 433
    return-void

    :cond_b
    move v6, v2

    goto :goto_2
.end method

.method final a()[Lcrittercism/android/er;
    .locals 4

    .prologue
    .line 375
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 376
    new-array v3, v2, [Lcrittercism/android/er;

    .line 378
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v2, :cond_0

    .line 379
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 9176
    iget-object v0, v0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 379
    aput-object v0, v3, v1

    .line 378
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 382
    :cond_0
    return-object v3
.end method

.method final b()V
    .locals 5

    .prologue
    const/4 v2, 0x0

    .line 645
    .line 27658
    :cond_0
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v1, v2

    move v3, v2

    .line 27660
    :goto_0
    if-ge v1, v4, :cond_2

    .line 27661
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 28365
    if-gez v3, :cond_1

    .line 28366
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "address < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 28369
    :cond_1
    iput v3, v0, Lcrittercism/android/ep;->c:I

    .line 27663
    invoke-virtual {v0}, Lcrittercism/android/ep;->f()I

    move-result v0

    add-int/2addr v3, v0

    .line 27660
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 646
    :cond_2
    invoke-direct {p0}, Lcrittercism/android/fb;->c()Z

    move-result v0

    if-nez v0, :cond_0

    .line 650
    return-void
.end method

.method final b([Lcrittercism/android/er;)V
    .locals 13

    .prologue
    const/4 v2, 0x0

    const/4 v6, 0x0

    .line 554
    iget v0, p0, Lcrittercism/android/fb;->e:I

    if-nez v0, :cond_1

    .line 562
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 564
    :goto_0
    if-ge v6, v1, :cond_b

    .line 565
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 17176
    iget-object v2, v0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 567
    aget-object v3, p1, v6

    .line 569
    if-eq v2, v3, :cond_0

    .line 570
    iget-object v2, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Lcrittercism/android/ep;->a(Lcrittercism/android/er;)Lcrittercism/android/ep;

    move-result-object v0

    invoke-virtual {v2, v6, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 564
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 17594
    :cond_1
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    .line 17595
    new-instance v8, Ljava/util/ArrayList;

    mul-int/lit8 v0, v7, 0x2

    invoke-direct {v8, v0}, Ljava/util/ArrayList;-><init>(I)V

    move v5, v6

    .line 17597
    :goto_1
    if-ge v5, v7, :cond_a

    .line 17598
    iget-object v0, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 18176
    iget-object v9, v0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 17600
    aget-object v1, p1, v5

    .line 17604
    if-eqz v1, :cond_5

    move-object v3, v2

    move-object v4, v1

    move-object v1, v2

    .line 17620
    :goto_2
    if-eqz v1, :cond_2

    .line 17621
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 17624
    :cond_2
    if-eq v4, v9, :cond_3

    .line 17625
    invoke-virtual {v0, v4}, Lcrittercism/android/ep;->a(Lcrittercism/android/er;)Lcrittercism/android/ep;

    move-result-object v0

    .line 17627
    :cond_3
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 17629
    if-eqz v3, :cond_4

    .line 17630
    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 17597
    :cond_4
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_1

    .line 17610
    :cond_5
    invoke-direct {p0, v0}, Lcrittercism/android/fb;->b(Lcrittercism/android/ep;)Lcrittercism/android/er;

    move-result-object v4

    .line 19116
    iget-object v1, v4, Lcrittercism/android/er;->d:Lcrittercism/android/ev;

    .line 17611
    invoke-virtual {v1, v0}, Lcrittercism/android/ev;->c(Lcrittercism/android/ep;)Ljava/util/BitSet;

    move-result-object v10

    .line 19263
    iget-object v1, v0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 19264
    invoke-virtual {v10, v6}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    .line 20205
    iget-object v11, v0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 21125
    iget-boolean v11, v11, Lcrittercism/android/er;->e:Z

    .line 19266
    if-eqz v11, :cond_6

    invoke-virtual {v10, v6}, Ljava/util/BitSet;->set(I)V

    .line 19268
    :cond_6
    invoke-virtual {v1, v10}, Lcrittercism/android/ja;->a(Ljava/util/BitSet;)Lcrittercism/android/ja;

    move-result-object v11

    .line 21205
    iget-object v1, v0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 22125
    iget-boolean v1, v1, Lcrittercism/android/er;->e:Z

    .line 19270
    if-eqz v1, :cond_7

    invoke-virtual {v10, v6, v3}, Ljava/util/BitSet;->set(IZ)V

    .line 23124
    :cond_7
    iget-object v1, v11, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v1, v1

    .line 19272
    if-nez v1, :cond_8

    move-object v1, v2

    .line 24205
    :goto_3
    iget-object v3, v0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 25125
    iget-boolean v3, v3, Lcrittercism/android/er;->e:Z

    .line 23288
    if-eqz v3, :cond_9

    invoke-virtual {v10, v6}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-nez v3, :cond_9

    .line 23289
    iget-object v3, v0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    invoke-virtual {v3, v6}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v3

    .line 23290
    iget-object v11, v0, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    invoke-virtual {v3, v6}, Lcrittercism/android/iz;->a(I)Lcrittercism/android/iz;

    move-result-object v12

    invoke-static {v11, v3, v12}, Lcrittercism/android/ep;->a(Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/iz;)Lcrittercism/android/ff;

    move-result-object v3

    .line 25311
    :goto_4
    iget-object v11, v0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 26205
    iget-object v12, v0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 27125
    iget-boolean v12, v12, Lcrittercism/android/er;->e:Z

    .line 25311
    invoke-virtual {v11, v6, v12, v10}, Lcrittercism/android/ja;->a(IZLjava/util/BitSet;)Lcrittercism/android/ja;

    move-result-object v10

    .line 25313
    invoke-virtual {v0, v10}, Lcrittercism/android/ep;->a(Lcrittercism/android/ja;)Lcrittercism/android/ep;

    move-result-object v0

    goto :goto_2

    .line 19274
    :cond_8
    new-instance v1, Lcrittercism/android/eu;

    iget-object v3, v0, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    invoke-direct {v1, v3, v11}, Lcrittercism/android/eu;-><init>(Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    goto :goto_3

    :cond_9
    move-object v3, v2

    .line 23292
    goto :goto_4

    .line 578
    :cond_a
    iput-object v8, p0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    .line 580
    :cond_b
    return-void
.end method

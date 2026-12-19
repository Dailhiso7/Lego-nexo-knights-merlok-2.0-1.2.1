.class public final Lcrittercism/android/fe;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcrittercism/android/fe$a;
    }
.end annotation


# instance fields
.field public final a:Lcrittercism/android/jd;

.field public final b:I

.field public final c:Lcrittercism/android/ei;

.field public final d:Lcrittercism/android/fa;

.field final e:I

.field public f:[I

.field final g:I

.field h:Z

.field private final i:Lcrittercism/android/eh;

.field private final j:Lcrittercism/android/iw;

.field private final k:Lcrittercism/android/fe$a;


# direct methods
.method public constructor <init>(Lcrittercism/android/jd;ILcrittercism/android/eh;)V
    .locals 5

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p3, p0, Lcrittercism/android/fe;->i:Lcrittercism/android/eh;

    .line 123
    iput-object p1, p0, Lcrittercism/android/fe;->a:Lcrittercism/android/jd;

    .line 124
    iput v2, p0, Lcrittercism/android/fe;->b:I

    .line 125
    iput-object v3, p0, Lcrittercism/android/fe;->j:Lcrittercism/android/iw;

    .line 126
    new-instance v1, Lcrittercism/android/ei;

    invoke-direct {v1, p1}, Lcrittercism/android/ei;-><init>(Lcrittercism/android/jd;)V

    iput-object v1, p0, Lcrittercism/android/fe;->c:Lcrittercism/android/ei;

    .line 127
    iput p2, p0, Lcrittercism/android/fe;->g:I

    .line 128
    iput-object v3, p0, Lcrittercism/android/fe;->f:[I

    .line 1181
    new-array v1, v2, [Z

    aput-boolean v2, v1, v0

    .line 2073
    iget-object v2, p1, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 1182
    invoke-virtual {v2}, Lcrittercism/android/iq;->b()I

    move-result v2

    .line 3073
    iget-object v3, p1, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 1189
    new-instance v4, Lcrittercism/android/fe$1;

    invoke-direct {v4, v1, v2, p2}, Lcrittercism/android/fe$1;-><init>([ZII)V

    invoke-virtual {v3, v4}, Lcrittercism/android/iq;->a(Lcrittercism/android/it$b;)V

    .line 1203
    aget-boolean v1, v1, v0

    .line 129
    iput-boolean v1, p0, Lcrittercism/android/fe;->h:Z

    .line 4073
    iget-object v1, p1, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 4124
    iget-object v2, v1, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v2, v2

    .line 140
    mul-int/lit8 v3, v2, 0x3

    invoke-virtual {v1}, Lcrittercism/android/iq;->c()I

    move-result v4

    add-int/2addr v3, v4

    .line 156
    invoke-virtual {v1}, Lcrittercism/android/iq;->b()I

    move-result v1

    iget-boolean v4, p0, Lcrittercism/android/fe;->h:Z

    if-eqz v4, :cond_0

    :goto_0
    add-int/2addr v0, v1

    iput v0, p0, Lcrittercism/android/fe;->e:I

    .line 159
    new-instance v0, Lcrittercism/android/fa;

    mul-int/lit8 v1, v2, 0x3

    iget v2, p0, Lcrittercism/android/fe;->e:I

    invoke-direct {v0, p3, v3, v1, v2}, Lcrittercism/android/fa;-><init>(Lcrittercism/android/eh;III)V

    iput-object v0, p0, Lcrittercism/android/fe;->d:Lcrittercism/android/fa;

    .line 165
    new-instance v0, Lcrittercism/android/fe$a;

    iget-object v1, p0, Lcrittercism/android/fe;->d:Lcrittercism/android/fa;

    invoke-direct {v0, p0, v1}, Lcrittercism/android/fe$a;-><init>(Lcrittercism/android/fe;Lcrittercism/android/fa;)V

    iput-object v0, p0, Lcrittercism/android/fe;->k:Lcrittercism/android/fe$a;

    .line 167
    return-void

    .line 156
    :cond_0
    iget v0, p0, Lcrittercism/android/fe;->g:I

    goto :goto_0
.end method

.method static synthetic a(Lcrittercism/android/it;)Lcrittercism/android/ja;
    .locals 1

    .prologue
    .line 49
    .line 31144
    iget-object v0, p0, Lcrittercism/android/it;->d:Lcrittercism/android/iz;

    .line 30454
    invoke-static {p0, v0}, Lcrittercism/android/fe;->a(Lcrittercism/android/it;Lcrittercism/android/iz;)Lcrittercism/android/ja;

    move-result-object v0

    .line 49
    return-object v0
.end method

.method static a(Lcrittercism/android/it;Lcrittercism/android/iz;)Lcrittercism/android/ja;
    .locals 7

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 469
    .line 24182
    iget-object v0, p0, Lcrittercism/android/it;->e:Lcrittercism/android/ja;

    .line 25125
    iget-object v1, p0, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 25371
    iget v1, v1, Lcrittercism/android/jc;->a:I

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    move v1, v3

    .line 471
    :goto_0
    if-eqz v1, :cond_0

    .line 26124
    iget-object v1, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v1, v1

    .line 471
    const/4 v4, 0x2

    if-ne v1, v4, :cond_0

    .line 26327
    iget v1, p1, Lcrittercism/android/iz;->a:I

    .line 471
    invoke-virtual {v0, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v4

    .line 27327
    iget v4, v4, Lcrittercism/android/iz;->a:I

    .line 471
    if-ne v1, v4, :cond_0

    .line 482
    invoke-virtual {v0, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v1

    invoke-virtual {v0, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    invoke-static {v1, v0}, Lcrittercism/android/ja;->a(Lcrittercism/android/iz;Lcrittercism/android/iz;)Lcrittercism/android/ja;

    move-result-object v0

    .line 485
    :cond_0
    if-nez p1, :cond_1

    .line 489
    :goto_1
    return-object v0

    :pswitch_1
    move v1, v2

    .line 25377
    goto :goto_0

    .line 29124
    :cond_1
    iget-object v1, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v4, v1

    .line 28227
    new-instance v1, Lcrittercism/android/ja;

    add-int/lit8 v2, v4, 0x1

    invoke-direct {v1, v2}, Lcrittercism/android/ja;-><init>(I)V

    move v2, v3

    .line 28229
    :goto_2
    if-ge v2, v4, :cond_2

    .line 28230
    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v0, v2}, Lcrittercism/android/ja;->d(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lcrittercism/android/ja;->a(ILjava/lang/Object;)V

    .line 28229
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 28233
    :cond_2
    invoke-virtual {v1, v3, p1}, Lcrittercism/android/ja;->a(ILjava/lang/Object;)V

    .line 28234
    invoke-virtual {v0}, Lcrittercism/android/ja;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 30049
    iput-boolean v3, v1, Lcrittercism/android/kz;->L:Z

    :cond_3
    move-object v0, v1

    .line 489
    goto :goto_1

    .line 25371
    nop

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public final a()V
    .locals 11

    .prologue
    const/4 v3, 0x0

    .line 226
    iget-object v0, p0, Lcrittercism/android/fe;->a:Lcrittercism/android/jd;

    .line 5073
    iget-object v4, v0, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 227
    iget-object v5, p0, Lcrittercism/android/fe;->f:[I

    .line 228
    array-length v6, v5

    move v2, v3

    .line 231
    :goto_0
    if-ge v2, v6, :cond_7

    .line 232
    add-int/lit8 v0, v2, 0x1

    .line 233
    array-length v1, v5

    if-ne v0, v1, :cond_1

    const/4 v0, -0x1

    .line 234
    :goto_1
    aget v1, v5, v2

    invoke-virtual {v4, v1}, Lcrittercism/android/iq;->b(I)Lcrittercism/android/ip;

    move-result-object v7

    .line 5248
    iget-object v1, p0, Lcrittercism/android/fe;->c:Lcrittercism/android/ei;

    .line 6067
    iget-object v1, v1, Lcrittercism/android/ei;->a:[Lcrittercism/android/em;

    .line 6143
    iget v8, v7, Lcrittercism/android/ip;->a:I

    .line 6067
    aget-object v8, v1, v8

    .line 5249
    iget-object v1, p0, Lcrittercism/android/fe;->d:Lcrittercism/android/fa;

    invoke-virtual {v1, v8}, Lcrittercism/android/fa;->a(Lcrittercism/android/ep;)V

    .line 5252
    iget-object v1, p0, Lcrittercism/android/fe;->j:Lcrittercism/android/iw;

    if-eqz v1, :cond_0

    .line 5253
    iget-object v9, p0, Lcrittercism/android/fe;->j:Lcrittercism/android/iw;

    .line 7143
    iget v1, v7, Lcrittercism/android/ip;->a:I

    .line 8143
    invoke-virtual {v9, v1}, Lcrittercism/android/iw;->a(I)Lcrittercism/android/jb;

    move-result-object v1

    .line 8145
    if-eqz v1, :cond_2

    .line 5254
    :goto_2
    iget-object v9, p0, Lcrittercism/android/fe;->d:Lcrittercism/android/fa;

    new-instance v10, Lcrittercism/android/ey;

    .line 8185
    iget-object v8, v8, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 5254
    invoke-direct {v10, v8, v1}, Lcrittercism/android/ey;-><init>(Lcrittercism/android/jf;Lcrittercism/android/jb;)V

    invoke-virtual {v9, v10}, Lcrittercism/android/fa;->a(Lcrittercism/android/ep;)V

    .line 5262
    :cond_0
    iget-object v1, p0, Lcrittercism/android/fe;->k:Lcrittercism/android/fe$a;

    iget-object v8, p0, Lcrittercism/android/fe;->c:Lcrittercism/android/ei;

    invoke-virtual {v8, v7}, Lcrittercism/android/ei;->a(Lcrittercism/android/ip;)Lcrittercism/android/em;

    move-result-object v8

    .line 8525
    iput-object v7, v1, Lcrittercism/android/fe$a;->a:Lcrittercism/android/ip;

    .line 8526
    iput-object v8, v1, Lcrittercism/android/fe$a;->b:Lcrittercism/android/em;

    .line 9152
    iget-object v1, v7, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    .line 5263
    iget-object v8, p0, Lcrittercism/android/fe;->k:Lcrittercism/android/fe$a;

    invoke-virtual {v1, v8}, Lcrittercism/android/iu;->a(Lcrittercism/android/it$b;)V

    .line 5266
    iget-object v1, p0, Lcrittercism/android/fe;->d:Lcrittercism/android/fa;

    iget-object v8, p0, Lcrittercism/android/fe;->c:Lcrittercism/android/ei;

    invoke-virtual {v8, v7}, Lcrittercism/android/ei;->b(Lcrittercism/android/ip;)Lcrittercism/android/em;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcrittercism/android/fa;->a(Lcrittercism/android/ep;)V

    .line 9171
    iget v8, v7, Lcrittercism/android/ip;->d:I

    .line 9211
    iget-object v1, v7, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    invoke-virtual {v1}, Lcrittercism/android/iu;->b()Lcrittercism/android/it;

    move-result-object v9

    .line 5278
    if-ltz v8, :cond_5

    if-eq v8, v0, :cond_5

    .line 10125
    iget-object v1, v9, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 10350
    iget v1, v1, Lcrittercism/android/jc;->c:I

    .line 5284
    const/4 v10, 0x4

    if-ne v1, v10, :cond_6

    .line 11181
    iget-object v1, v7, Lcrittercism/android/ip;->c:Lcrittercism/android/kv;

    .line 12162
    iget v1, v1, Lcrittercism/android/kv;->b:I

    .line 11181
    const/4 v10, 0x2

    if-eq v1, v10, :cond_3

    .line 11182
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "block doesn\'t have exactly two successors"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 233
    :cond_1
    aget v0, v5, v0

    goto :goto_1

    .line 8145
    :cond_2
    iget-object v1, v9, Lcrittercism/android/iw;->a:Lcrittercism/android/jb;

    goto :goto_2

    .line 11186
    :cond_3
    iget-object v1, v7, Lcrittercism/android/ip;->c:Lcrittercism/android/kv;

    invoke-virtual {v1, v3}, Lcrittercism/android/kv;->a(I)I

    move-result v1

    .line 11187
    iget v10, v7, Lcrittercism/android/ip;->d:I

    if-ne v1, v10, :cond_4

    .line 11188
    iget-object v1, v7, Lcrittercism/android/ip;->c:Lcrittercism/android/kv;

    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Lcrittercism/android/kv;->a(I)I

    move-result v1

    .line 5284
    :cond_4
    if-ne v1, v0, :cond_6

    .line 5293
    iget-object v0, p0, Lcrittercism/android/fe;->d:Lcrittercism/android/fa;

    iget-object v1, p0, Lcrittercism/android/fe;->c:Lcrittercism/android/ei;

    .line 13077
    iget-object v1, v1, Lcrittercism/android/ei;->a:[Lcrittercism/android/em;

    aget-object v1, v1, v8

    .line 13079
    iget-object v7, v0, Lcrittercism/android/fa;->a:Lcrittercism/android/fb;

    .line 13271
    iget-object v0, v7, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 13272
    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v8, v0, -0x1

    .line 13276
    :try_start_0
    iget-object v0, v7, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/fh;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_1

    .line 13289
    iget-object v7, v7, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcrittercism/android/fh;->a(Lcrittercism/android/em;)Lcrittercism/android/fh;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 231
    :cond_5
    :goto_3
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_0

    .line 13279
    :catch_0
    move-exception v0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "too few instructions"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 13282
    :catch_1
    move-exception v0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "non-reversible instruction"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5299
    :cond_6
    new-instance v0, Lcrittercism/android/fh;

    sget-object v1, Lcrittercism/android/es;->P:Lcrittercism/android/er;

    .line 14134
    iget-object v7, v9, Lcrittercism/android/it;->c:Lcrittercism/android/jf;

    .line 5299
    sget-object v9, Lcrittercism/android/ja;->a:Lcrittercism/android/ja;

    iget-object v10, p0, Lcrittercism/android/fe;->c:Lcrittercism/android/ei;

    .line 15077
    iget-object v10, v10, Lcrittercism/android/ei;->a:[Lcrittercism/android/em;

    aget-object v8, v10, v8

    .line 5299
    invoke-direct {v0, v1, v7, v9, v8}, Lcrittercism/android/fh;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/em;)V

    .line 5303
    iget-object v1, p0, Lcrittercism/android/fe;->d:Lcrittercism/android/fa;

    invoke-virtual {v1, v0}, Lcrittercism/android/fa;->a(Lcrittercism/android/ep;)V

    goto :goto_3

    .line 236
    :cond_7
    return-void
.end method

.method public final b()V
    .locals 21

    .prologue
    .line 312
    move-object/from16 v0, p0

    iget-object v1, v0, Lcrittercism/android/fe;->a:Lcrittercism/android/jd;

    .line 16073
    iget-object v6, v1, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 16124
    iget-object v1, v6, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v7, v1

    .line 314
    invoke-virtual {v6}, Lcrittercism/android/iq;->d()I

    move-result v1

    .line 315
    invoke-static {v1}, Lcrittercism/android/km;->a(I)[I

    move-result-object v8

    .line 316
    invoke-static {v1}, Lcrittercism/android/km;->a(I)[I

    move-result-object v9

    .line 318
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v7, :cond_0

    .line 319
    invoke-virtual {v6, v1}, Lcrittercism/android/iq;->a(I)Lcrittercism/android/ip;

    move-result-object v2

    .line 16143
    iget v2, v2, Lcrittercism/android/ip;->a:I

    .line 320
    invoke-static {v8, v2}, Lcrittercism/android/km;->b([II)V

    .line 318
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 323
    :cond_0
    new-array v10, v7, [I

    .line 324
    const/4 v3, 0x0

    .line 336
    move-object/from16 v0, p0

    iget-object v1, v0, Lcrittercism/android/fe;->a:Lcrittercism/android/jd;

    .line 17083
    iget v1, v1, Lcrittercism/android/jd;->b:I

    .line 337
    :goto_1
    const/4 v2, -0x1

    if-eq v1, v2, :cond_11

    .line 352
    :goto_2
    move-object/from16 v0, p0

    iget-object v11, v0, Lcrittercism/android/fe;->a:Lcrittercism/android/jd;

    .line 17094
    iget-object v2, v11, Lcrittercism/android/jd;->d:Lcrittercism/android/kv;

    if-nez v2, :cond_8

    .line 17152
    iget-object v2, v11, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    invoke-virtual {v2}, Lcrittercism/android/iq;->d()I

    move-result v12

    .line 17153
    new-array v13, v12, [Lcrittercism/android/kv;

    .line 17154
    new-instance v14, Lcrittercism/android/kv;

    const/16 v2, 0xa

    invoke-direct {v14, v2}, Lcrittercism/android/kv;-><init>(I)V

    .line 17155
    iget-object v2, v11, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 18124
    iget-object v2, v2, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v15, v2

    .line 17161
    const/4 v2, 0x0

    move v5, v2

    :goto_3
    if-ge v5, v15, :cond_4

    .line 17162
    iget-object v2, v11, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    invoke-virtual {v2, v5}, Lcrittercism/android/iq;->a(I)Lcrittercism/android/ip;

    move-result-object v2

    .line 18143
    iget v0, v2, Lcrittercism/android/ip;->a:I

    move/from16 v16, v0

    .line 18161
    iget-object v0, v2, Lcrittercism/android/ip;->c:Lcrittercism/android/kv;

    move-object/from16 v17, v0

    .line 18162
    move-object/from16 v0, v17

    iget v0, v0, Lcrittercism/android/kv;->b:I

    move/from16 v18, v0

    .line 17166
    if-nez v18, :cond_2

    .line 17168
    move/from16 v0, v16

    invoke-virtual {v14, v0}, Lcrittercism/android/kv;->b(I)V

    .line 17161
    :cond_1
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_3

    .line 17170
    :cond_2
    const/4 v2, 0x0

    move v4, v2

    :goto_4
    move/from16 v0, v18

    if-ge v4, v0, :cond_1

    .line 17171
    move-object/from16 v0, v17

    invoke-virtual {v0, v4}, Lcrittercism/android/kv;->a(I)I

    move-result v19

    .line 17172
    aget-object v2, v13, v19

    .line 17173
    if-nez v2, :cond_3

    .line 17174
    new-instance v2, Lcrittercism/android/kv;

    const/16 v20, 0xa

    move/from16 v0, v20

    invoke-direct {v2, v0}, Lcrittercism/android/kv;-><init>(I)V

    .line 17175
    aput-object v2, v13, v19

    .line 17177
    :cond_3
    move/from16 v0, v16

    invoke-virtual {v2, v0}, Lcrittercism/android/kv;->b(I)V

    .line 17170
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_4

    .line 17183
    :cond_4
    const/4 v2, 0x0

    :goto_5
    if-ge v2, v12, :cond_6

    .line 17184
    aget-object v4, v13, v2

    .line 17185
    if-eqz v4, :cond_5

    .line 17186
    invoke-virtual {v4}, Lcrittercism/android/kv;->a()V

    .line 19049
    const/4 v5, 0x0

    iput-boolean v5, v4, Lcrittercism/android/kz;->L:Z

    .line 17183
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 17191
    :cond_6
    invoke-virtual {v14}, Lcrittercism/android/kv;->a()V

    .line 20049
    const/4 v2, 0x0

    iput-boolean v2, v14, Lcrittercism/android/kz;->L:Z

    .line 17200
    iget v2, v11, Lcrittercism/android/jd;->b:I

    aget-object v2, v13, v2

    if-nez v2, :cond_7

    .line 17201
    iget v2, v11, Lcrittercism/android/jd;->b:I

    sget-object v4, Lcrittercism/android/kv;->a:Lcrittercism/android/kv;

    aput-object v4, v13, v2

    .line 17204
    :cond_7
    iput-object v13, v11, Lcrittercism/android/jd;->c:[Lcrittercism/android/kv;

    .line 17205
    iput-object v14, v11, Lcrittercism/android/jd;->d:Lcrittercism/android/kv;

    .line 17098
    :cond_8
    iget-object v2, v11, Lcrittercism/android/jd;->c:[Lcrittercism/android/kv;

    aget-object v5, v2, v1

    .line 17100
    if-nez v5, :cond_9

    .line 17101
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "no such block: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 20162
    :cond_9
    iget v11, v5, Lcrittercism/android/kv;->b:I

    .line 355
    const/4 v2, 0x0

    move v4, v2

    :goto_6
    if-ge v4, v11, :cond_13

    .line 356
    invoke-virtual {v5, v4}, Lcrittercism/android/kv;->a(I)I

    move-result v2

    .line 358
    invoke-static {v9, v2}, Lcrittercism/android/km;->a([II)Z

    move-result v12

    if-nez v12, :cond_13

    .line 366
    invoke-static {v8, v2}, Lcrittercism/android/km;->a([II)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 371
    invoke-virtual {v6, v2}, Lcrittercism/android/iq;->b(I)Lcrittercism/android/ip;

    move-result-object v12

    .line 20171
    iget v12, v12, Lcrittercism/android/ip;->d:I

    .line 372
    if-ne v12, v1, :cond_a

    .line 375
    invoke-static {v9, v2}, Lcrittercism/android/km;->b([II)V

    move v1, v2

    .line 376
    goto/16 :goto_2

    .line 355
    :cond_a
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_6

    .line 20236
    :pswitch_0
    const/4 v2, 0x0

    .line 398
    :goto_7
    if-eqz v2, :cond_10

    .line 23143
    iget v2, v2, Lcrittercism/android/ip;->a:I

    .line 23171
    iget v3, v4, Lcrittercism/android/ip;->d:I

    .line 405
    invoke-static {v8, v2}, Lcrittercism/android/km;->a([II)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 389
    :goto_8
    const/4 v3, -0x1

    if-eq v2, v3, :cond_10

    .line 390
    invoke-static {v8, v2}, Lcrittercism/android/km;->c([II)V

    .line 391
    invoke-static {v9, v2}, Lcrittercism/android/km;->c([II)V

    .line 392
    aput v2, v10, v1

    .line 393
    add-int/lit8 v1, v1, 0x1

    .line 395
    invoke-virtual {v6, v2}, Lcrittercism/android/iq;->b(I)Lcrittercism/android/ip;

    move-result-object v4

    .line 21171
    iget v2, v4, Lcrittercism/android/ip;->d:I

    .line 22161
    iget-object v3, v4, Lcrittercism/android/ip;->c:Lcrittercism/android/kv;

    .line 22162
    iget v5, v3, Lcrittercism/android/kv;->b:I

    .line 20234
    packed-switch v5, :pswitch_data_0

    .line 20243
    const/4 v5, -0x1

    if-eq v2, v5, :cond_b

    .line 20244
    invoke-virtual {v6, v2}, Lcrittercism/android/iq;->b(I)Lcrittercism/android/ip;

    move-result-object v2

    goto :goto_7

    .line 20239
    :pswitch_1
    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Lcrittercism/android/kv;->a(I)I

    move-result v2

    invoke-virtual {v6, v2}, Lcrittercism/android/iq;->b(I)Lcrittercism/android/ip;

    move-result-object v2

    goto :goto_7

    .line 20246
    :cond_b
    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Lcrittercism/android/kv;->a(I)I

    move-result v2

    invoke-virtual {v6, v2}, Lcrittercism/android/iq;->b(I)Lcrittercism/android/ip;

    move-result-object v2

    goto :goto_7

    .line 411
    :cond_c
    if-eq v3, v2, :cond_d

    if-ltz v3, :cond_d

    invoke-static {v8, v3}, Lcrittercism/android/km;->a([II)Z

    move-result v2

    if-eqz v2, :cond_d

    move v2, v3

    .line 416
    goto :goto_8

    .line 24161
    :cond_d
    iget-object v5, v4, Lcrittercism/android/ip;->c:Lcrittercism/android/kv;

    .line 24162
    iget v11, v5, Lcrittercism/android/kv;->b:I

    .line 424
    const/4 v4, -0x1

    .line 425
    const/4 v2, 0x0

    :goto_9
    if-ge v2, v11, :cond_f

    .line 426
    invoke-virtual {v5, v2}, Lcrittercism/android/kv;->a(I)I

    move-result v3

    .line 427
    invoke-static {v8, v3}, Lcrittercism/android/km;->a([II)Z

    move-result v12

    if-eqz v12, :cond_e

    move v2, v3

    .line 429
    goto :goto_8

    .line 425
    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_f
    move v2, v4

    .line 433
    goto :goto_8

    .line 338
    :cond_10
    invoke-static {v8}, Lcrittercism/android/km;->a([I)I

    move-result v2

    move v3, v1

    move v1, v2

    goto/16 :goto_1

    .line 436
    :cond_11
    if-eq v3, v7, :cond_12

    .line 438
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "shouldn\'t happen"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 441
    :cond_12
    move-object/from16 v0, p0

    iput-object v10, v0, Lcrittercism/android/fe;->f:[I

    .line 442
    return-void

    :cond_13
    move v2, v1

    move v1, v3

    goto :goto_8

    .line 20234
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.class public final Lcrittercism/android/gr;
.super Lcrittercism/android/hs;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Ljava/util/HashMap;

.field public final c:Ljava/util/ArrayList;

.field public final d:Ljava/util/ArrayList;

.field public final e:Ljava/util/ArrayList;

.field public f:Lcrittercism/android/jk;

.field private final h:Lcrittercism/android/ke;

.field private i:[B


# direct methods
.method public constructor <init>(Lcrittercism/android/ke;)V
    .locals 3

    .prologue
    const/16 v2, 0x14

    .line 76
    const/4 v0, 0x1

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcrittercism/android/hs;-><init>(II)V

    .line 78
    if-nez p1, :cond_0

    .line 79
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "thisClass == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 82
    :cond_0
    iput-object p1, p0, Lcrittercism/android/gr;->h:Lcrittercism/android/ke;

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    .line 84
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x28

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcrittercism/android/gr;->b:Ljava/util/HashMap;

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcrittercism/android/gr;->c:Ljava/util/ArrayList;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcrittercism/android/gr;->d:Ljava/util/ArrayList;

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcrittercism/android/gr;->e:Ljava/util/ArrayList;

    .line 88
    const/4 v0, 0x0

    iput-object v0, p0, Lcrittercism/android/gr;->f:Lcrittercism/android/jk;

    .line 89
    return-void
.end method

.method private static a(Lcrittercism/android/gx;Lcrittercism/android/kl;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 394
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 397
    if-nez v3, :cond_1

    .line 408
    :cond_0
    return-void

    .line 401
    :cond_1
    invoke-interface {p1}, Lcrittercism/android/kl;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 402
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    :cond_2
    move v1, v0

    move v2, v0

    .line 405
    :goto_0
    if-ge v1, v3, :cond_0

    .line 406
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ha;

    invoke-virtual {v0, p0, p1, v2, v1}, Lcrittercism/android/ha;->a(Lcrittercism/android/gx;Lcrittercism/android/kl;II)I

    move-result v2

    .line 405
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method private static a(Lcrittercism/android/kl;Ljava/lang/String;I)V
    .locals 5

    .prologue
    .line 374
    invoke-interface {p0}, Lcrittercism/android/kl;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 375
    const-string v0, "  %-21s %08x"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_size:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcrittercism/android/kl;->a(Ljava/lang/String;)V

    .line 379
    :cond_0
    invoke-interface {p0, p2}, Lcrittercism/android/kl;->e(I)I

    .line 380
    return-void
.end method

.method private b(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 4

    .prologue
    .line 341
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v0

    .line 343
    if-eqz v0, :cond_0

    .line 344
    const/4 v1, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/gr;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " class data for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcrittercism/android/gr;->h:Lcrittercism/android/ke;

    invoke-virtual {v3}, Lcrittercism/android/ke;->a_()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v1, v2}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 348
    :cond_0
    const-string v1, "static_fields"

    iget-object v2, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {p2, v1, v2}, Lcrittercism/android/gr;->a(Lcrittercism/android/kl;Ljava/lang/String;I)V

    .line 349
    const-string v1, "instance_fields"

    iget-object v2, p0, Lcrittercism/android/gr;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {p2, v1, v2}, Lcrittercism/android/gr;->a(Lcrittercism/android/kl;Ljava/lang/String;I)V

    .line 350
    const-string v1, "direct_methods"

    iget-object v2, p0, Lcrittercism/android/gr;->d:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {p2, v1, v2}, Lcrittercism/android/gr;->a(Lcrittercism/android/kl;Ljava/lang/String;I)V

    .line 351
    const-string v1, "virtual_methods"

    iget-object v2, p0, Lcrittercism/android/gr;->e:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {p2, v1, v2}, Lcrittercism/android/gr;->a(Lcrittercism/android/kl;Ljava/lang/String;I)V

    .line 353
    const-string v1, "static_fields"

    iget-object v2, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    invoke-static {p1, p2, v1, v2}, Lcrittercism/android/gr;->a(Lcrittercism/android/gx;Lcrittercism/android/kl;Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 354
    const-string v1, "instance_fields"

    iget-object v2, p0, Lcrittercism/android/gr;->c:Ljava/util/ArrayList;

    invoke-static {p1, p2, v1, v2}, Lcrittercism/android/gr;->a(Lcrittercism/android/gx;Lcrittercism/android/kl;Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 355
    const-string v1, "direct_methods"

    iget-object v2, p0, Lcrittercism/android/gr;->d:Ljava/util/ArrayList;

    invoke-static {p1, p2, v1, v2}, Lcrittercism/android/gr;->a(Lcrittercism/android/gx;Lcrittercism/android/kl;Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 356
    const-string v1, "virtual_methods"

    iget-object v2, p0, Lcrittercism/android/gr;->e:Ljava/util/ArrayList;

    invoke-static {p1, p2, v1, v2}, Lcrittercism/android/gr;->a(Lcrittercism/android/gx;Lcrittercism/android/kl;Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 358
    if-eqz v0, :cond_1

    .line 359
    invoke-interface {p2}, Lcrittercism/android/kl;->c()V

    .line 361
    :cond_1
    return-void
.end method


# virtual methods
.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 94
    sget-object v0, Lcrittercism/android/hk;->l:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 2

    .prologue
    .line 227
    iget-object v0, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 228
    invoke-virtual {p0}, Lcrittercism/android/gr;->c()Lcrittercism/android/jk;

    .line 229
    iget-object v0, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/gz;

    .line 230
    invoke-virtual {v0, p1}, Lcrittercism/android/gz;->a(Lcrittercism/android/gx;)V

    goto :goto_0

    .line 234
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gr;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 235
    iget-object v0, p0, Lcrittercism/android/gr;->c:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 236
    iget-object v0, p0, Lcrittercism/android/gr;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/gz;

    .line 237
    invoke-virtual {v0, p1}, Lcrittercism/android/gz;->a(Lcrittercism/android/gx;)V

    goto :goto_1

    .line 241
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gr;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 242
    iget-object v0, p0, Lcrittercism/android/gr;->d:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 243
    iget-object v0, p0, Lcrittercism/android/gr;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/hb;

    .line 244
    invoke-virtual {v0, p1}, Lcrittercism/android/hb;->a(Lcrittercism/android/gx;)V

    goto :goto_2

    .line 248
    :cond_2
    iget-object v0, p0, Lcrittercism/android/gr;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 249
    iget-object v0, p0, Lcrittercism/android/gr;->e:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 250
    iget-object v0, p0, Lcrittercism/android/gr;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/hb;

    .line 251
    invoke-virtual {v0, p1}, Lcrittercism/android/hb;->a(Lcrittercism/android/gx;)V

    goto :goto_3

    .line 254
    :cond_3
    return-void
.end method

.method protected final a(Lcrittercism/android/hw;I)V
    .locals 2

    .prologue
    .line 327
    new-instance v0, Lcrittercism/android/ko;

    invoke-direct {v0}, Lcrittercism/android/ko;-><init>()V

    .line 5089
    iget-object v1, p1, Lcrittercism/android/hw;->b:Lcrittercism/android/gx;

    .line 329
    invoke-direct {p0, v1, v0}, Lcrittercism/android/gr;->b(Lcrittercism/android/gx;Lcrittercism/android/kl;)V

    .line 330
    invoke-virtual {v0}, Lcrittercism/android/ko;->e()[B

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/gr;->i:[B

    .line 331
    iget-object v0, p0, Lcrittercism/android/gr;->i:[B

    array-length v0, v0

    invoke-virtual {p0, v0}, Lcrittercism/android/gr;->a(I)V

    .line 332
    return-void
.end method

.method public final a_(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 1

    .prologue
    .line 413
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v0

    .line 415
    if-eqz v0, :cond_0

    .line 421
    invoke-direct {p0, p1, p2}, Lcrittercism/android/gr;->b(Lcrittercism/android/gx;Lcrittercism/android/kl;)V

    .line 425
    :goto_0
    return-void

    .line 423
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gr;->i:[B

    invoke-interface {p2, v0}, Lcrittercism/android/kl;->a([B)V

    goto :goto_0
.end method

.method public final b()Z
    .locals 1

    .prologue
    .line 110
    iget-object v0, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gr;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gr;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gr;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final c()Lcrittercism/android/jk;
    .locals 8

    .prologue
    const/4 v3, 0x0

    .line 264
    iget-object v0, p0, Lcrittercism/android/gr;->f:Lcrittercism/android/jk;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 1280
    iget-object v0, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1287
    iget-object v0, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    move v4, v0

    .line 1288
    :goto_0
    if-lez v4, :cond_0

    .line 1289
    iget-object v0, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    add-int/lit8 v1, v4, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/gz;

    .line 1290
    iget-object v1, p0, Lcrittercism/android/gr;->b:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ji;

    .line 1291
    instance-of v1, v0, Lcrittercism/android/jx;

    if-eqz v1, :cond_2

    .line 1293
    check-cast v0, Lcrittercism/android/jx;

    invoke-virtual {v0}, Lcrittercism/android/jx;->h()J

    move-result-wide v0

    const-wide/16 v6, 0x0

    cmp-long v0, v0, v6

    if-eqz v0, :cond_3

    .line 1302
    :cond_0
    if-nez v4, :cond_4

    .line 1303
    const/4 v0, 0x0

    .line 265
    :goto_1
    iput-object v0, p0, Lcrittercism/android/gr;->f:Lcrittercism/android/jk;

    .line 268
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gr;->f:Lcrittercism/android/jk;

    return-object v0

    .line 1296
    :cond_2
    if-nez v0, :cond_0

    .line 1299
    :cond_3
    add-int/lit8 v0, v4, -0x1

    move v4, v0

    .line 1300
    goto :goto_0

    .line 1308
    :cond_4
    new-instance v5, Lcrittercism/android/jk$a;

    invoke-direct {v5, v4}, Lcrittercism/android/jk$a;-><init>(I)V

    move v2, v3

    .line 1309
    :goto_2
    if-ge v2, v4, :cond_5

    .line 1310
    iget-object v0, p0, Lcrittercism/android/gr;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/gz;

    .line 1311
    iget-object v1, p0, Lcrittercism/android/gr;->b:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcrittercism/android/ji;

    .line 1312
    if-nez v1, :cond_6

    .line 2128
    iget-object v0, v0, Lcrittercism/android/gz;->a:Lcrittercism/android/jr;

    .line 1313
    invoke-virtual {v0}, Lcrittercism/android/jr;->b()Lcrittercism/android/ki;

    move-result-object v0

    .line 3544
    iget v1, v0, Lcrittercism/android/ki;->L:I

    .line 3039
    packed-switch v1, :pswitch_data_0

    .line 3050
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "no zero for type: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcrittercism/android/ki;->a_()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3040
    :pswitch_0
    sget-object v0, Lcrittercism/android/jm;->a:Lcrittercism/android/jm;

    .line 4156
    :goto_3
    invoke-virtual {v5, v2, v0}, Lcrittercism/android/jk$a;->a(ILjava/lang/Object;)V

    .line 1309
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    .line 3041
    :pswitch_1
    sget-object v0, Lcrittercism/android/jn;->a:Lcrittercism/android/jn;

    goto :goto_3

    .line 3042
    :pswitch_2
    sget-object v0, Lcrittercism/android/jo;->a:Lcrittercism/android/jo;

    goto :goto_3

    .line 3043
    :pswitch_3
    sget-object v0, Lcrittercism/android/jp;->a:Lcrittercism/android/jp;

    goto :goto_3

    .line 3044
    :pswitch_4
    sget-object v0, Lcrittercism/android/js;->a:Lcrittercism/android/js;

    goto :goto_3

    .line 3045
    :pswitch_5
    sget-object v0, Lcrittercism/android/jt;->b:Lcrittercism/android/jt;

    goto :goto_3

    .line 3046
    :pswitch_6
    sget-object v0, Lcrittercism/android/jy;->a:Lcrittercism/android/jy;

    goto :goto_3

    .line 3047
    :pswitch_7
    sget-object v0, Lcrittercism/android/kc;->a:Lcrittercism/android/kc;

    goto :goto_3

    .line 3048
    :pswitch_8
    sget-object v0, Lcrittercism/android/ju;->a:Lcrittercism/android/ju;

    goto :goto_3

    .line 5049
    :cond_5
    iput-boolean v3, v5, Lcrittercism/android/kz;->L:Z

    .line 1319
    new-instance v0, Lcrittercism/android/jk;

    invoke-direct {v0, v5}, Lcrittercism/android/jk;-><init>(Lcrittercism/android/jk$a;)V

    goto :goto_1

    :cond_6
    move-object v0, v1

    goto :goto_3

    .line 3039
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

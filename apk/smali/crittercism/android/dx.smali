.class public final Lcrittercism/android/dx;
.super Ljava/lang/Object;


# instance fields
.field public a:Lcrittercism/android/ec;

.field final b:Ljava/util/List;

.field public c:Lcrittercism/android/jf;

.field public d:Lcrittercism/android/kh;

.field private final e:Lcrittercism/android/ee;

.field private final f:Ljava/util/List;

.field private g:Z

.field private final h:Lcrittercism/android/ed;

.field private final i:Ljava/util/List;

.field private final j:Ljava/util/List;

.field private final k:Ljava/util/List;


# direct methods
.method constructor <init>(Lcrittercism/android/ea$b;)V
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 208
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcrittercism/android/dx;->f:Ljava/util/List;

    .line 201
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcrittercism/android/dx;->b:Ljava/util/List;

    .line 202
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcrittercism/android/dx;->i:Ljava/util/List;

    .line 203
    sget-object v1, Lcrittercism/android/jf;->a:Lcrittercism/android/jf;

    iput-object v1, p0, Lcrittercism/android/dx;->c:Lcrittercism/android/jf;

    .line 204
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcrittercism/android/dx;->j:Ljava/util/List;

    .line 205
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcrittercism/android/dx;->k:Ljava/util/List;

    .line 206
    sget-object v1, Lcrittercism/android/kh;->a:Lcrittercism/android/kh;

    iput-object v1, p0, Lcrittercism/android/dx;->d:Lcrittercism/android/kh;

    .line 209
    iget-object v1, p1, Lcrittercism/android/ea$b;->a:Lcrittercism/android/ee;

    iput-object v1, p0, Lcrittercism/android/dx;->e:Lcrittercism/android/ee;

    .line 1531
    iget v1, p1, Lcrittercism/android/ea$b;->b:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_0

    move v1, v2

    .line 210
    :goto_0
    if-eqz v1, :cond_1

    .line 211
    const/4 v1, 0x0

    iput-object v1, p0, Lcrittercism/android/dx;->h:Lcrittercism/android/ed;

    .line 216
    :goto_1
    iget-object v1, p0, Lcrittercism/android/dx;->e:Lcrittercism/android/ee;

    iget-object v1, v1, Lcrittercism/android/ee;->d:Lcrittercism/android/eg;

    iget-object v1, v1, Lcrittercism/android/eg;->a:[Lcrittercism/android/ef;

    array-length v3, v1

    :goto_2
    if-ge v0, v3, :cond_2

    aget-object v4, v1, v0

    .line 217
    iget-object v5, p0, Lcrittercism/android/dx;->b:Ljava/util/List;

    invoke-static {p0, v4}, Lcrittercism/android/ed;->a(Lcrittercism/android/dx;Lcrittercism/android/ef;)Lcrittercism/android/ed;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_0
    move v1, v0

    .line 1531
    goto :goto_0

    .line 213
    :cond_1
    iget-object v1, p0, Lcrittercism/android/dx;->e:Lcrittercism/android/ee;

    iget-object v1, v1, Lcrittercism/android/ee;->a:Lcrittercism/android/ef;

    invoke-static {p0, v1}, Lcrittercism/android/ed;->a(Lcrittercism/android/dx;Lcrittercism/android/ef;)Lcrittercism/android/ed;

    move-result-object v1

    iput-object v1, p0, Lcrittercism/android/dx;->h:Lcrittercism/android/ed;

    .line 214
    iget-object v1, p0, Lcrittercism/android/dx;->b:Ljava/util/List;

    iget-object v3, p0, Lcrittercism/android/dx;->h:Lcrittercism/android/ed;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 219
    :cond_2
    new-instance v0, Lcrittercism/android/ec;

    invoke-direct {v0}, Lcrittercism/android/ec;-><init>()V

    iput-object v0, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    .line 220
    iget-object v0, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    invoke-virtual {p0, v0}, Lcrittercism/android/dx;->a(Lcrittercism/android/ec;)V

    .line 221
    iget-object v0, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    iput-boolean v2, v0, Lcrittercism/android/ec;->c:Z

    .line 222
    return-void
.end method

.method private static a(Lcrittercism/android/ed;Lcrittercism/android/ef;)Lcrittercism/android/ed;
    .locals 3

    .prologue
    .line 261
    iget-object v0, p0, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    invoke-virtual {v0, p1}, Lcrittercism/android/ef;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 262
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "requested "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " but was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 265
    :cond_0
    return-object p0
.end method

.method private static a(Lcrittercism/android/ed;[Lcrittercism/android/ed;)Lcrittercism/android/ja;
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 893
    if-eqz p0, :cond_1

    const/4 v0, 0x1

    .line 894
    :goto_0
    new-instance v2, Lcrittercism/android/ja;

    array-length v3, p1

    add-int/2addr v3, v0

    invoke-direct {v2, v3}, Lcrittercism/android/ja;-><init>(I)V

    .line 895
    if-eqz p0, :cond_0

    .line 896
    invoke-virtual {p0}, Lcrittercism/android/ed;->b()Lcrittercism/android/iz;

    move-result-object v3

    .line 17189
    invoke-virtual {v2, v1, v3}, Lcrittercism/android/ja;->a(ILjava/lang/Object;)V

    .line 898
    :cond_0
    :goto_1
    array-length v3, p1

    if-ge v1, v3, :cond_2

    .line 899
    add-int v3, v1, v0

    aget-object v4, p1, v1

    invoke-virtual {v4}, Lcrittercism/android/ed;->b()Lcrittercism/android/iz;

    move-result-object v4

    .line 18189
    invoke-virtual {v2, v3, v4}, Lcrittercism/android/ja;->a(ILjava/lang/Object;)V

    .line 898
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 893
    goto :goto_0

    .line 901
    :cond_2
    return-object v2
.end method

.method private a(Lcrittercism/android/ec;Ljava/util/List;)V
    .locals 2

    .prologue
    .line 461
    new-instance v0, Lcrittercism/android/ec;

    invoke-direct {v0}, Lcrittercism/android/ec;-><init>()V

    .line 462
    invoke-virtual {p0, v0}, Lcrittercism/android/dx;->a(Lcrittercism/android/ec;)V

    .line 463
    iget-object v1, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    iput-object v0, v1, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    .line 464
    iget-object v1, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    iput-object p1, v1, Lcrittercism/android/ec;->f:Lcrittercism/android/ec;

    .line 465
    iget-object v1, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    iput-object p2, v1, Lcrittercism/android/ec;->d:Ljava/util/List;

    .line 466
    iput-object v0, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    .line 467
    iget-object v0, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcrittercism/android/ec;->c:Z

    .line 468
    return-void
.end method


# virtual methods
.method public final a(ILcrittercism/android/ef;)Lcrittercism/android/ed;
    .locals 1

    .prologue
    .line 242
    iget-object v0, p0, Lcrittercism/android/dx;->h:Lcrittercism/android/ed;

    if-eqz v0, :cond_0

    .line 243
    add-int/lit8 p1, p1, 0x1

    .line 245
    :cond_0
    iget-object v0, p0, Lcrittercism/android/dx;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ed;

    invoke-static {v0, p2}, Lcrittercism/android/dx;->a(Lcrittercism/android/ed;Lcrittercism/android/ef;)Lcrittercism/android/ed;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/ef;)Lcrittercism/android/ed;
    .locals 2

    .prologue
    .line 229
    iget-boolean v0, p0, Lcrittercism/android/dx;->g:Z

    if-eqz v0, :cond_0

    .line 230
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot allocate locals after adding instructions"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 232
    :cond_0
    invoke-static {p0, p1}, Lcrittercism/android/ed;->a(Lcrittercism/android/dx;Lcrittercism/android/ef;)Lcrittercism/android/ed;

    move-result-object v0

    .line 233
    iget-object v1, p0, Lcrittercism/android/dx;->i:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 234
    return-object v0
.end method

.method final a()V
    .locals 11

    .prologue
    const/4 v7, 0x0

    .line 280
    iget-boolean v0, p0, Lcrittercism/android/dx;->g:Z

    if-eqz v0, :cond_0

    .line 281
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 283
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcrittercism/android/dx;->g:Z

    .line 286
    iget-object v0, p0, Lcrittercism/android/dx;->i:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v6, v7

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ed;

    .line 287
    invoke-virtual {v0, v6}, Lcrittercism/android/ed;->a(I)I

    move-result v0

    add-int/2addr v0, v6

    move v6, v0

    goto :goto_0

    .line 290
    :cond_1
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 291
    iget-object v0, p0, Lcrittercism/android/dx;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move v1, v6

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcrittercism/android/ed;

    .line 292
    sub-int v0, v1, v6

    invoke-static {v0}, Lcrittercism/android/jt;->a(I)Lcrittercism/android/jt;

    move-result-object v5

    .line 293
    invoke-virtual {v3, v1}, Lcrittercism/android/ed;->a(I)I

    move-result v0

    add-int v8, v1, v0

    .line 294
    new-instance v0, Lcrittercism/android/ix;

    iget-object v1, v3, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v1, v1, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    invoke-static {v1}, Lcrittercism/android/je;->a(Lcrittercism/android/kj;)Lcrittercism/android/jc;

    move-result-object v1

    iget-object v2, p0, Lcrittercism/android/dx;->c:Lcrittercism/android/jf;

    invoke-virtual {v3}, Lcrittercism/android/ed;->b()Lcrittercism/android/iz;

    move-result-object v3

    sget-object v4, Lcrittercism/android/ja;->a:Lcrittercism/android/ja;

    invoke-direct/range {v0 .. v5}, Lcrittercism/android/ix;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/ja;Lcrittercism/android/ji;)V

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v8

    .line 296
    goto :goto_1

    .line 297
    :cond_2
    iget-object v0, p0, Lcrittercism/android/dx;->f:Ljava/util/List;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ec;

    iget-object v0, v0, Lcrittercism/android/ec;->a:Ljava/util/List;

    invoke-interface {v0, v7, v9}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 298
    return-void
.end method

.method public final a(Lcrittercism/android/ec;)V
    .locals 2

    .prologue
    .line 318
    iget-object v0, p1, Lcrittercism/android/ec;->b:Lcrittercism/android/dx;

    if-ne v0, p0, :cond_0

    .line 326
    :goto_0
    return-void

    .line 321
    :cond_0
    iget-object v0, p1, Lcrittercism/android/ec;->b:Lcrittercism/android/dx;

    if-eqz v0, :cond_1

    .line 322
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Cannot adopt label; it belongs to another Code"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 324
    :cond_1
    iput-object p0, p1, Lcrittercism/android/ec;->b:Lcrittercism/android/dx;

    .line 325
    iget-object v0, p0, Lcrittercism/android/dx;->f:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public final a(Lcrittercism/android/ed;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 826
    iget-object v0, p1, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v1, p0, Lcrittercism/android/dx;->e:Lcrittercism/android/ee;

    iget-object v1, v1, Lcrittercism/android/ee;->b:Lcrittercism/android/ef;

    invoke-virtual {v0, v1}, Lcrittercism/android/ef;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 828
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "declared "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcrittercism/android/dx;->e:Lcrittercism/android/ee;

    iget-object v2, v2, Lcrittercism/android/ee;->b:Lcrittercism/android/ef;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " but returned "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 831
    :cond_0
    new-instance v0, Lcrittercism/android/iy;

    iget-object v1, p1, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v1, v1, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    invoke-static {v1}, Lcrittercism/android/je;->e(Lcrittercism/android/kj;)Lcrittercism/android/jc;

    move-result-object v1

    iget-object v2, p0, Lcrittercism/android/dx;->c:Lcrittercism/android/jf;

    invoke-virtual {p1}, Lcrittercism/android/ed;->b()Lcrittercism/android/iz;

    move-result-object v3

    invoke-static {v3}, Lcrittercism/android/ja;->a(Lcrittercism/android/iz;)Lcrittercism/android/ja;

    move-result-object v3

    invoke-direct {v0, v1, v2, v4, v3}, Lcrittercism/android/iy;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/ja;)V

    .line 11401
    invoke-virtual {p0, v0, v4}, Lcrittercism/android/dx;->a(Lcrittercism/android/it;Lcrittercism/android/ec;)V

    .line 833
    return-void
.end method

.method public final a(Lcrittercism/android/ed;Lcrittercism/android/ed;)V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 741
    .line 6068
    iget-object v0, p2, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    .line 741
    iget-object v0, v0, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    invoke-virtual {v0}, Lcrittercism/android/ki;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 742
    new-instance v0, Lcrittercism/android/jg;

    sget-object v1, Lcrittercism/android/je;->ch:Lcrittercism/android/jc;

    iget-object v2, p0, Lcrittercism/android/dx;->c:Lcrittercism/android/jf;

    invoke-virtual {p2}, Lcrittercism/android/ed;->b()Lcrittercism/android/iz;

    move-result-object v3

    invoke-static {v3}, Lcrittercism/android/ja;->a(Lcrittercism/android/iz;)Lcrittercism/android/ja;

    move-result-object v3

    iget-object v4, p0, Lcrittercism/android/dx;->d:Lcrittercism/android/kh;

    iget-object v5, p1, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v5, v5, Lcrittercism/android/ef;->n:Lcrittercism/android/ke;

    invoke-direct/range {v0 .. v5}, Lcrittercism/android/jg;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/kk;Lcrittercism/android/ji;)V

    .line 6401
    invoke-virtual {p0, v0, v6}, Lcrittercism/android/dx;->a(Lcrittercism/android/it;Lcrittercism/android/ec;)V

    .line 744
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcrittercism/android/dx;->a(Lcrittercism/android/ed;Z)V

    .line 749
    :goto_0
    return-void

    .line 746
    :cond_0
    new-instance v1, Lcrittercism/android/iy;

    iget-object v0, p2, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v0, v0, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    iget-object v2, p1, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v2, v2, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    .line 7544
    iget v3, v0, Lcrittercism/android/ki;->L:I

    .line 6753
    const/4 v4, 0x6

    if-ne v3, v4, :cond_1

    .line 8544
    iget v3, v2, Lcrittercism/android/ki;->L:I

    .line 6754
    sparse-switch v3, :sswitch_data_0

    .line 6763
    :cond_1
    invoke-static {v2, v0}, Lcrittercism/android/je;->a(Lcrittercism/android/kj;Lcrittercism/android/kj;)Lcrittercism/android/jc;

    move-result-object v0

    .line 746
    :goto_1
    iget-object v2, p0, Lcrittercism/android/dx;->c:Lcrittercism/android/jf;

    invoke-virtual {p1}, Lcrittercism/android/ed;->b()Lcrittercism/android/iz;

    move-result-object v3

    invoke-virtual {p2}, Lcrittercism/android/ed;->b()Lcrittercism/android/iz;

    move-result-object v4

    invoke-direct {v1, v0, v2, v3, v4}, Lcrittercism/android/iy;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/iz;)V

    .line 9401
    invoke-virtual {p0, v1, v6}, Lcrittercism/android/dx;->a(Lcrittercism/android/it;Lcrittercism/android/ec;)V

    goto :goto_0

    .line 6756
    :sswitch_0
    sget-object v0, Lcrittercism/android/je;->bv:Lcrittercism/android/jc;

    goto :goto_1

    .line 6758
    :sswitch_1
    sget-object v0, Lcrittercism/android/je;->bu:Lcrittercism/android/jc;

    goto :goto_1

    .line 6760
    :sswitch_2
    sget-object v0, Lcrittercism/android/je;->bt:Lcrittercism/android/jc;

    goto :goto_1

    .line 6754
    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_2
        0x3 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method

.method public final a(Lcrittercism/android/ed;Ljava/lang/Object;)V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 477
    if-nez p2, :cond_0

    sget-object v1, Lcrittercism/android/je;->r:Lcrittercism/android/jc;

    .line 3350
    :goto_0
    iget v0, v1, Lcrittercism/android/jc;->c:I

    .line 480
    if-ne v0, v6, :cond_1

    .line 481
    new-instance v0, Lcrittercism/android/ix;

    iget-object v2, p0, Lcrittercism/android/dx;->c:Lcrittercism/android/jf;

    invoke-virtual {p1}, Lcrittercism/android/ed;->b()Lcrittercism/android/iz;

    move-result-object v3

    sget-object v4, Lcrittercism/android/ja;->a:Lcrittercism/android/ja;

    invoke-static {p2}, Lcrittercism/android/dz;->a(Ljava/lang/Object;)Lcrittercism/android/kf;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcrittercism/android/ix;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/ja;Lcrittercism/android/ji;)V

    .line 3401
    invoke-virtual {p0, v0, v7}, Lcrittercism/android/dx;->a(Lcrittercism/android/it;Lcrittercism/android/ec;)V

    .line 488
    :goto_1
    return-void

    .line 477
    :cond_0
    iget-object v0, p1, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v0, v0, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    invoke-static {v0}, Lcrittercism/android/je;->d(Lcrittercism/android/kj;)Lcrittercism/android/jc;

    move-result-object v1

    goto :goto_0

    .line 484
    :cond_1
    new-instance v0, Lcrittercism/android/jg;

    iget-object v2, p0, Lcrittercism/android/dx;->c:Lcrittercism/android/jf;

    sget-object v3, Lcrittercism/android/ja;->a:Lcrittercism/android/ja;

    iget-object v4, p0, Lcrittercism/android/dx;->d:Lcrittercism/android/kh;

    invoke-static {p2}, Lcrittercism/android/dz;->a(Ljava/lang/Object;)Lcrittercism/android/kf;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcrittercism/android/jg;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/kk;Lcrittercism/android/ji;)V

    .line 4401
    invoke-virtual {p0, v0, v7}, Lcrittercism/android/dx;->a(Lcrittercism/android/it;Lcrittercism/android/ec;)V

    .line 486
    invoke-virtual {p0, p1, v6}, Lcrittercism/android/dx;->a(Lcrittercism/android/ed;Z)V

    goto :goto_1
.end method

.method public final a(Lcrittercism/android/ed;Z)V
    .locals 5

    .prologue
    .line 836
    if-eqz p2, :cond_0

    iget-object v0, p1, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v0, v0, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    invoke-static {v0}, Lcrittercism/android/je;->c(Lcrittercism/android/kj;)Lcrittercism/android/jc;

    move-result-object v0

    .line 839
    :goto_0
    new-instance v1, Lcrittercism/android/iy;

    iget-object v2, p0, Lcrittercism/android/dx;->c:Lcrittercism/android/jf;

    invoke-virtual {p1}, Lcrittercism/android/ed;->b()Lcrittercism/android/iz;

    move-result-object v3

    sget-object v4, Lcrittercism/android/ja;->a:Lcrittercism/android/ja;

    invoke-direct {v1, v0, v2, v3, v4}, Lcrittercism/android/iy;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/ja;)V

    .line 12401
    const/4 v0, 0x0

    invoke-virtual {p0, v1, v0}, Lcrittercism/android/dx;->a(Lcrittercism/android/it;Lcrittercism/android/ec;)V

    .line 840
    return-void

    .line 836
    :cond_0
    iget-object v0, p1, Lcrittercism/android/ed;->a:Lcrittercism/android/ef;

    iget-object v0, v0, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    invoke-static {v0}, Lcrittercism/android/je;->b(Lcrittercism/android/kj;)Lcrittercism/android/jc;

    move-result-object v0

    goto :goto_0
.end method

.method public final varargs a(Lcrittercism/android/ee;Lcrittercism/android/ed;Lcrittercism/android/ed;[Lcrittercism/android/ed;)V
    .locals 6

    .prologue
    .line 673
    invoke-virtual {p1}, Lcrittercism/android/ee;->a()Lcrittercism/android/kg;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/je;->c(Lcrittercism/android/kg;)Lcrittercism/android/jc;

    move-result-object v1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcrittercism/android/dx;->a(Lcrittercism/android/jc;Lcrittercism/android/ee;Lcrittercism/android/ed;Lcrittercism/android/ed;[Lcrittercism/android/ed;)V

    .line 674
    return-void
.end method

.method public final a(Lcrittercism/android/it;Lcrittercism/android/ec;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 409
    iget-object v0, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    iget-boolean v0, v0, Lcrittercism/android/ec;->c:Z

    if-nez v0, :cond_1

    .line 410
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no current label"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 412
    :cond_1
    iget-object v0, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    iget-object v0, v0, Lcrittercism/android/ec;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2125
    iget-object v0, p1, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 2350
    iget v0, v0, Lcrittercism/android/jc;->c:I

    .line 414
    packed-switch v0, :pswitch_data_0

    .line 451
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 416
    :pswitch_1
    if-eqz p2, :cond_3

    .line 417
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unexpected branch: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 422
    :pswitch_2
    if-eqz p2, :cond_2

    .line 423
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unexpected branch: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 425
    :cond_2
    iput-object v2, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    .line 448
    :cond_3
    :goto_0
    return-void

    .line 429
    :pswitch_3
    if-nez p2, :cond_4

    .line 430
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "branch == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 432
    :cond_4
    iget-object v0, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    iput-object p2, v0, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    .line 433
    iput-object v2, p0, Lcrittercism/android/dx;->a:Lcrittercism/android/ec;

    goto :goto_0

    .line 437
    :pswitch_4
    if-nez p2, :cond_5

    .line 438
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "branch == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 440
    :cond_5
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcrittercism/android/dx;->a(Lcrittercism/android/ec;Ljava/util/List;)V

    goto :goto_0

    .line 444
    :pswitch_5
    if-eqz p2, :cond_6

    .line 445
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unexpected branch: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 447
    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcrittercism/android/dx;->k:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, v2, v0}, Lcrittercism/android/dx;->a(Lcrittercism/android/ec;Ljava/util/List;)V

    goto :goto_0

    .line 414
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_5
    .end packed-switch
.end method

.method public final varargs a(Lcrittercism/android/jc;Lcrittercism/android/ee;Lcrittercism/android/ed;Lcrittercism/android/ed;[Lcrittercism/android/ed;)V
    .locals 6

    .prologue
    .line 691
    new-instance v0, Lcrittercism/android/jg;

    iget-object v2, p0, Lcrittercism/android/dx;->c:Lcrittercism/android/jf;

    invoke-static {p4, p5}, Lcrittercism/android/dx;->a(Lcrittercism/android/ed;[Lcrittercism/android/ed;)Lcrittercism/android/ja;

    move-result-object v3

    iget-object v4, p0, Lcrittercism/android/dx;->d:Lcrittercism/android/kh;

    iget-object v5, p2, Lcrittercism/android/ee;->f:Lcrittercism/android/ka;

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcrittercism/android/jg;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/kk;Lcrittercism/android/ji;)V

    .line 5401
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcrittercism/android/dx;->a(Lcrittercism/android/it;Lcrittercism/android/ec;)V

    .line 693
    if-eqz p3, :cond_0

    .line 694
    const/4 v0, 0x0

    invoke-virtual {p0, p3, v0}, Lcrittercism/android/dx;->a(Lcrittercism/android/ed;Z)V

    .line 696
    :cond_0
    return-void
.end method

.method final b()I
    .locals 3

    .prologue
    .line 305
    const/4 v0, 0x0

    .line 306
    iget-object v1, p0, Lcrittercism/android/dx;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ed;

    .line 307
    invoke-virtual {v0}, Lcrittercism/android/ed;->a()I

    move-result v0

    add-int/2addr v0, v1

    move v1, v0

    goto :goto_0

    .line 309
    :cond_0
    return v1
.end method

.method public final b(Lcrittercism/android/ef;)Lcrittercism/android/ed;
    .locals 2

    .prologue
    .line 253
    iget-object v0, p0, Lcrittercism/android/dx;->h:Lcrittercism/android/ed;

    if-nez v0, :cond_0

    .line 254
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "static methods cannot access \'this\'"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 256
    :cond_0
    iget-object v0, p0, Lcrittercism/android/dx;->h:Lcrittercism/android/ed;

    invoke-static {v0, p1}, Lcrittercism/android/dx;->a(Lcrittercism/android/ed;Lcrittercism/android/ef;)Lcrittercism/android/ed;

    move-result-object v0

    return-object v0
.end method

.method public final c()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 812
    iget-object v0, p0, Lcrittercism/android/dx;->e:Lcrittercism/android/ee;

    iget-object v0, v0, Lcrittercism/android/ee;->b:Lcrittercism/android/ef;

    sget-object v1, Lcrittercism/android/ef;->i:Lcrittercism/android/ef;

    invoke-virtual {v0, v1}, Lcrittercism/android/ef;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 813
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "declared "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcrittercism/android/dx;->e:Lcrittercism/android/ee;

    iget-object v2, v2, Lcrittercism/android/ee;->b:Lcrittercism/android/ef;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " but returned void"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 816
    :cond_0
    new-instance v0, Lcrittercism/android/iy;

    sget-object v1, Lcrittercism/android/je;->bw:Lcrittercism/android/jc;

    iget-object v2, p0, Lcrittercism/android/dx;->c:Lcrittercism/android/jf;

    sget-object v3, Lcrittercism/android/ja;->a:Lcrittercism/android/ja;

    invoke-direct {v0, v1, v2, v4, v3}, Lcrittercism/android/iy;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/ja;)V

    .line 10401
    invoke-virtual {p0, v0, v4}, Lcrittercism/android/dx;->a(Lcrittercism/android/it;Lcrittercism/android/ec;)V

    .line 818
    return-void
.end method

.method final d()Lcrittercism/android/iq;
    .locals 9

    .prologue
    const/4 v5, -0x1

    const/4 v3, 0x0

    .line 863
    iget-boolean v0, p0, Lcrittercism/android/dx;->g:Z

    if-nez v0, :cond_0

    .line 864
    invoke-virtual {p0}, Lcrittercism/android/dx;->a()V

    .line 12881
    :cond_0
    iget-object v0, p0, Lcrittercism/android/dx;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v2, v3

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 12882
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ec;

    .line 12883
    invoke-virtual {v0}, Lcrittercism/android/ec;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 12884
    invoke-interface {v6}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    move v4, v3

    .line 13056
    :goto_1
    iget-object v1, v0, Lcrittercism/android/ec;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_3

    .line 13057
    :goto_2
    iget-object v1, v0, Lcrittercism/android/ec;->d:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcrittercism/android/ec;

    invoke-virtual {v1}, Lcrittercism/android/ec;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 13058
    iget-object v7, v0, Lcrittercism/android/ec;->d:Ljava/util/List;

    iget-object v1, v0, Lcrittercism/android/ec;->d:Ljava/util/List;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcrittercism/android/ec;

    iget-object v1, v1, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    invoke-interface {v7, v4, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 13056
    :cond_2
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_1

    .line 13061
    :cond_3
    :goto_3
    iget-object v1, v0, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    invoke-virtual {v1}, Lcrittercism/android/ec;->a()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 13062
    iget-object v1, v0, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    iget-object v1, v1, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    iput-object v1, v0, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    goto :goto_3

    .line 13064
    :cond_4
    :goto_4
    iget-object v1, v0, Lcrittercism/android/ec;->f:Lcrittercism/android/ec;

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcrittercism/android/ec;->f:Lcrittercism/android/ec;

    invoke-virtual {v1}, Lcrittercism/android/ec;->a()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 13065
    iget-object v1, v0, Lcrittercism/android/ec;->f:Lcrittercism/android/ec;

    iget-object v1, v1, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    iput-object v1, v0, Lcrittercism/android/ec;->f:Lcrittercism/android/ec;

    goto :goto_4

    .line 12887
    :cond_5
    add-int/lit8 v1, v2, 0x1

    iput v2, v0, Lcrittercism/android/ec;->g:I

    move v2, v1

    .line 12889
    goto :goto_0

    .line 869
    :cond_6
    new-instance v6, Lcrittercism/android/iq;

    iget-object v0, p0, Lcrittercism/android/dx;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v6, v0}, Lcrittercism/android/iq;-><init>(I)V

    move v4, v3

    .line 870
    :goto_5
    iget-object v0, p0, Lcrittercism/android/dx;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_c

    .line 871
    iget-object v0, p0, Lcrittercism/android/dx;->f:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcrittercism/android/ec;

    .line 13070
    new-instance v7, Lcrittercism/android/iu;

    iget-object v0, v1, Lcrittercism/android/ec;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v7, v0}, Lcrittercism/android/iu;-><init>(I)V

    move v2, v3

    .line 13071
    :goto_6
    iget-object v0, v1, Lcrittercism/android/ec;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_7

    .line 13072
    iget-object v0, v1, Lcrittercism/android/ec;->a:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/it;

    .line 14054
    invoke-virtual {v7, v2, v0}, Lcrittercism/android/iu;->a(ILjava/lang/Object;)V

    .line 13071
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_6

    .line 15049
    :cond_7
    iput-boolean v3, v7, Lcrittercism/android/kz;->L:Z

    .line 13077
    new-instance v2, Lcrittercism/android/kv;

    invoke-direct {v2}, Lcrittercism/android/kv;-><init>()V

    .line 13078
    iget-object v0, v1, Lcrittercism/android/ec;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ec;

    .line 13079
    iget v0, v0, Lcrittercism/android/ec;->g:I

    invoke-virtual {v2, v0}, Lcrittercism/android/kv;->b(I)V

    goto :goto_7

    .line 13081
    :cond_8
    iget-object v0, v1, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    if-eqz v0, :cond_d

    .line 13082
    iget-object v0, v1, Lcrittercism/android/ec;->e:Lcrittercism/android/ec;

    iget v0, v0, Lcrittercism/android/ec;->g:I

    .line 13083
    invoke-virtual {v2, v0}, Lcrittercism/android/kv;->b(I)V

    .line 13085
    :goto_8
    iget-object v8, v1, Lcrittercism/android/ec;->f:Lcrittercism/android/ec;

    if-eqz v8, :cond_9

    .line 13086
    iget-object v8, v1, Lcrittercism/android/ec;->f:Lcrittercism/android/ec;

    iget v8, v8, Lcrittercism/android/ec;->g:I

    invoke-virtual {v2, v8}, Lcrittercism/android/kv;->b(I)V

    .line 16049
    :cond_9
    iput-boolean v3, v2, Lcrittercism/android/kz;->L:Z

    .line 13090
    new-instance v8, Lcrittercism/android/ip;

    iget v1, v1, Lcrittercism/android/ec;->g:I

    invoke-direct {v8, v1, v7, v2, v0}, Lcrittercism/android/ip;-><init>(ILcrittercism/android/iu;Lcrittercism/android/kv;I)V

    .line 16200
    iget-object v0, v6, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    aget-object v0, v0, v4

    .line 16175
    check-cast v0, Lcrittercism/android/kw;

    .line 16177
    invoke-virtual {v6, v4, v8}, Lcrittercism/android/kx;->a(ILjava/lang/Object;)V

    .line 16179
    if-eqz v0, :cond_a

    .line 16180
    invoke-interface {v0}, Lcrittercism/android/kw;->a()I

    move-result v0

    .line 17083
    iget-object v1, v6, Lcrittercism/android/kx;->b:Lcrittercism/android/kv;

    invoke-virtual {v1, v0, v5}, Lcrittercism/android/kv;->a(II)V

    .line 16184
    :cond_a
    invoke-interface {v8}, Lcrittercism/android/kw;->a()I

    move-result v1

    .line 17093
    iget-object v0, v6, Lcrittercism/android/kx;->b:Lcrittercism/android/kv;

    .line 17162
    iget v2, v0, Lcrittercism/android/kv;->b:I

    move v0, v3

    .line 17095
    :goto_9
    sub-int v7, v1, v2

    if-gt v0, v7, :cond_b

    .line 17096
    iget-object v7, v6, Lcrittercism/android/kx;->b:Lcrittercism/android/kv;

    invoke-virtual {v7, v5}, Lcrittercism/android/kv;->b(I)V

    .line 17095
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 17099
    :cond_b
    iget-object v0, v6, Lcrittercism/android/kx;->b:Lcrittercism/android/kv;

    invoke-virtual {v0, v1, v4}, Lcrittercism/android/kv;->a(II)V

    .line 16080
    iput v5, v6, Lcrittercism/android/iq;->a:I

    .line 870
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto/16 :goto_5

    .line 873
    :cond_c
    return-object v6

    :cond_d
    move v0, v5

    goto :goto_8
.end method

.class public final Lcrittercism/android/gp;
.super Lcrittercism/android/hs;


# instance fields
.field private a:Lcrittercism/android/gn;

.field private b:Ljava/util/ArrayList;

.field private c:Ljava/util/ArrayList;

.field private d:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 59
    const/4 v0, 0x4

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcrittercism/android/hs;-><init>(II)V

    .line 61
    iput-object v2, p0, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    .line 62
    iput-object v2, p0, Lcrittercism/android/gp;->b:Ljava/util/ArrayList;

    .line 63
    iput-object v2, p0, Lcrittercism/android/gp;->c:Ljava/util/ArrayList;

    .line 64
    iput-object v2, p0, Lcrittercism/android/gp;->d:Ljava/util/ArrayList;

    .line 65
    return-void
.end method

.method private static a(Ljava/util/ArrayList;)I
    .locals 1

    .prologue
    .line 346
    if-nez p0, :cond_0

    .line 347
    const/4 v0, 0x0

    .line 350
    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_0
.end method


# virtual methods
.method public final a(Lcrittercism/android/hs;)I
    .locals 2

    .prologue
    .line 121
    invoke-virtual {p0}, Lcrittercism/android/gp;->c()Z

    move-result v0

    if-nez v0, :cond_0

    .line 122
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "uninternable instance"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 125
    :cond_0
    check-cast p1, Lcrittercism/android/gp;

    .line 127
    iget-object v0, p0, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    iget-object v1, p1, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    invoke-virtual {v0, v1}, Lcrittercism/android/gn;->c(Lcrittercism/android/hs;)I

    move-result v0

    return v0
.end method

.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 70
    sget-object v0, Lcrittercism/android/hk;->r:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 5

    .prologue
    .line 241
    .line 1278
    iget-object v0, p1, Lcrittercism/android/gx;->b:Lcrittercism/android/hr;

    .line 243
    iget-object v1, p0, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    if-eqz v1, :cond_0

    .line 244
    iget-object v1, p0, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    invoke-virtual {v0, v1}, Lcrittercism/android/hr;->b(Lcrittercism/android/hs;)Lcrittercism/android/hs;

    move-result-object v0

    check-cast v0, Lcrittercism/android/gn;

    iput-object v0, p0, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    .line 247
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gp;->b:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 248
    iget-object v0, p0, Lcrittercism/android/gp;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/hc;

    .line 2381
    iget-object v1, p1, Lcrittercism/android/gx;->i:Lcrittercism/android/he;

    .line 3278
    iget-object v3, p1, Lcrittercism/android/gx;->b:Lcrittercism/android/hr;

    .line 2080
    iget-object v4, v0, Lcrittercism/android/hc;->a:Lcrittercism/android/jr;

    invoke-virtual {v1, v4}, Lcrittercism/android/he;->a(Lcrittercism/android/jr;)Lcrittercism/android/hd;

    .line 2081
    iget-object v1, v0, Lcrittercism/android/hc;->b:Lcrittercism/android/gn;

    invoke-virtual {v3, v1}, Lcrittercism/android/hr;->b(Lcrittercism/android/hs;)Lcrittercism/android/hs;

    move-result-object v1

    check-cast v1, Lcrittercism/android/gn;

    iput-object v1, v0, Lcrittercism/android/hc;->b:Lcrittercism/android/gn;

    goto :goto_0

    .line 253
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gp;->c:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    .line 254
    iget-object v0, p0, Lcrittercism/android/gp;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ho;

    .line 4394
    iget-object v1, p1, Lcrittercism/android/gx;->j:Lcrittercism/android/hq;

    .line 5278
    iget-object v3, p1, Lcrittercism/android/gx;->b:Lcrittercism/android/hr;

    .line 4080
    iget-object v4, v0, Lcrittercism/android/ho;->a:Lcrittercism/android/ka;

    invoke-virtual {v1, v4}, Lcrittercism/android/hq;->a(Lcrittercism/android/jl;)Lcrittercism/android/hp;

    .line 4081
    iget-object v1, v0, Lcrittercism/android/ho;->b:Lcrittercism/android/gn;

    invoke-virtual {v3, v1}, Lcrittercism/android/hr;->b(Lcrittercism/android/hs;)Lcrittercism/android/hs;

    move-result-object v1

    check-cast v1, Lcrittercism/android/gn;

    iput-object v1, v0, Lcrittercism/android/ho;->b:Lcrittercism/android/gn;

    goto :goto_1

    .line 259
    :cond_2
    iget-object v0, p0, Lcrittercism/android/gp;->d:Ljava/util/ArrayList;

    if-eqz v0, :cond_3

    .line 260
    iget-object v0, p0, Lcrittercism/android/gp;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ht;

    .line 6394
    iget-object v2, p1, Lcrittercism/android/gx;->j:Lcrittercism/android/hq;

    .line 7278
    iget-object v3, p1, Lcrittercism/android/gx;->b:Lcrittercism/android/hr;

    .line 6104
    iget-object v4, v0, Lcrittercism/android/ht;->a:Lcrittercism/android/ka;

    invoke-virtual {v2, v4}, Lcrittercism/android/hq;->a(Lcrittercism/android/jl;)Lcrittercism/android/hp;

    .line 6105
    iget-object v0, v0, Lcrittercism/android/ht;->b:Lcrittercism/android/ie;

    invoke-virtual {v3, v0}, Lcrittercism/android/hr;->a(Lcrittercism/android/hs;)V

    goto :goto_2

    .line 264
    :cond_3
    return-void
.end method

.method protected final a(Lcrittercism/android/hw;I)V
    .locals 2

    .prologue
    .line 277
    iget-object v0, p0, Lcrittercism/android/gp;->b:Ljava/util/ArrayList;

    invoke-static {v0}, Lcrittercism/android/gp;->a(Ljava/util/ArrayList;)I

    move-result v0

    iget-object v1, p0, Lcrittercism/android/gp;->c:Ljava/util/ArrayList;

    invoke-static {v1}, Lcrittercism/android/gp;->a(Ljava/util/ArrayList;)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcrittercism/android/gp;->d:Ljava/util/ArrayList;

    invoke-static {v1}, Lcrittercism/android/gp;->a(Ljava/util/ArrayList;)I

    move-result v1

    add-int/2addr v0, v1

    .line 279
    mul-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0x10

    invoke-virtual {p0, v0}, Lcrittercism/android/gp;->a(I)V

    .line 280
    return-void
.end method

.method protected final a_(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 11

    .prologue
    const/4 v10, 0x0

    const/4 v9, 0x4

    .line 285
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v1

    .line 286
    iget-object v0, p0, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    invoke-static {v0}, Lcrittercism/android/hs;->b(Lcrittercism/android/hs;)I

    move-result v0

    .line 287
    iget-object v2, p0, Lcrittercism/android/gp;->b:Ljava/util/ArrayList;

    invoke-static {v2}, Lcrittercism/android/gp;->a(Ljava/util/ArrayList;)I

    move-result v2

    .line 288
    iget-object v3, p0, Lcrittercism/android/gp;->c:Ljava/util/ArrayList;

    invoke-static {v3}, Lcrittercism/android/gp;->a(Ljava/util/ArrayList;)I

    move-result v3

    .line 289
    iget-object v4, p0, Lcrittercism/android/gp;->d:Ljava/util/ArrayList;

    invoke-static {v4}, Lcrittercism/android/gp;->a(Ljava/util/ArrayList;)I

    move-result v4

    .line 291
    if-eqz v1, :cond_0

    .line 292
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/gp;->e()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " annotations directory"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v10, v5}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 293
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "  class_annotations_off: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v9, v5}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 294
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "  fields_size:           "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v9, v5}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 296
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "  methods_size:          "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v9, v5}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 298
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "  parameters_size:       "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v9, v5}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 302
    :cond_0
    invoke-interface {p2, v0}, Lcrittercism/android/kl;->d(I)V

    .line 303
    invoke-interface {p2, v2}, Lcrittercism/android/kl;->d(I)V

    .line 304
    invoke-interface {p2, v3}, Lcrittercism/android/kl;->d(I)V

    .line 305
    invoke-interface {p2, v4}, Lcrittercism/android/kl;->d(I)V

    .line 307
    if-eqz v2, :cond_3

    .line 308
    iget-object v0, p0, Lcrittercism/android/gp;->b:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 309
    if-eqz v1, :cond_1

    .line 310
    const-string v0, "  fields:"

    invoke-interface {p2, v10, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 312
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gp;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/hc;

    .line 8381
    iget-object v5, p1, Lcrittercism/android/gx;->i:Lcrittercism/android/he;

    .line 8086
    iget-object v6, v0, Lcrittercism/android/hc;->a:Lcrittercism/android/jr;

    invoke-virtual {v5, v6}, Lcrittercism/android/he;->b(Lcrittercism/android/jr;)I

    move-result v5

    .line 8087
    iget-object v6, v0, Lcrittercism/android/hc;->b:Lcrittercism/android/gn;

    invoke-virtual {v6}, Lcrittercism/android/gn;->d()I

    move-result v6

    .line 8089
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 8090
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "    "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcrittercism/android/hc;->a:Lcrittercism/android/jr;

    invoke-virtual {v0}, Lcrittercism/android/jr;->a_()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v10, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 8091
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "      field_idx:       "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v9, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 8092
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "      annotations_off: "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v9, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 8096
    :cond_2
    invoke-interface {p2, v5}, Lcrittercism/android/kl;->d(I)V

    .line 8097
    invoke-interface {p2, v6}, Lcrittercism/android/kl;->d(I)V

    goto :goto_0

    .line 317
    :cond_3
    if-eqz v3, :cond_6

    .line 318
    iget-object v0, p0, Lcrittercism/android/gp;->c:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 319
    if-eqz v1, :cond_4

    .line 320
    const-string v0, "  methods:"

    invoke-interface {p2, v10, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 322
    :cond_4
    iget-object v0, p0, Lcrittercism/android/gp;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ho;

    .line 9394
    iget-object v3, p1, Lcrittercism/android/gx;->j:Lcrittercism/android/hq;

    .line 9086
    iget-object v5, v0, Lcrittercism/android/ho;->a:Lcrittercism/android/ka;

    invoke-virtual {v3, v5}, Lcrittercism/android/hq;->b(Lcrittercism/android/jl;)I

    move-result v3

    .line 9087
    iget-object v5, v0, Lcrittercism/android/ho;->b:Lcrittercism/android/gn;

    invoke-virtual {v5}, Lcrittercism/android/gn;->d()I

    move-result v5

    .line 9089
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 9090
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "    "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcrittercism/android/ho;->a:Lcrittercism/android/ka;

    invoke-virtual {v0}, Lcrittercism/android/ka;->a_()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v10, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 9091
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "      method_idx:      "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v9, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 9092
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "      annotations_off: "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v9, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 9096
    :cond_5
    invoke-interface {p2, v3}, Lcrittercism/android/kl;->d(I)V

    .line 9097
    invoke-interface {p2, v5}, Lcrittercism/android/kl;->d(I)V

    goto :goto_1

    .line 327
    :cond_6
    if-eqz v4, :cond_9

    .line 328
    iget-object v0, p0, Lcrittercism/android/gp;->d:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 329
    if-eqz v1, :cond_7

    .line 330
    const-string v0, "  parameters:"

    invoke-interface {p2, v10, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 332
    :cond_7
    iget-object v0, p0, Lcrittercism/android/gp;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ht;

    .line 10394
    iget-object v2, p1, Lcrittercism/android/gx;->j:Lcrittercism/android/hq;

    .line 10110
    iget-object v3, v0, Lcrittercism/android/ht;->a:Lcrittercism/android/ka;

    invoke-virtual {v2, v3}, Lcrittercism/android/hq;->b(Lcrittercism/android/jl;)I

    move-result v2

    .line 10111
    iget-object v3, v0, Lcrittercism/android/ht;->b:Lcrittercism/android/ie;

    invoke-virtual {v3}, Lcrittercism/android/ie;->d()I

    move-result v3

    .line 10113
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 10114
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "    "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcrittercism/android/ht;->a:Lcrittercism/android/ka;

    invoke-virtual {v0}, Lcrittercism/android/ka;->a_()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v10, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 10115
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "      method_idx:      "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v9, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 10116
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "      annotations_off: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v9, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 10120
    :cond_8
    invoke-interface {p2, v2}, Lcrittercism/android/kl;->d(I)V

    .line 10121
    invoke-interface {p2, v3}, Lcrittercism/android/kl;->d(I)V

    goto :goto_2

    .line 336
    :cond_9
    return-void
.end method

.method public final b()Z
    .locals 1

    .prologue
    .line 80
    iget-object v0, p0, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gp;->b:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gp;->c:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gp;->d:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final c()Z
    .locals 1

    .prologue
    .line 95
    iget-object v0, p0, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gp;->b:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gp;->c:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gp;->d:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final hashCode()I
    .locals 1

    .prologue
    .line 104
    iget-object v0, p0, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    if-nez v0, :cond_0

    .line 105
    const/4 v0, 0x0

    .line 108
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcrittercism/android/gp;->a:Lcrittercism/android/gn;

    invoke-virtual {v0}, Lcrittercism/android/gn;->hashCode()I

    move-result v0

    goto :goto_0
.end method

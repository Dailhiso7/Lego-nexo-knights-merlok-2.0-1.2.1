.class public final Lcrittercism/android/gu;
.super Lcrittercism/android/hs;


# instance fields
.field private final a:Lcrittercism/android/ka;

.field private final b:Lcrittercism/android/eo;

.field private c:Lcrittercism/android/gq;

.field private final d:Z

.field private final e:Lcrittercism/android/kk;

.field private f:Lcrittercism/android/gw;


# direct methods
.method public constructor <init>(Lcrittercism/android/ka;Lcrittercism/android/eo;ZLcrittercism/android/kk;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 87
    const/4 v0, 0x4

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcrittercism/android/hs;-><init>(II)V

    .line 89
    if-nez p1, :cond_0

    .line 90
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "ref == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 93
    :cond_0
    if-nez p2, :cond_1

    .line 94
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "code == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 97
    :cond_1
    if-nez p4, :cond_2

    .line 98
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "throwsList == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 101
    :cond_2
    iput-object p1, p0, Lcrittercism/android/gu;->a:Lcrittercism/android/ka;

    .line 102
    iput-object p2, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    .line 103
    iput-boolean p3, p0, Lcrittercism/android/gu;->d:Z

    .line 104
    iput-object p4, p0, Lcrittercism/android/gu;->e:Lcrittercism/android/kk;

    .line 105
    iput-object v2, p0, Lcrittercism/android/gu;->c:Lcrittercism/android/gq;

    .line 106
    iput-object v2, p0, Lcrittercism/android/gu;->f:Lcrittercism/android/gw;

    .line 107
    return-void
.end method


# virtual methods
.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 112
    sget-object v0, Lcrittercism/android/hk;->m:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 6

    .prologue
    const/4 v0, 0x1

    .line 117
    .line 1407
    iget-object v1, p1, Lcrittercism/android/gx;->m:Lcrittercism/android/hr;

    .line 2355
    iget-object v2, p1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 120
    iget-object v3, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    .line 3136
    iget v4, v3, Lcrittercism/android/eo;->a:I

    if-eq v4, v0, :cond_2

    iget-object v3, v3, Lcrittercism/android/eo;->b:Lcrittercism/android/fb;

    .line 4094
    iget-boolean v3, v3, Lcrittercism/android/fb;->c:Z

    .line 3136
    if-eqz v3, :cond_2

    .line 120
    :goto_0
    if-nez v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    .line 4147
    iget-object v0, v0, Lcrittercism/android/eo;->b:Lcrittercism/android/fb;

    .line 5103
    iget-boolean v0, v0, Lcrittercism/android/fb;->d:Z

    .line 120
    if-eqz v0, :cond_1

    .line 121
    :cond_0
    new-instance v0, Lcrittercism/android/gw;

    iget-object v3, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    iget-boolean v4, p0, Lcrittercism/android/gu;->d:Z

    iget-object v5, p0, Lcrittercism/android/gu;->a:Lcrittercism/android/ka;

    invoke-direct {v0, v3, v4, v5}, Lcrittercism/android/gw;-><init>(Lcrittercism/android/eo;ZLcrittercism/android/ka;)V

    iput-object v0, p0, Lcrittercism/android/gu;->f:Lcrittercism/android/gw;

    .line 122
    iget-object v0, p0, Lcrittercism/android/gu;->f:Lcrittercism/android/gw;

    invoke-virtual {v1, v0}, Lcrittercism/android/hr;->a(Lcrittercism/android/hs;)V

    .line 125
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    .line 5157
    iget-object v0, v0, Lcrittercism/android/eo;->c:Lcrittercism/android/ej;

    invoke-interface {v0}, Lcrittercism/android/ej;->b()Z

    move-result v0

    .line 125
    if-eqz v0, :cond_4

    .line 126
    iget-object v0, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    .line 5166
    iget-object v0, v0, Lcrittercism/android/eo;->c:Lcrittercism/android/ej;

    invoke-interface {v0}, Lcrittercism/android/ej;->c()Ljava/util/HashSet;

    move-result-object v0

    .line 126
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ki;

    .line 127
    invoke-virtual {v2, v0}, Lcrittercism/android/ib;->a(Lcrittercism/android/ki;)Lcrittercism/android/ia;

    goto :goto_1

    .line 3136
    :cond_2
    const/4 v0, 0x0

    goto :goto_0

    .line 129
    :cond_3
    new-instance v0, Lcrittercism/android/gq;

    iget-object v1, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    invoke-direct {v0, v1}, Lcrittercism/android/gq;-><init>(Lcrittercism/android/eo;)V

    iput-object v0, p0, Lcrittercism/android/gu;->c:Lcrittercism/android/gq;

    .line 132
    :cond_4
    iget-object v0, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    .line 5176
    iget-object v0, v0, Lcrittercism/android/eo;->b:Lcrittercism/android/fb;

    .line 6153
    new-instance v1, Ljava/util/HashSet;

    const/16 v2, 0x14

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    .line 6155
    iget-object v0, v0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 6156
    invoke-static {v1, v0}, Lcrittercism/android/fb;->a(Ljava/util/HashSet;Lcrittercism/android/ep;)V

    goto :goto_2

    .line 132
    :cond_5
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ji;

    .line 133
    invoke-virtual {p1, v0}, Lcrittercism/android/gx;->a(Lcrittercism/android/ji;)V

    goto :goto_3

    .line 135
    :cond_6
    return-void
.end method

.method protected final a(Lcrittercism/android/hw;I)V
    .locals 11

    .prologue
    const/4 v3, 0x0

    .line 193
    .line 8089
    iget-object v2, p1, Lcrittercism/android/hw;->b:Lcrittercism/android/gx;

    .line 200
    iget-object v0, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    new-instance v4, Lcrittercism/android/gu$1;

    invoke-direct {v4, p0, v2}, Lcrittercism/android/gu$1;-><init>(Lcrittercism/android/gu;Lcrittercism/android/gx;)V

    .line 8126
    iget-object v0, v0, Lcrittercism/android/eo;->b:Lcrittercism/android/fb;

    .line 8300
    iget-object v0, v0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 8301
    instance-of v1, v0, Lcrittercism/android/en;

    if-eqz v1, :cond_0

    .line 8302
    check-cast v0, Lcrittercism/android/en;

    .line 9107
    iget-object v1, v0, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 8317
    invoke-interface {v4, v1}, Lcrittercism/android/eo$a;->a(Lcrittercism/android/ji;)I

    move-result v6

    .line 8319
    if-ltz v6, :cond_1

    .line 8320
    invoke-virtual {v0, v6}, Lcrittercism/android/en;->a(I)V

    .line 8323
    :cond_1
    instance-of v6, v1, Lcrittercism/android/jz;

    if-eqz v6, :cond_0

    .line 8324
    check-cast v1, Lcrittercism/android/jz;

    .line 9111
    iget-object v1, v1, Lcrittercism/android/jz;->b:Lcrittercism/android/ke;

    .line 8326
    invoke-interface {v4, v1}, Lcrittercism/android/eo$a;->a(Lcrittercism/android/ji;)I

    move-result v1

    .line 8327
    if-ltz v1, :cond_0

    .line 8328
    invoke-virtual {v0, v1}, Lcrittercism/android/en;->b(I)V

    goto :goto_0

    .line 210
    :cond_2
    iget-object v0, p0, Lcrittercism/android/gu;->c:Lcrittercism/android/gq;

    if-eqz v0, :cond_a

    .line 211
    iget-object v4, p0, Lcrittercism/android/gu;->c:Lcrittercism/android/gq;

    .line 9118
    invoke-virtual {v4}, Lcrittercism/android/gq;->a()V

    .line 9355
    iget-object v5, v2, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 9121
    iget-object v0, v4, Lcrittercism/android/gq;->a:Lcrittercism/android/el;

    .line 10124
    iget-object v0, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v1, v0

    .line 9123
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, v4, Lcrittercism/android/gq;->d:Ljava/util/TreeMap;

    move v0, v3

    .line 9129
    :goto_1
    if-ge v0, v1, :cond_3

    .line 9130
    iget-object v2, v4, Lcrittercism/android/gq;->d:Ljava/util/TreeMap;

    iget-object v6, v4, Lcrittercism/android/gq;->a:Lcrittercism/android/el;

    invoke-virtual {v6, v0}, Lcrittercism/android/el;->a(I)Lcrittercism/android/el$a;

    move-result-object v6

    .line 10189
    iget-object v6, v6, Lcrittercism/android/el$a;->c:Lcrittercism/android/ek;

    .line 9130
    const/4 v7, 0x0

    invoke-virtual {v2, v6, v7}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9129
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 9133
    :cond_3
    iget-object v0, v4, Lcrittercism/android/gq;->d:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v0

    const v1, 0xffff

    if-le v0, v1, :cond_4

    .line 9134
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "too many catch handlers"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 9138
    :cond_4
    new-instance v6, Lcrittercism/android/ko;

    invoke-direct {v6}, Lcrittercism/android/ko;-><init>()V

    .line 9141
    iget-object v0, v4, Lcrittercism/android/gq;->d:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v0

    invoke-virtual {v6, v0}, Lcrittercism/android/ko;->e(I)I

    move-result v0

    iput v0, v4, Lcrittercism/android/gq;->c:I

    .line 9146
    iget-object v0, v4, Lcrittercism/android/gq;->d:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_5
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 9147
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcrittercism/android/ek;

    .line 11124
    iget-object v2, v1, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v2, v2

    .line 9149
    invoke-virtual {v1}, Lcrittercism/android/ek;->b()Z

    move-result v8

    .line 11145
    iget v9, v6, Lcrittercism/android/ko;->b:I

    .line 9152
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9154
    if-eqz v8, :cond_6

    .line 9156
    add-int/lit8 v0, v2, -0x1

    neg-int v0, v0

    invoke-virtual {v6, v0}, Lcrittercism/android/ko;->f(I)I

    .line 9157
    add-int/lit8 v0, v2, -0x1

    :goto_3
    move v2, v3

    .line 9162
    :goto_4
    if-ge v2, v0, :cond_7

    .line 9163
    invoke-virtual {v1, v2}, Lcrittercism/android/ek;->a(I)Lcrittercism/android/ek$a;

    move-result-object v9

    .line 11226
    iget-object v10, v9, Lcrittercism/android/ek$a;->a:Lcrittercism/android/ke;

    .line 9164
    invoke-virtual {v5, v10}, Lcrittercism/android/ib;->b(Lcrittercism/android/ke;)I

    move-result v10

    invoke-virtual {v6, v10}, Lcrittercism/android/ko;->e(I)I

    .line 11235
    iget v9, v9, Lcrittercism/android/ek$a;->b:I

    .line 9166
    invoke-virtual {v6, v9}, Lcrittercism/android/ko;->e(I)I

    .line 9162
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 9159
    :cond_6
    invoke-virtual {v6, v2}, Lcrittercism/android/ko;->f(I)I

    move v0, v2

    goto :goto_3

    .line 9169
    :cond_7
    if-eqz v8, :cond_5

    .line 9170
    invoke-virtual {v1, v0}, Lcrittercism/android/ek;->a(I)Lcrittercism/android/ek$a;

    move-result-object v0

    .line 12235
    iget v0, v0, Lcrittercism/android/ek$a;->b:I

    .line 9170
    invoke-virtual {v6, v0}, Lcrittercism/android/ko;->e(I)I

    goto :goto_2

    .line 9174
    :cond_8
    invoke-virtual {v6}, Lcrittercism/android/ko;->e()[B

    move-result-object v0

    iput-object v0, v4, Lcrittercism/android/gq;->b:[B

    .line 212
    iget-object v0, p0, Lcrittercism/android/gu;->c:Lcrittercism/android/gq;

    .line 13183
    invoke-virtual {v0}, Lcrittercism/android/gq;->b()I

    move-result v1

    mul-int/lit8 v1, v1, 0x8

    iget-object v0, v0, Lcrittercism/android/gq;->b:[B

    array-length v0, v0

    add-int/2addr v0, v1

    .line 223
    :goto_5
    iget-object v1, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    invoke-virtual {v1}, Lcrittercism/android/eo;->b()Lcrittercism/android/eq;

    move-result-object v1

    invoke-virtual {v1}, Lcrittercism/android/eq;->b()I

    move-result v1

    .line 224
    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_9

    .line 225
    add-int/lit8 v1, v1, 0x1

    .line 228
    :cond_9
    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcrittercism/android/gu;->a(I)V

    .line 229
    return-void

    :cond_a
    move v0, v3

    .line 214
    goto :goto_5
.end method

.method protected final a_(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 13

    .prologue
    const/4 v12, 0x4

    const/4 v3, 0x1

    const/4 v11, 0x2

    const/4 v4, 0x0

    .line 234
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v7

    .line 13332
    iget-object v0, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    invoke-virtual {v0}, Lcrittercism/android/eo;->b()Lcrittercism/android/eq;

    move-result-object v0

    .line 14177
    iget v8, v0, Lcrittercism/android/eq;->a:I

    .line 14323
    iget-object v0, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    invoke-virtual {v0}, Lcrittercism/android/eo;->b()Lcrittercism/android/eq;

    move-result-object v9

    .line 16124
    iget-object v0, v9, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v10, v0

    move v6, v4

    move v5, v4

    .line 15191
    :goto_0
    if-ge v6, v10, :cond_1

    .line 15192
    invoke-virtual {v9, v6}, Lcrittercism/android/eq;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 15194
    instance-of v1, v0, Lcrittercism/android/en;

    if-eqz v1, :cond_a

    move-object v1, v0

    .line 15198
    check-cast v1, Lcrittercism/android/en;

    .line 17107
    iget-object v1, v1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 15200
    instance-of v2, v1, Lcrittercism/android/jl;

    if-eqz v2, :cond_a

    .line 17176
    iget-object v0, v0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 18107
    iget v0, v0, Lcrittercism/android/er;->b:I

    .line 15204
    const/16 v2, 0x71

    if-ne v0, v2, :cond_0

    move v2, v3

    :goto_1
    move-object v0, v1

    .line 15206
    check-cast v0, Lcrittercism/android/jl;

    invoke-virtual {v0, v2}, Lcrittercism/android/jl;->a(Z)I

    move-result v0

    .line 15209
    if-le v0, v5, :cond_a

    .line 15191
    :goto_2
    add-int/lit8 v1, v6, 0x1

    move v6, v1

    move v5, v0

    goto :goto_0

    :cond_0
    move v2, v4

    .line 15204
    goto :goto_1

    .line 18314
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gu;->a:Lcrittercism/android/ka;

    iget-boolean v1, p0, Lcrittercism/android/gu;->d:Z

    invoke-virtual {v0, v1}, Lcrittercism/android/ka;->a(Z)I

    move-result v2

    .line 238
    iget-object v0, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    invoke-virtual {v0}, Lcrittercism/android/eo;->b()Lcrittercism/android/eq;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/eq;->b()I

    move-result v6

    .line 239
    and-int/lit8 v0, v6, 0x1

    if-eqz v0, :cond_7

    .line 240
    :goto_3
    iget-object v0, p0, Lcrittercism/android/gu;->c:Lcrittercism/android/gq;

    if-nez v0, :cond_8

    move v0, v4

    .line 241
    :goto_4
    iget-object v1, p0, Lcrittercism/android/gu;->f:Lcrittercism/android/gw;

    if-nez v1, :cond_9

    move v1, v4

    .line 243
    :goto_5
    if-eqz v7, :cond_2

    .line 244
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/gu;->e()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v10, 0x20

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Lcrittercism/android/gu;->a:Lcrittercism/android/ka;

    invoke-virtual {v10}, Lcrittercism/android/ka;->a_()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p2, v4, v9}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 245
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "  registers_size: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v8}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p2, v11, v9}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 246
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "  ins_size:       "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p2, v11, v9}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 247
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "  outs_size:      "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p2, v11, v9}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 248
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "  tries_size:     "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p2, v11, v9}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 249
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "  debug_off:      "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p2, v12, v9}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 250
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "  insns_size:     "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p2, v12, v9}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 253
    iget-object v9, p0, Lcrittercism/android/gu;->e:Lcrittercism/android/kk;

    invoke-interface {v9}, Lcrittercism/android/kk;->a()I

    move-result v9

    .line 254
    if-eqz v9, :cond_2

    .line 255
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "  throws "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v10, p0, Lcrittercism/android/gu;->e:Lcrittercism/android/kk;

    invoke-static {v10}, Lcrittercism/android/kh;->a(Lcrittercism/android/kk;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p2, v4, v9}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 259
    :cond_2
    invoke-interface {p2, v8}, Lcrittercism/android/kl;->c(I)V

    .line 260
    invoke-interface {p2, v2}, Lcrittercism/android/kl;->c(I)V

    .line 261
    invoke-interface {p2, v5}, Lcrittercism/android/kl;->c(I)V

    .line 262
    invoke-interface {p2, v0}, Lcrittercism/android/kl;->c(I)V

    .line 263
    invoke-interface {p2, v1}, Lcrittercism/android/kl;->d(I)V

    .line 264
    invoke-interface {p2, v6}, Lcrittercism/android/kl;->d(I)V

    .line 19298
    iget-object v0, p0, Lcrittercism/android/gu;->b:Lcrittercism/android/eo;

    invoke-virtual {v0}, Lcrittercism/android/eo;->b()Lcrittercism/android/eq;

    move-result-object v0

    .line 19301
    :try_start_0
    invoke-virtual {v0, p2}, Lcrittercism/android/eq;->a(Lcrittercism/android/kl;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 268
    iget-object v0, p0, Lcrittercism/android/gu;->c:Lcrittercism/android/gq;

    if-eqz v0, :cond_5

    .line 269
    if-eqz v3, :cond_4

    .line 270
    if-eqz v7, :cond_3

    .line 271
    const-string v0, "  padding: 0"

    invoke-interface {p2, v11, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 273
    :cond_3
    invoke-interface {p2, v4}, Lcrittercism/android/kl;->c(I)V

    .line 276
    :cond_4
    iget-object v0, p0, Lcrittercism/android/gu;->c:Lcrittercism/android/gq;

    invoke-virtual {v0, p2}, Lcrittercism/android/gq;->a(Lcrittercism/android/kl;)V

    .line 279
    :cond_5
    if-eqz v7, :cond_6

    .line 284
    iget-object v0, p0, Lcrittercism/android/gu;->f:Lcrittercism/android/gw;

    if-eqz v0, :cond_6

    .line 285
    const-string v0, "  debug info"

    invoke-interface {p2, v4, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 286
    iget-object v0, p0, Lcrittercism/android/gu;->f:Lcrittercism/android/gw;

    const-string v1, "    "

    .line 20099
    invoke-virtual {v0, p1, v1, p2, v4}, Lcrittercism/android/gw;->a(Lcrittercism/android/gx;Ljava/lang/String;Lcrittercism/android/kl;Z)[B

    .line 289
    :cond_6
    return-void

    :cond_7
    move v3, v4

    .line 239
    goto/16 :goto_3

    .line 240
    :cond_8
    iget-object v0, p0, Lcrittercism/android/gu;->c:Lcrittercism/android/gq;

    invoke-virtual {v0}, Lcrittercism/android/gq;->b()I

    move-result v0

    goto/16 :goto_4

    .line 241
    :cond_9
    iget-object v1, p0, Lcrittercism/android/gu;->f:Lcrittercism/android/gw;

    invoke-virtual {v1}, Lcrittercism/android/gw;->d()I

    move-result v1

    goto/16 :goto_5

    .line 19303
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "...while writing instructions for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcrittercism/android/gu;->a:Lcrittercism/android/ka;

    invoke-virtual {v2}, Lcrittercism/android/ka;->a_()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcrittercism/android/kr;->a(Ljava/lang/Throwable;Ljava/lang/String;)Lcrittercism/android/kr;

    move-result-object v0

    throw v0

    :cond_a
    move v0, v5

    goto/16 :goto_2
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CodeItem{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7146
    iget-object v1, p0, Lcrittercism/android/gu;->a:Lcrittercism/android/ka;

    invoke-virtual {v1}, Lcrittercism/android/ka;->a_()Ljava/lang/String;

    move-result-object v1

    .line 140
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

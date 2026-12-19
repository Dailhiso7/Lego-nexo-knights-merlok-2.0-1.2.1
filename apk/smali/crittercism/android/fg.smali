.class public final Lcrittercism/android/fg;
.super Ljava/lang/Object;

# interfaces
.implements Lcrittercism/android/ej;


# instance fields
.field private final a:Lcrittercism/android/jd;

.field private final b:[I

.field private final c:Lcrittercism/android/ei;


# direct methods
.method public constructor <init>(Lcrittercism/android/jd;[ILcrittercism/android/ei;)V
    .locals 2

    .prologue
    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    if-nez p1, :cond_0

    .line 58
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "method == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 61
    :cond_0
    if-nez p2, :cond_1

    .line 62
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "order == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 65
    :cond_1
    if-nez p3, :cond_2

    .line 66
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "addresses == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 69
    :cond_2
    iput-object p1, p0, Lcrittercism/android/fg;->a:Lcrittercism/android/jd;

    .line 70
    iput-object p2, p0, Lcrittercism/android/fg;->b:[I

    .line 71
    iput-object p3, p0, Lcrittercism/android/fg;->c:Lcrittercism/android/ei;

    .line 72
    return-void
.end method

.method private static a(Lcrittercism/android/ip;Lcrittercism/android/ei;)Lcrittercism/android/ek;
    .locals 9

    .prologue
    const/4 v6, -0x1

    const/4 v3, 0x0

    .line 218
    .line 10161
    iget-object v4, p0, Lcrittercism/android/ip;->c:Lcrittercism/android/kv;

    .line 10162
    iget v1, v4, Lcrittercism/android/kv;->b:I

    .line 10171
    iget v2, p0, Lcrittercism/android/ip;->d:I

    .line 10211
    iget-object v0, p0, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    invoke-virtual {v0}, Lcrittercism/android/iu;->b()Lcrittercism/android/it;

    move-result-object v0

    .line 221
    invoke-virtual {v0}, Lcrittercism/android/it;->c()Lcrittercism/android/kk;

    move-result-object v5

    .line 222
    invoke-interface {v5}, Lcrittercism/android/kk;->a()I

    move-result v0

    .line 224
    if-nez v0, :cond_0

    .line 225
    sget-object v0, Lcrittercism/android/ek;->a:Lcrittercism/android/ek;

    .line 262
    :goto_0
    return-object v0

    .line 228
    :cond_0
    if-ne v2, v6, :cond_1

    if-ne v1, v0, :cond_2

    :cond_1
    if-eq v2, v6, :cond_3

    add-int/lit8 v6, v0, 0x1

    if-ne v1, v6, :cond_2

    invoke-virtual {v4, v0}, Lcrittercism/android/kv;->a(I)I

    move-result v1

    if-eq v2, v1, :cond_3

    .line 237
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "shouldn\'t happen: weird successors list"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    move v1, v3

    .line 245
    :goto_1
    if-ge v1, v0, :cond_4

    .line 246
    invoke-interface {v5, v1}, Lcrittercism/android/kk;->a(I)Lcrittercism/android/ki;

    move-result-object v2

    .line 247
    sget-object v6, Lcrittercism/android/ki;->o:Lcrittercism/android/ki;

    invoke-virtual {v2, v6}, Lcrittercism/android/ki;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 248
    add-int/lit8 v0, v1, 0x1

    .line 253
    :cond_4
    new-instance v1, Lcrittercism/android/ek;

    invoke-direct {v1, v0}, Lcrittercism/android/ek;-><init>(I)V

    move v2, v3

    .line 255
    :goto_2
    if-ge v2, v0, :cond_6

    .line 256
    new-instance v6, Lcrittercism/android/ke;

    invoke-interface {v5, v2}, Lcrittercism/android/kk;->a(I)Lcrittercism/android/ki;

    move-result-object v7

    invoke-direct {v6, v7}, Lcrittercism/android/ke;-><init>(Lcrittercism/android/ki;)V

    .line 257
    invoke-virtual {v4, v2}, Lcrittercism/android/kv;->a(I)I

    move-result v7

    .line 11077
    iget-object v8, p1, Lcrittercism/android/ei;->a:[Lcrittercism/android/em;

    aget-object v7, v8, v7

    .line 258
    invoke-virtual {v7}, Lcrittercism/android/em;->d()I

    move-result v7

    .line 11122
    new-instance v8, Lcrittercism/android/ek$a;

    invoke-direct {v8, v6, v7}, Lcrittercism/android/ek$a;-><init>(Lcrittercism/android/ke;I)V

    invoke-virtual {v1, v2, v8}, Lcrittercism/android/ek;->a(ILjava/lang/Object;)V

    .line 255
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 245
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 12049
    :cond_6
    iput-boolean v3, v1, Lcrittercism/android/kz;->L:Z

    move-object v0, v1

    .line 262
    goto :goto_0
.end method

.method private static a(Lcrittercism/android/ip;Lcrittercism/android/ip;Lcrittercism/android/ek;Lcrittercism/android/ei;)Lcrittercism/android/el$a;
    .locals 3

    .prologue
    .line 281
    invoke-virtual {p3, p0}, Lcrittercism/android/ei;->a(Lcrittercism/android/ip;)Lcrittercism/android/em;

    move-result-object v0

    .line 284
    invoke-virtual {p3, p1}, Lcrittercism/android/ei;->b(Lcrittercism/android/ip;)Lcrittercism/android/em;

    move-result-object v1

    .line 286
    new-instance v2, Lcrittercism/android/el$a;

    invoke-virtual {v0}, Lcrittercism/android/em;->d()I

    move-result v0

    invoke-virtual {v1}, Lcrittercism/android/em;->d()I

    move-result v1

    invoke-direct {v2, v0, v1, p2}, Lcrittercism/android/el$a;-><init>(IILcrittercism/android/ek;)V

    return-object v2
.end method


# virtual methods
.method public final a()Lcrittercism/android/el;
    .locals 15

    .prologue
    const/4 v1, 0x0

    const/4 v7, 0x1

    const/4 v5, 0x0

    .line 76
    iget-object v0, p0, Lcrittercism/android/fg;->a:Lcrittercism/android/jd;

    iget-object v9, p0, Lcrittercism/android/fg;->b:[I

    iget-object v10, p0, Lcrittercism/android/fg;->c:Lcrittercism/android/ei;

    .line 1124
    array-length v11, v9

    .line 2073
    iget-object v12, v0, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 1126
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 1128
    sget-object v3, Lcrittercism/android/ek;->a:Lcrittercism/android/ek;

    move v8, v5

    move-object v2, v1

    .line 1132
    :goto_0
    if-ge v8, v11, :cond_6

    .line 1133
    aget v0, v9, v8

    invoke-virtual {v12, v0}, Lcrittercism/android/iq;->b(I)Lcrittercism/android/ip;

    move-result-object v0

    .line 2222
    iget-object v4, v0, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    invoke-virtual {v4}, Lcrittercism/android/iu;->b()Lcrittercism/android/it;

    move-result-object v4

    .line 3192
    iget-object v4, v4, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 3405
    iget-object v4, v4, Lcrittercism/android/jc;->b:Lcrittercism/android/kk;

    invoke-interface {v4}, Lcrittercism/android/kk;->a()I

    move-result v4

    if-eqz v4, :cond_0

    move v4, v7

    .line 1135
    :goto_1
    if-eqz v4, :cond_a

    .line 1144
    invoke-static {v0, v10}, Lcrittercism/android/fg;->a(Lcrittercism/android/ip;Lcrittercism/android/ei;)Lcrittercism/android/ek;

    move-result-object v4

    .line 4124
    iget-object v6, v3, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v6, v6

    .line 1146
    if-eqz v6, :cond_5

    .line 1154
    invoke-virtual {v3, v4}, Lcrittercism/android/ek;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 4302
    if-nez v2, :cond_1

    .line 4303
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "start == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    move v4, v5

    .line 3405
    goto :goto_1

    .line 4306
    :cond_1
    if-nez v0, :cond_2

    .line 4307
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "end == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4311
    :cond_2
    invoke-virtual {v10, v2}, Lcrittercism/android/ei;->a(Lcrittercism/android/ip;)Lcrittercism/android/em;

    move-result-object v6

    invoke-virtual {v6}, Lcrittercism/android/em;->d()I

    move-result v6

    .line 4312
    invoke-virtual {v10, v0}, Lcrittercism/android/ei;->b(Lcrittercism/android/ip;)Lcrittercism/android/em;

    move-result-object v14

    invoke-virtual {v14}, Lcrittercism/android/em;->d()I

    move-result v14

    .line 4314
    sub-int v6, v14, v6

    const v14, 0xffff

    if-gt v6, v14, :cond_3

    move v6, v7

    .line 1154
    :goto_2
    if-eqz v6, :cond_4

    move-object v1, v2

    move-object v2, v3

    .line 1132
    :goto_3
    add-int/lit8 v3, v8, 0x1

    move v8, v3

    move-object v3, v2

    move-object v2, v1

    move-object v1, v0

    goto :goto_0

    :cond_3
    move v6, v5

    .line 4314
    goto :goto_2

    .line 5124
    :cond_4
    iget-object v6, v3, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v6, v6

    .line 1171
    if-eqz v6, :cond_5

    .line 1172
    invoke-static {v2, v1, v3, v10}, Lcrittercism/android/fg;->a(Lcrittercism/android/ip;Lcrittercism/android/ip;Lcrittercism/android/ek;Lcrittercism/android/ei;)Lcrittercism/android/el$a;

    move-result-object v1

    .line 1175
    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    move-object v1, v0

    move-object v2, v4

    .line 1180
    goto :goto_3

    .line 6124
    :cond_6
    iget-object v0, v3, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 1183
    if-eqz v0, :cond_7

    .line 1185
    invoke-static {v2, v1, v3, v10}, Lcrittercism/android/fg;->a(Lcrittercism/android/ip;Lcrittercism/android/ip;Lcrittercism/android/ek;Lcrittercism/android/ei;)Lcrittercism/android/el$a;

    move-result-object v0

    .line 1188
    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1193
    :cond_7
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 1195
    if-nez v3, :cond_8

    .line 1196
    sget-object v0, Lcrittercism/android/el;->a:Lcrittercism/android/el;

    :goto_4
    return-object v0

    .line 1199
    :cond_8
    new-instance v1, Lcrittercism/android/el;

    invoke-direct {v1, v3}, Lcrittercism/android/el;-><init>(I)V

    move v2, v5

    .line 1201
    :goto_5
    if-ge v2, v3, :cond_9

    .line 1202
    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/el$a;

    .line 7060
    invoke-virtual {v1, v2, v0}, Lcrittercism/android/el;->a(ILjava/lang/Object;)V

    .line 1201
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_5

    .line 8049
    :cond_9
    iput-boolean v5, v1, Lcrittercism/android/kz;->L:Z

    move-object v0, v1

    .line 76
    goto :goto_4

    :cond_a
    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    goto :goto_3
.end method

.method public final b()Z
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 81
    iget-object v1, p0, Lcrittercism/android/fg;->a:Lcrittercism/android/jd;

    .line 8073
    iget-object v2, v1, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 8124
    iget-object v1, v2, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v3, v1

    move v1, v0

    .line 84
    :goto_0
    if-ge v1, v3, :cond_0

    .line 85
    invoke-virtual {v2, v1}, Lcrittercism/android/iq;->a(I)Lcrittercism/android/ip;

    move-result-object v4

    .line 8211
    iget-object v4, v4, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    invoke-virtual {v4}, Lcrittercism/android/iu;->b()Lcrittercism/android/it;

    move-result-object v4

    .line 86
    invoke-virtual {v4}, Lcrittercism/android/it;->c()Lcrittercism/android/kk;

    move-result-object v4

    .line 87
    invoke-interface {v4}, Lcrittercism/android/kk;->a()I

    move-result v4

    if-eqz v4, :cond_1

    .line 88
    const/4 v0, 0x1

    .line 92
    :cond_0
    return v0

    .line 84
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public final c()Ljava/util/HashSet;
    .locals 9

    .prologue
    const/4 v1, 0x0

    .line 97
    new-instance v3, Ljava/util/HashSet;

    const/16 v0, 0x14

    invoke-direct {v3, v0}, Ljava/util/HashSet;-><init>(I)V

    .line 98
    iget-object v0, p0, Lcrittercism/android/fg;->a:Lcrittercism/android/jd;

    .line 9073
    iget-object v4, v0, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 9124
    iget-object v0, v4, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v5, v0

    move v2, v1

    .line 101
    :goto_0
    if-ge v2, v5, :cond_1

    .line 102
    invoke-virtual {v4, v2}, Lcrittercism/android/iq;->a(I)Lcrittercism/android/ip;

    move-result-object v0

    .line 9211
    iget-object v0, v0, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    invoke-virtual {v0}, Lcrittercism/android/iu;->b()Lcrittercism/android/it;

    move-result-object v0

    .line 103
    invoke-virtual {v0}, Lcrittercism/android/it;->c()Lcrittercism/android/kk;

    move-result-object v6

    .line 104
    invoke-interface {v6}, Lcrittercism/android/kk;->a()I

    move-result v7

    move v0, v1

    .line 106
    :goto_1
    if-ge v0, v7, :cond_0

    .line 107
    invoke-interface {v6, v0}, Lcrittercism/android/kk;->a(I)Lcrittercism/android/ki;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 106
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 101
    :cond_0
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    .line 111
    :cond_1
    return-object v3
.end method

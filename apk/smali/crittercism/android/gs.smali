.class public final Lcrittercism/android/gs;
.super Lcrittercism/android/hi;


# instance fields
.field final a:Lcrittercism/android/ke;

.field final b:Lcrittercism/android/ke;

.field c:Lcrittercism/android/ic;

.field public final d:Lcrittercism/android/gr;

.field private final f:I

.field private final g:Lcrittercism/android/kd;

.field private h:Lcrittercism/android/gy;

.field private i:Lcrittercism/android/gp;


# direct methods
.method public constructor <init>(Lcrittercism/android/ke;ILcrittercism/android/ke;Lcrittercism/android/kk;Lcrittercism/android/kd;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 89
    invoke-direct {p0}, Lcrittercism/android/hi;-><init>()V

    .line 90
    if-nez p1, :cond_0

    .line 91
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "thisClass == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 99
    :cond_0
    if-nez p4, :cond_1

    .line 100
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "interfaces == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 103
    :cond_1
    iput-object p1, p0, Lcrittercism/android/gs;->a:Lcrittercism/android/ke;

    .line 104
    iput p2, p0, Lcrittercism/android/gs;->f:I

    .line 105
    iput-object p3, p0, Lcrittercism/android/gs;->b:Lcrittercism/android/ke;

    .line 106
    invoke-interface {p4}, Lcrittercism/android/kk;->a()I

    move-result v0

    if-nez v0, :cond_2

    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcrittercism/android/gs;->c:Lcrittercism/android/ic;

    .line 108
    iput-object p5, p0, Lcrittercism/android/gs;->g:Lcrittercism/android/kd;

    .line 109
    new-instance v0, Lcrittercism/android/gr;

    invoke-direct {v0, p1}, Lcrittercism/android/gr;-><init>(Lcrittercism/android/ke;)V

    iput-object v0, p0, Lcrittercism/android/gs;->d:Lcrittercism/android/gr;

    .line 110
    iput-object v1, p0, Lcrittercism/android/gs;->h:Lcrittercism/android/gy;

    .line 111
    new-instance v0, Lcrittercism/android/gp;

    invoke-direct {v0}, Lcrittercism/android/gp;-><init>()V

    iput-object v0, p0, Lcrittercism/android/gs;->i:Lcrittercism/android/gp;

    .line 112
    return-void

    .line 106
    :cond_2
    new-instance v0, Lcrittercism/android/ic;

    invoke-direct {v0, p4}, Lcrittercism/android/ic;-><init>(Lcrittercism/android/kk;)V

    goto :goto_0
.end method


# virtual methods
.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 117
    sget-object v0, Lcrittercism/android/hk;->g:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 7

    .prologue
    .line 129
    .line 1355
    iget-object v1, p1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 1407
    iget-object v0, p1, Lcrittercism/android/gx;->m:Lcrittercism/android/hr;

    .line 2278
    iget-object v2, p1, Lcrittercism/android/gx;->b:Lcrittercism/android/hr;

    .line 2291
    iget-object v3, p1, Lcrittercism/android/gx;->c:Lcrittercism/android/hr;

    .line 2316
    iget-object v4, p1, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    .line 135
    iget-object v5, p0, Lcrittercism/android/gs;->a:Lcrittercism/android/ke;

    invoke-virtual {v1, v5}, Lcrittercism/android/ib;->a(Lcrittercism/android/ke;)Lcrittercism/android/ia;

    .line 137
    iget-object v5, p0, Lcrittercism/android/gs;->d:Lcrittercism/android/gr;

    invoke-virtual {v5}, Lcrittercism/android/gr;->b()Z

    move-result v5

    if-nez v5, :cond_0

    .line 2342
    iget-object v5, p1, Lcrittercism/android/gx;->l:Lcrittercism/android/hr;

    .line 139
    iget-object v6, p0, Lcrittercism/android/gs;->d:Lcrittercism/android/gr;

    invoke-virtual {v5, v6}, Lcrittercism/android/hr;->a(Lcrittercism/android/hs;)V

    .line 141
    iget-object v5, p0, Lcrittercism/android/gs;->d:Lcrittercism/android/gr;

    invoke-virtual {v5}, Lcrittercism/android/gr;->c()Lcrittercism/android/jk;

    move-result-object v5

    .line 142
    if-eqz v5, :cond_0

    .line 143
    new-instance v6, Lcrittercism/android/gy;

    invoke-direct {v6, v5}, Lcrittercism/android/gy;-><init>(Lcrittercism/android/jk;)V

    invoke-virtual {v0, v6}, Lcrittercism/android/hr;->b(Lcrittercism/android/hs;)Lcrittercism/android/hs;

    move-result-object v0

    check-cast v0, Lcrittercism/android/gy;

    iput-object v0, p0, Lcrittercism/android/gs;->h:Lcrittercism/android/gy;

    .line 148
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gs;->b:Lcrittercism/android/ke;

    if-eqz v0, :cond_1

    .line 149
    iget-object v0, p0, Lcrittercism/android/gs;->b:Lcrittercism/android/ke;

    invoke-virtual {v1, v0}, Lcrittercism/android/ib;->a(Lcrittercism/android/ke;)Lcrittercism/android/ia;

    .line 152
    :cond_1
    iget-object v0, p0, Lcrittercism/android/gs;->c:Lcrittercism/android/ic;

    if-eqz v0, :cond_2

    .line 153
    iget-object v0, p0, Lcrittercism/android/gs;->c:Lcrittercism/android/ic;

    invoke-virtual {v3, v0}, Lcrittercism/android/hr;->b(Lcrittercism/android/hs;)Lcrittercism/android/hs;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ic;

    iput-object v0, p0, Lcrittercism/android/gs;->c:Lcrittercism/android/ic;

    .line 156
    :cond_2
    iget-object v0, p0, Lcrittercism/android/gs;->g:Lcrittercism/android/kd;

    if-eqz v0, :cond_3

    .line 157
    iget-object v0, p0, Lcrittercism/android/gs;->g:Lcrittercism/android/kd;

    invoke-virtual {v4, v0}, Lcrittercism/android/hz;->a(Lcrittercism/android/kd;)Lcrittercism/android/hy;

    .line 160
    :cond_3
    iget-object v0, p0, Lcrittercism/android/gs;->i:Lcrittercism/android/gp;

    invoke-virtual {v0}, Lcrittercism/android/gp;->b()Z

    move-result v0

    if-nez v0, :cond_4

    .line 161
    iget-object v0, p0, Lcrittercism/android/gs;->i:Lcrittercism/android/gp;

    invoke-virtual {v0}, Lcrittercism/android/gp;->c()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 162
    iget-object v0, p0, Lcrittercism/android/gs;->i:Lcrittercism/android/gp;

    invoke-virtual {v2, v0}, Lcrittercism/android/hr;->b(Lcrittercism/android/hs;)Lcrittercism/android/hs;

    move-result-object v0

    check-cast v0, Lcrittercism/android/gp;

    iput-object v0, p0, Lcrittercism/android/gs;->i:Lcrittercism/android/gp;

    .line 167
    :cond_4
    :goto_0
    return-void

    .line 164
    :cond_5
    iget-object v0, p0, Lcrittercism/android/gs;->i:Lcrittercism/android/gp;

    invoke-virtual {v2, v0}, Lcrittercism/android/hr;->a(Lcrittercism/android/hs;)V

    goto :goto_0
.end method

.method public final a(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 13

    .prologue
    .line 172
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v4

    .line 2355
    iget-object v0, p1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 174
    iget-object v1, p0, Lcrittercism/android/gs;->a:Lcrittercism/android/ke;

    invoke-virtual {v0, v1}, Lcrittercism/android/ib;->b(Lcrittercism/android/ke;)I

    move-result v5

    .line 175
    iget-object v1, p0, Lcrittercism/android/gs;->b:Lcrittercism/android/ke;

    if-nez v1, :cond_0

    const/4 v0, -0x1

    .line 177
    :goto_0
    iget-object v1, p0, Lcrittercism/android/gs;->c:Lcrittercism/android/ic;

    invoke-static {v1}, Lcrittercism/android/hs;->b(Lcrittercism/android/hs;)I

    move-result v6

    .line 178
    iget-object v1, p0, Lcrittercism/android/gs;->i:Lcrittercism/android/gp;

    invoke-virtual {v1}, Lcrittercism/android/gp;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 180
    :goto_1
    iget-object v2, p0, Lcrittercism/android/gs;->g:Lcrittercism/android/kd;

    if-nez v2, :cond_2

    const/4 v2, -0x1

    .line 182
    :goto_2
    iget-object v3, p0, Lcrittercism/android/gs;->d:Lcrittercism/android/gr;

    invoke-virtual {v3}, Lcrittercism/android/gr;->b()Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x0

    .line 183
    :goto_3
    iget-object v7, p0, Lcrittercism/android/gs;->h:Lcrittercism/android/gy;

    invoke-static {v7}, Lcrittercism/android/hs;->b(Lcrittercism/android/hs;)I

    move-result v7

    .line 186
    if-eqz v4, :cond_6

    .line 187
    const/4 v4, 0x0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/gs;->e()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0x20

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p0, Lcrittercism/android/gs;->a:Lcrittercism/android/ke;

    invoke-virtual {v9}, Lcrittercism/android/ke;->a_()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p2, v4, v8}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 188
    const/4 v4, 0x4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "  class_idx:           "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p2, v4, v8}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 189
    const/4 v4, 0x4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "  access_flags:        "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v9, p0, Lcrittercism/android/gs;->f:I

    .line 4153
    const/16 v10, 0x7631

    const/4 v11, 0x1

    invoke-static {v9, v10, v11}, Lcrittercism/android/io;->a(III)Ljava/lang/String;

    move-result-object v9

    .line 189
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p2, v4, v8}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 191
    const/4 v8, 0x4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v9, "  superclass_idx:      "

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " // "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v4, p0, Lcrittercism/android/gs;->b:Lcrittercism/android/ke;

    if-nez v4, :cond_4

    const-string v4, "<none>"

    :goto_4
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v8, v4}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 194
    const/4 v4, 0x4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "  interfaces_off:      "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p2, v4, v8}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 195
    if-eqz v6, :cond_5

    .line 196
    iget-object v4, p0, Lcrittercism/android/gs;->c:Lcrittercism/android/ic;

    .line 5087
    iget-object v8, v4, Lcrittercism/android/ic;->a:Lcrittercism/android/kk;

    .line 197
    invoke-interface {v8}, Lcrittercism/android/kk;->a()I

    move-result v9

    .line 198
    const/4 v4, 0x0

    :goto_5
    if-ge v4, v9, :cond_5

    .line 199
    const/4 v10, 0x0

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "    "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v8, v4}, Lcrittercism/android/kk;->a(I)Lcrittercism/android/ki;

    move-result-object v12

    invoke-virtual {v12}, Lcrittercism/android/ki;->a_()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {p2, v10, v11}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 198
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 175
    :cond_0
    iget-object v1, p0, Lcrittercism/android/gs;->b:Lcrittercism/android/ke;

    invoke-virtual {v0, v1}, Lcrittercism/android/ib;->b(Lcrittercism/android/ke;)I

    move-result v0

    goto/16 :goto_0

    .line 178
    :cond_1
    iget-object v1, p0, Lcrittercism/android/gs;->i:Lcrittercism/android/gp;

    invoke-virtual {v1}, Lcrittercism/android/gp;->d()I

    move-result v1

    goto/16 :goto_1

    .line 3316
    :cond_2
    iget-object v2, p1, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    .line 180
    iget-object v3, p0, Lcrittercism/android/gs;->g:Lcrittercism/android/kd;

    invoke-virtual {v2, v3}, Lcrittercism/android/hz;->b(Lcrittercism/android/kd;)I

    move-result v2

    goto/16 :goto_2

    .line 182
    :cond_3
    iget-object v3, p0, Lcrittercism/android/gs;->d:Lcrittercism/android/gr;

    invoke-virtual {v3}, Lcrittercism/android/gr;->d()I

    move-result v3

    goto/16 :goto_3

    .line 191
    :cond_4
    iget-object v4, p0, Lcrittercism/android/gs;->b:Lcrittercism/android/ke;

    invoke-virtual {v4}, Lcrittercism/android/ke;->a_()Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    .line 202
    :cond_5
    const/4 v8, 0x4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v9, "  source_file_idx:     "

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, " // "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v4, p0, Lcrittercism/android/gs;->g:Lcrittercism/android/kd;

    if-nez v4, :cond_7

    const-string v4, "<none>"

    :goto_6
    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v8, v4}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 205
    const/4 v4, 0x4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "  annotations_off:     "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p2, v4, v8}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 206
    const/4 v4, 0x4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "  class_data_off:      "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p2, v4, v8}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 207
    const/4 v4, 0x4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "  static_values_off:   "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v7}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p2, v4, v8}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 211
    :cond_6
    invoke-interface {p2, v5}, Lcrittercism/android/kl;->d(I)V

    .line 212
    iget v4, p0, Lcrittercism/android/gs;->f:I

    invoke-interface {p2, v4}, Lcrittercism/android/kl;->d(I)V

    .line 213
    invoke-interface {p2, v0}, Lcrittercism/android/kl;->d(I)V

    .line 214
    invoke-interface {p2, v6}, Lcrittercism/android/kl;->d(I)V

    .line 215
    invoke-interface {p2, v2}, Lcrittercism/android/kl;->d(I)V

    .line 216
    invoke-interface {p2, v1}, Lcrittercism/android/kl;->d(I)V

    .line 217
    invoke-interface {p2, v3}, Lcrittercism/android/kl;->d(I)V

    .line 218
    invoke-interface {p2, v7}, Lcrittercism/android/kl;->d(I)V

    .line 219
    return-void

    .line 202
    :cond_7
    iget-object v4, p0, Lcrittercism/android/gs;->g:Lcrittercism/android/kd;

    invoke-virtual {v4}, Lcrittercism/android/kd;->a_()Ljava/lang/String;

    move-result-object v4

    goto :goto_6
.end method

.method public final b_()I
    .locals 1

    .prologue
    .line 123
    const/16 v0, 0x20

    return v0
.end method

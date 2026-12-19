.class public abstract Lcrittercism/android/ev;
.super Ljava/lang/Object;


# static fields
.field public static a:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 44
    const/4 v0, 0x1

    sput-boolean v0, Lcrittercism/android/ev;->a:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcrittercism/android/ja;)Ljava/lang/String;
    .locals 4

    .prologue
    .line 183
    .line 1124
    iget-object v0, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v1, v0

    .line 184
    new-instance v2, Ljava/lang/StringBuffer;

    mul-int/lit8 v0, v1, 0x5

    add-int/lit8 v0, v0, 0x2

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 186
    const/16 v0, 0x7b

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 188
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_1

    .line 189
    if-eqz v0, :cond_0

    .line 190
    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 192
    :cond_0
    invoke-virtual {p0, v0}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v3

    invoke-virtual {v3}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 188
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 195
    :cond_1
    const/16 v0, 0x7d

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 197
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static a(Lcrittercism/android/jx;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 250
    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 252
    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 254
    instance-of v1, p0, Lcrittercism/android/ju;

    if-eqz v1, :cond_0

    .line 255
    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 262
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 257
    :cond_0
    invoke-virtual {p0}, Lcrittercism/android/jx;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 258
    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 259
    invoke-virtual {p0}, Lcrittercism/android/jx;->a_()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0
.end method

.method public static a(Lcrittercism/android/jx;I)Ljava/lang/String;
    .locals 5

    .prologue
    .line 275
    new-instance v2, Ljava/lang/StringBuffer;

    const/16 v0, 0x14

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 277
    const-string v0, "#"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 281
    instance-of v0, p0, Lcrittercism/android/jw;

    if-eqz v0, :cond_0

    .line 282
    check-cast p0, Lcrittercism/android/jw;

    .line 3085
    iget-wide v0, p0, Lcrittercism/android/jw;->c:J

    .line 287
    :goto_0
    sparse-switch p1, :sswitch_data_0

    .line 294
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "shouldn\'t happen"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 284
    :cond_0
    invoke-virtual {p0}, Lcrittercism/android/jx;->g()I

    move-result v0

    int-to-long v0, v0

    goto :goto_0

    .line 288
    :sswitch_0
    long-to-int v0, v0

    .line 3133
    const/4 v1, 0x1

    new-array v1, v1, [C

    .line 3135
    const/4 v3, 0x0

    and-int/lit8 v0, v0, 0xf

    const/16 v4, 0x10

    invoke-static {v0, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v0

    aput-char v0, v1, v3

    .line 3136
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    .line 288
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 298
    :goto_1
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 289
    :sswitch_1
    long-to-int v0, v0

    invoke-static {v0}, Lcrittercism/android/kt;->d(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 290
    :sswitch_2
    long-to-int v0, v0

    invoke-static {v0}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 291
    :sswitch_3
    long-to-int v0, v0

    invoke-static {v0}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 292
    :sswitch_4
    invoke-static {v0, v1}, Lcrittercism/android/kt;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 287
    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_0
        0x8 -> :sswitch_1
        0x10 -> :sswitch_2
        0x20 -> :sswitch_3
        0x40 -> :sswitch_4
    .end sparse-switch
.end method

.method public static a(II)S
    .locals 2

    .prologue
    .line 526
    and-int/lit16 v0, p0, 0xff

    if-eq v0, p0, :cond_0

    .line 527
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "low out of range 0..255"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 530
    :cond_0
    and-int/lit16 v0, p1, 0xff

    if-eq v0, p1, :cond_1

    .line 531
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "high out of range 0..255"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 534
    :cond_1
    shl-int/lit8 v0, p1, 0x8

    or-int/2addr v0, p0

    int-to-short v0, v0

    return v0
.end method

.method public static a(Lcrittercism/android/ep;I)S
    .locals 2

    .prologue
    .line 485
    and-int/lit16 v0, p1, 0xff

    if-eq v0, p1, :cond_0

    .line 486
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "arg out of range 0..255"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 8176
    :cond_0
    iget-object v0, p0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 9097
    iget v0, v0, Lcrittercism/android/er;->a:I

    .line 491
    and-int/lit16 v1, v0, 0xff

    if-eq v1, v0, :cond_1

    .line 492
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "opcode out of range 0..255"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 495
    :cond_1
    shl-int/lit8 v1, p1, 0x8

    or-int/2addr v0, v1

    int-to-short v0, v0

    return v0
.end method

.method public static a(Lcrittercism/android/kl;SI)V
    .locals 2

    .prologue
    .line 668
    int-to-short v0, p2

    shr-int/lit8 v1, p2, 0x10

    int-to-short v1, v1

    invoke-static {p0, p1, v0, v1}, Lcrittercism/android/ev;->a(Lcrittercism/android/kl;SSS)V

    .line 669
    return-void
.end method

.method public static a(Lcrittercism/android/kl;SISS)V
    .locals 6

    .prologue
    .line 699
    int-to-short v2, p2

    shr-int/lit8 v0, p2, 0x10

    int-to-short v3, v0

    move-object v0, p0

    move v1, p1

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcrittercism/android/ev;->a(Lcrittercism/android/kl;SSSSS)V

    .line 700
    return-void
.end method

.method public static a(Lcrittercism/android/kl;SS)V
    .locals 0

    .prologue
    .line 603
    invoke-interface {p0, p1}, Lcrittercism/android/kl;->c(I)V

    .line 604
    invoke-interface {p0, p2}, Lcrittercism/android/kl;->c(I)V

    .line 605
    return-void
.end method

.method public static a(Lcrittercism/android/kl;SSS)V
    .locals 0

    .prologue
    .line 617
    invoke-interface {p0, p1}, Lcrittercism/android/kl;->c(I)V

    .line 618
    invoke-interface {p0, p2}, Lcrittercism/android/kl;->c(I)V

    .line 619
    invoke-interface {p0, p3}, Lcrittercism/android/kl;->c(I)V

    .line 620
    return-void
.end method

.method public static a(Lcrittercism/android/kl;SSSSS)V
    .locals 0

    .prologue
    .line 651
    invoke-interface {p0, p1}, Lcrittercism/android/kl;->c(I)V

    .line 652
    invoke-interface {p0, p2}, Lcrittercism/android/kl;->c(I)V

    .line 653
    invoke-interface {p0, p3}, Lcrittercism/android/kl;->c(I)V

    .line 654
    invoke-interface {p0, p4}, Lcrittercism/android/kl;->c(I)V

    .line 655
    invoke-interface {p0, p5}, Lcrittercism/android/kl;->c(I)V

    .line 656
    return-void
.end method

.method public static a(I)Z
    .locals 1

    .prologue
    .line 388
    and-int/lit8 v0, p0, 0xf

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static b(II)I
    .locals 2

    .prologue
    .line 574
    and-int/lit8 v0, p0, 0xf

    if-eq v0, p0, :cond_0

    .line 575
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "low out of range 0..15"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 578
    :cond_0
    and-int/lit8 v0, p1, 0xf

    if-eq v0, p1, :cond_1

    .line 579
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "high out of range 0..15"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 582
    :cond_1
    shl-int/lit8 v0, p1, 0x4

    or-int/2addr v0, p0

    return v0
.end method

.method public static b(Lcrittercism/android/ja;)Ljava/lang/String;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 208
    .line 2124
    iget-object v0, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 209
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x1e

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 211
    const-string v2, "{"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    packed-switch v0, :pswitch_data_0

    .line 223
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 224
    invoke-virtual {v0}, Lcrittercism/android/iz;->e()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 229
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcrittercism/android/iz;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 232
    :cond_0
    invoke-virtual {p0, v4}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    invoke-virtual {v2}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    const-string v2, ".."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    invoke-virtual {v0}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    :goto_0
    :pswitch_0
    const-string v0, "}"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 219
    :pswitch_1
    invoke-virtual {p0, v4}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 213
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static b(I)Z
    .locals 1

    .prologue
    .line 398
    int-to-byte v0, p0

    if-ne v0, p0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static c(I)Z
    .locals 1

    .prologue
    .line 408
    and-int/lit16 v0, p0, 0xff

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static c(Lcrittercism/android/ja;)Z
    .locals 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 439
    .line 6124
    iget-object v2, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v4, v2

    .line 441
    const/4 v2, 0x2

    if-ge v4, v2, :cond_1

    .line 456
    :cond_0
    :goto_0
    return v0

    .line 445
    :cond_1
    invoke-virtual {p0, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v2

    .line 6327
    iget v2, v2, Lcrittercism/android/iz;->a:I

    move v3, v2

    move v2, v1

    .line 448
    :goto_1
    if-ge v2, v4, :cond_0

    .line 449
    invoke-virtual {p0, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v5

    .line 7327
    iget v6, v5, Lcrittercism/android/iz;->a:I

    .line 450
    if-eq v6, v3, :cond_2

    move v0, v1

    .line 451
    goto :goto_0

    .line 453
    :cond_2
    invoke-virtual {v5}, Lcrittercism/android/iz;->e()I

    move-result v5

    add-int/2addr v3, v5

    .line 448
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method public static d(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 309
    check-cast p0, Lcrittercism/android/fh;

    .line 4098
    iget-object v0, p0, Lcrittercism/android/fh;->a:Lcrittercism/android/em;

    invoke-virtual {v0}, Lcrittercism/android/em;->d()I

    move-result v0

    .line 312
    int-to-char v1, v0

    if-ne v0, v1, :cond_0

    invoke-static {v0}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {v0}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static d(I)Z
    .locals 1

    .prologue
    .line 418
    int-to-short v0, p0

    if-ne v0, p0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static e(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 7

    .prologue
    const/4 v1, 0x0

    .line 322
    check-cast p0, Lcrittercism/android/fh;

    .line 323
    invoke-virtual {p0}, Lcrittercism/android/fh;->b()I

    move-result v0

    .line 325
    int-to-short v2, v0

    if-ne v0, v2, :cond_2

    .line 4194
    const/4 v2, 0x5

    new-array v2, v2, [C

    .line 4196
    if-gez v0, :cond_0

    .line 4197
    const/16 v3, 0x2d

    aput-char v3, v2, v1

    .line 4198
    neg-int v0, v0

    :goto_0
    move v6, v1

    move v1, v0

    move v0, v6

    .line 4203
    :goto_1
    const/4 v3, 0x4

    if-ge v0, v3, :cond_1

    .line 4204
    rsub-int/lit8 v3, v0, 0x4

    and-int/lit8 v4, v1, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    aput-char v4, v2, v3

    .line 4205
    shr-int/lit8 v1, v1, 0x4

    .line 4203
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 4200
    :cond_0
    const/16 v3, 0x2b

    aput-char v3, v2, v1

    goto :goto_0

    .line 4208
    :cond_1
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([C)V

    .line 325
    :goto_2
    return-object v0

    :cond_2
    invoke-static {v0}, Lcrittercism/android/kt;->e(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2
.end method

.method public static e(I)Z
    .locals 1

    .prologue
    .line 428
    const v0, 0xffff

    and-int/2addr v0, p0

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static f(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 337
    check-cast p0, Lcrittercism/android/en;

    .line 5107
    iget-object v0, p0, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 340
    instance-of v1, v0, Lcrittercism/android/kd;

    if-eqz v1, :cond_0

    check-cast v0, Lcrittercism/android/kd;

    invoke-virtual {v0}, Lcrittercism/android/kd;->f()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {v0}, Lcrittercism/android/ji;->a_()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static g(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 350
    check-cast p0, Lcrittercism/android/en;

    .line 5132
    iget v0, p0, Lcrittercism/android/en;->b:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    .line 352
    :goto_0
    if-nez v0, :cond_1

    .line 353
    const-string v0, ""

    .line 368
    :goto_1
    return-object v0

    .line 5132
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 356
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 357
    invoke-virtual {p0}, Lcrittercism/android/en;->b()I

    move-result v1

    .line 6107
    iget-object v2, p0, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 359
    invoke-virtual {v2}, Lcrittercism/android/ji;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    const/16 v2, 0x40

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 362
    const/high16 v2, 0x10000

    if-ge v1, v2, :cond_2

    .line 363
    invoke-static {v1}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 365
    :cond_2
    invoke-static {v1}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2
.end method

.method public static h(Lcrittercism/android/ep;)S
    .locals 2

    .prologue
    .line 508
    .line 9176
    iget-object v0, p0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 10097
    iget v0, v0, Lcrittercism/android/er;->a:I

    .line 510
    const/16 v1, 0xff

    if-lt v0, v1, :cond_0

    const v1, 0xffff

    if-le v0, v1, :cond_1

    .line 511
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "extended opcode out of range 255..65535"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 515
    :cond_1
    int-to-short v0, v0

    return v0
.end method


# virtual methods
.method public abstract a()I
.end method

.method public abstract a(Lcrittercism/android/ep;)Ljava/lang/String;
.end method

.method public abstract a(Lcrittercism/android/ep;Z)Ljava/lang/String;
.end method

.method public abstract a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
.end method

.method public a(Lcrittercism/android/fh;)Z
    .locals 1

    .prologue
    .line 162
    const/4 v0, 0x0

    return v0
.end method

.method public abstract b(Lcrittercism/android/ep;)Z
.end method

.method public c(Lcrittercism/android/ep;)Ljava/util/BitSet;
    .locals 1

    .prologue
    .line 145
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    return-object v0
.end method

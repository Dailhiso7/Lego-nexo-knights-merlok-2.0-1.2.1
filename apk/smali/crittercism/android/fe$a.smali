.class final Lcrittercism/android/fe$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcrittercism/android/it$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/fe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field a:Lcrittercism/android/ip;

.field b:Lcrittercism/android/em;

.field final synthetic c:Lcrittercism/android/fe;

.field private final d:Lcrittercism/android/fa;


# direct methods
.method public constructor <init>(Lcrittercism/android/fe;Lcrittercism/android/fa;)V
    .locals 0

    .prologue
    .line 513
    iput-object p1, p0, Lcrittercism/android/fe$a;->c:Lcrittercism/android/fe;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 514
    iput-object p2, p0, Lcrittercism/android/fe$a;->d:Lcrittercism/android/fa;

    .line 515
    return-void
.end method

.method private a()Lcrittercism/android/iz;
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 669
    iget-object v1, p0, Lcrittercism/android/fe$a;->a:Lcrittercism/android/ip;

    .line 11171
    iget v1, v1, Lcrittercism/android/ip;->d:I

    .line 671
    if-gez v1, :cond_1

    .line 681
    :cond_0
    :goto_0
    return-object v0

    .line 675
    :cond_1
    iget-object v2, p0, Lcrittercism/android/fe$a;->c:Lcrittercism/android/fe;

    .line 12049
    iget-object v2, v2, Lcrittercism/android/fe;->a:Lcrittercism/android/jd;

    .line 12073
    iget-object v2, v2, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 675
    invoke-virtual {v2, v1}, Lcrittercism/android/iq;->b(I)Lcrittercism/android/ip;

    move-result-object v1

    .line 12152
    iget-object v1, v1, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    .line 675
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcrittercism/android/iu;->a(I)Lcrittercism/android/it;

    move-result-object v1

    .line 13125
    iget-object v2, v1, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 13313
    iget v2, v2, Lcrittercism/android/jc;->a:I

    .line 678
    const/16 v3, 0x38

    if-ne v2, v3, :cond_0

    .line 14144
    iget-object v0, v1, Lcrittercism/android/it;->d:Lcrittercism/android/iz;

    goto :goto_0
.end method

.method private a(Lcrittercism/android/ep;)V
    .locals 1

    .prologue
    .line 796
    iget-object v0, p0, Lcrittercism/android/fe$a;->d:Lcrittercism/android/fa;

    invoke-virtual {v0, p1}, Lcrittercism/android/fa;->a(Lcrittercism/android/ep;)V

    .line 797
    return-void
.end method


# virtual methods
.method public final a(Lcrittercism/android/ix;)V
    .locals 6

    .prologue
    .line 579
    .line 5134
    iget-object v1, p1, Lcrittercism/android/it;->c:Lcrittercism/android/jf;

    .line 580
    invoke-static {p1}, Lcrittercism/android/fd;->a(Lcrittercism/android/it;)Lcrittercism/android/er;

    move-result-object v2

    .line 6125
    iget-object v0, p1, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 6313
    iget v3, v0, Lcrittercism/android/jc;->a:I

    .line 6350
    iget v0, v0, Lcrittercism/android/jc;->c:I

    .line 585
    const/4 v4, 0x1

    if-eq v0, v4, :cond_0

    .line 586
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "shouldn\'t happen"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 589
    :cond_0
    const/4 v0, 0x3

    if-ne v3, v0, :cond_2

    .line 590
    iget-object v0, p0, Lcrittercism/android/fe$a;->c:Lcrittercism/android/fe;

    .line 7049
    iget-boolean v0, v0, Lcrittercism/android/fe;->h:Z

    .line 590
    if-nez v0, :cond_1

    .line 7144
    iget-object v3, p1, Lcrittercism/android/it;->d:Lcrittercism/android/iz;

    .line 8061
    iget-object v0, p1, Lcrittercism/android/ir;->a:Lcrittercism/android/ji;

    .line 597
    check-cast v0, Lcrittercism/android/jt;

    .line 9079
    iget v0, v0, Lcrittercism/android/jv;->h:I

    .line 599
    iget-object v4, p0, Lcrittercism/android/fe$a;->c:Lcrittercism/android/fe;

    .line 10049
    iget v4, v4, Lcrittercism/android/fe;->e:I

    .line 599
    iget-object v5, p0, Lcrittercism/android/fe$a;->c:Lcrittercism/android/fe;

    .line 11049
    iget v5, v5, Lcrittercism/android/fe;->g:I

    .line 599
    sub-int/2addr v4, v5

    add-int/2addr v0, v4

    invoke-virtual {v3}, Lcrittercism/android/iz;->b()Lcrittercism/android/ki;

    move-result-object v4

    invoke-static {v0, v4}, Lcrittercism/android/iz;->a(ILcrittercism/android/kj;)Lcrittercism/android/iz;

    move-result-object v0

    .line 602
    new-instance v4, Lcrittercism/android/ff;

    invoke-static {v3, v0}, Lcrittercism/android/ja;->a(Lcrittercism/android/iz;Lcrittercism/android/iz;)Lcrittercism/android/ja;

    move-result-object v0

    invoke-direct {v4, v2, v1, v0}, Lcrittercism/android/ff;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    .line 604
    invoke-direct {p0, v4}, Lcrittercism/android/fe$a;->a(Lcrittercism/android/ep;)V

    .line 612
    :cond_1
    :goto_0
    return-void

    .line 608
    :cond_2
    invoke-static {p1}, Lcrittercism/android/fe;->a(Lcrittercism/android/it;)Lcrittercism/android/ja;

    move-result-object v0

    .line 609
    new-instance v3, Lcrittercism/android/en;

    .line 11061
    iget-object v4, p1, Lcrittercism/android/ir;->a:Lcrittercism/android/ji;

    .line 609
    invoke-direct {v3, v2, v1, v0, v4}, Lcrittercism/android/en;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/ji;)V

    .line 610
    invoke-direct {p0, v3}, Lcrittercism/android/fe$a;->a(Lcrittercism/android/ep;)V

    goto :goto_0
.end method

.method public final a(Lcrittercism/android/iy;)V
    .locals 6

    .prologue
    .line 531
    .line 1125
    iget-object v0, p1, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 1313
    iget v1, v0, Lcrittercism/android/jc;->a:I

    .line 532
    const/16 v2, 0x36

    if-ne v1, v2, :cond_1

    .line 575
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 2313
    :cond_1
    iget v1, v0, Lcrittercism/android/jc;->a:I

    .line 539
    const/16 v2, 0x38

    if-eq v1, v2, :cond_0

    .line 3134
    iget-object v1, p1, Lcrittercism/android/it;->c:Lcrittercism/android/jf;

    .line 545
    invoke-static {p1}, Lcrittercism/android/fd;->a(Lcrittercism/android/it;)Lcrittercism/android/er;

    move-result-object v2

    .line 3350
    iget v0, v0, Lcrittercism/android/jc;->c:I

    .line 548
    packed-switch v0, :pswitch_data_0

    .line 570
    :pswitch_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "shouldn\'t happen"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 552
    :pswitch_2
    new-instance v0, Lcrittercism/android/ff;

    invoke-static {p1}, Lcrittercism/android/fe;->a(Lcrittercism/android/it;)Lcrittercism/android/ja;

    move-result-object v3

    invoke-direct {v0, v2, v1, v3}, Lcrittercism/android/ff;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    .line 574
    :goto_1
    invoke-direct {p0, v0}, Lcrittercism/android/fe$a;->a(Lcrittercism/android/ep;)V

    goto :goto_0

    .line 564
    :pswitch_3
    iget-object v0, p0, Lcrittercism/android/fe$a;->a:Lcrittercism/android/ip;

    .line 4161
    iget-object v0, v0, Lcrittercism/android/ip;->c:Lcrittercism/android/kv;

    .line 564
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcrittercism/android/kv;->a(I)I

    move-result v3

    .line 565
    new-instance v0, Lcrittercism/android/fh;

    invoke-static {p1}, Lcrittercism/android/fe;->a(Lcrittercism/android/it;)Lcrittercism/android/ja;

    move-result-object v4

    iget-object v5, p0, Lcrittercism/android/fe$a;->c:Lcrittercism/android/fe;

    .line 5049
    iget-object v5, v5, Lcrittercism/android/fe;->c:Lcrittercism/android/ei;

    .line 5077
    iget-object v5, v5, Lcrittercism/android/ei;->a:[Lcrittercism/android/em;

    aget-object v3, v5, v3

    .line 565
    invoke-direct {v0, v2, v1, v4, v3}, Lcrittercism/android/fh;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/em;)V

    goto :goto_1

    .line 548
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_3
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public final a(Lcrittercism/android/jg;)V
    .locals 10

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 687
    .line 15134
    iget-object v3, p1, Lcrittercism/android/it;->c:Lcrittercism/android/jf;

    .line 688
    invoke-static {p1}, Lcrittercism/android/fd;->a(Lcrittercism/android/it;)Lcrittercism/android/er;

    move-result-object v4

    .line 16125
    iget-object v5, p1, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 17061
    iget-object v6, p1, Lcrittercism/android/ir;->a:Lcrittercism/android/ji;

    .line 17350
    iget v2, v5, Lcrittercism/android/jc;->c:I

    .line 692
    const/4 v7, 0x6

    if-eq v2, v7, :cond_0

    .line 693
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "shouldn\'t happen"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 696
    :cond_0
    iget-object v2, p0, Lcrittercism/android/fe$a;->b:Lcrittercism/android/em;

    invoke-direct {p0, v2}, Lcrittercism/android/fe$a;->a(Lcrittercism/android/ep;)V

    .line 17359
    iget-boolean v2, v5, Lcrittercism/android/jc;->d:Z

    .line 698
    if-eqz v2, :cond_1

    .line 18182
    iget-object v0, p1, Lcrittercism/android/it;->e:Lcrittercism/android/ja;

    .line 700
    new-instance v1, Lcrittercism/android/en;

    invoke-direct {v1, v4, v3, v0, v6}, Lcrittercism/android/en;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/ji;)V

    .line 702
    invoke-direct {p0, v1}, Lcrittercism/android/fe$a;->a(Lcrittercism/android/ep;)V

    .line 736
    :goto_0
    return-void

    .line 704
    :cond_1
    invoke-direct {p0}, Lcrittercism/android/fe$a;->a()Lcrittercism/android/iz;

    move-result-object v7

    .line 19049
    invoke-static {p1, v7}, Lcrittercism/android/fe;->a(Lcrittercism/android/it;Lcrittercism/android/iz;)Lcrittercism/android/ja;

    move-result-object v8

    .line 19125
    iget-boolean v2, v4, Lcrittercism/android/er;->e:Z

    .line 709
    if-nez v2, :cond_2

    .line 19313
    iget v2, v5, Lcrittercism/android/jc;->a:I

    .line 709
    const/16 v9, 0x2b

    if-ne v2, v9, :cond_3

    :cond_2
    move v2, v0

    .line 712
    :goto_1
    if-eqz v7, :cond_4

    :goto_2
    if-eq v2, v0, :cond_5

    .line 713
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Insn with result/move-result-pseudo mismatch "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    move v2, v1

    .line 709
    goto :goto_1

    :cond_4
    move v0, v1

    .line 712
    goto :goto_2

    .line 20313
    :cond_5
    iget v0, v5, Lcrittercism/android/jc;->a:I

    .line 718
    const/16 v1, 0x29

    if-ne v0, v1, :cond_6

    .line 21097
    iget v0, v4, Lcrittercism/android/er;->a:I

    .line 718
    const/16 v1, 0x23

    if-eq v0, v1, :cond_6

    .line 725
    new-instance v0, Lcrittercism/android/ff;

    invoke-direct {v0, v4, v3, v8}, Lcrittercism/android/ff;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    .line 734
    :goto_3
    invoke-direct {p0, v0}, Lcrittercism/android/fe$a;->a(Lcrittercism/android/ep;)V

    goto :goto_0

    .line 731
    :cond_6
    new-instance v0, Lcrittercism/android/en;

    invoke-direct {v0, v4, v3, v8, v6}, Lcrittercism/android/en;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/ji;)V

    goto :goto_3
.end method

.method public final a(Lcrittercism/android/jh;)V
    .locals 5

    .prologue
    .line 740
    .line 21134
    iget-object v1, p1, Lcrittercism/android/it;->c:Lcrittercism/android/jf;

    .line 741
    invoke-static {p1}, Lcrittercism/android/fd;->a(Lcrittercism/android/it;)Lcrittercism/android/er;

    move-result-object v2

    .line 22125
    iget-object v0, p1, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 22350
    iget v0, v0, Lcrittercism/android/jc;->c:I

    .line 745
    const/4 v3, 0x6

    if-eq v0, v3, :cond_0

    .line 746
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "shouldn\'t happen"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 749
    :cond_0
    invoke-direct {p0}, Lcrittercism/android/fe$a;->a()Lcrittercism/android/iz;

    move-result-object v3

    .line 23125
    iget-boolean v4, v2, Lcrittercism/android/er;->e:Z

    .line 751
    if-eqz v3, :cond_1

    const/4 v0, 0x1

    :goto_0
    if-eq v4, v0, :cond_2

    .line 752
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Insn with result/move-result-pseudo mismatch"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 751
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .line 756
    :cond_2
    iget-object v0, p0, Lcrittercism/android/fe$a;->b:Lcrittercism/android/em;

    invoke-direct {p0, v0}, Lcrittercism/android/fe$a;->a(Lcrittercism/android/ep;)V

    .line 758
    new-instance v0, Lcrittercism/android/ff;

    .line 24049
    invoke-static {p1, v3}, Lcrittercism/android/fe;->a(Lcrittercism/android/it;Lcrittercism/android/iz;)Lcrittercism/android/ja;

    move-result-object v3

    .line 758
    invoke-direct {v0, v2, v1, v3}, Lcrittercism/android/ff;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    .line 761
    invoke-direct {p0, v0}, Lcrittercism/android/fe$a;->a(Lcrittercism/android/ep;)V

    .line 762
    return-void
.end method

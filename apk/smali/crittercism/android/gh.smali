.class public final Lcrittercism/android/gh;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 37
    new-instance v0, Lcrittercism/android/gh;

    invoke-direct {v0}, Lcrittercism/android/gh;-><init>()V

    sput-object v0, Lcrittercism/android/gh;->b:Lcrittercism/android/ev;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 43
    invoke-direct {p0}, Lcrittercism/android/ev;-><init>()V

    .line 45
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .prologue
    .line 67
    const/4 v0, 0x4

    return v0
.end method

.method public final a(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 50
    .line 1194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcrittercism/android/gh;->f(Lcrittercism/android/ep;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/ep;Z)Ljava/lang/String;
    .locals 1

    .prologue
    .line 57
    if-eqz p2, :cond_0

    .line 58
    invoke-static {p1}, Lcrittercism/android/gh;->g(Lcrittercism/android/ep;)Ljava/lang/String;

    move-result-object v0

    .line 60
    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public final a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
    .locals 4

    .prologue
    .line 139
    .line 10194
    iget-object v1, p2, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    move-object v0, p2

    .line 140
    check-cast v0, Lcrittercism/android/en;

    invoke-virtual {v0}, Lcrittercism/android/en;->b()I

    move-result v0

    .line 142
    invoke-static {p2}, Lcrittercism/android/gh;->h(Lcrittercism/android/ep;)S

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v1

    .line 10327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 142
    int-to-short v1, v1

    .line 10683
    int-to-short v3, v0

    shr-int/lit8 v0, v0, 0x10

    int-to-short v0, v0

    .line 11633
    invoke-interface {p1, v2}, Lcrittercism/android/kl;->c(I)V

    .line 11634
    invoke-interface {p1, v3}, Lcrittercism/android/kl;->c(I)V

    .line 11635
    invoke-interface {p1, v0}, Lcrittercism/android/kl;->c(I)V

    .line 11636
    invoke-interface {p1, v1}, Lcrittercism/android/kl;->c(I)V

    .line 143
    return-void
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 73
    sget-boolean v0, Lcrittercism/android/gh;->a:Z

    if-nez v0, :cond_0

    move v0, v1

    .line 112
    :goto_0
    return v0

    .line 77
    :cond_0
    instance-of v0, p1, Lcrittercism/android/en;

    if-nez v0, :cond_1

    move v0, v1

    .line 78
    goto :goto_0

    .line 2194
    :cond_1
    iget-object v3, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 3124
    iget-object v0, v3, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 84
    packed-switch v0, :pswitch_data_0

    move v0, v1

    .line 101
    goto :goto_0

    .line 86
    :pswitch_0
    invoke-virtual {v3, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 5327
    :cond_2
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 105
    invoke-static {v0}, Lcrittercism/android/gh;->e(I)Z

    move-result v0

    if-nez v0, :cond_3

    move v0, v1

    .line 106
    goto :goto_0

    .line 94
    :pswitch_1
    invoke-virtual {v3, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 3327
    iget v4, v0, Lcrittercism/android/iz;->a:I

    .line 95
    invoke-virtual {v3, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v3

    .line 4327
    iget v3, v3, Lcrittercism/android/iz;->a:I

    .line 95
    if-eq v4, v3, :cond_2

    move v0, v1

    .line 96
    goto :goto_0

    .line 109
    :cond_3
    check-cast p1, Lcrittercism/android/en;

    .line 6107
    iget-object v0, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 112
    instance-of v3, v0, Lcrittercism/android/ke;

    if-nez v3, :cond_4

    instance-of v0, v0, Lcrittercism/android/jr;

    if-eqz v0, :cond_5

    :cond_4
    move v0, v2

    goto :goto_0

    :cond_5
    move v0, v1

    goto :goto_0

    .line 84
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final c(Lcrittercism/android/ep;)Ljava/util/BitSet;
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 119
    .line 6194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 7124
    iget-object v1, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v1, v1

    .line 121
    new-instance v2, Ljava/util/BitSet;

    invoke-direct {v2, v1}, Ljava/util/BitSet;-><init>(I)V

    .line 122
    invoke-virtual {v0, v4}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v3

    .line 7327
    iget v3, v3, Lcrittercism/android/iz;->a:I

    .line 122
    invoke-static {v3}, Lcrittercism/android/gh;->c(I)Z

    move-result v3

    .line 124
    if-ne v1, v5, :cond_1

    .line 125
    invoke-virtual {v2, v4, v3}, Ljava/util/BitSet;->set(IZ)V

    .line 133
    :cond_0
    :goto_0
    return-object v2

    .line 127
    :cond_1
    invoke-virtual {v0, v4}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v1

    .line 8327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 127
    invoke-virtual {v0, v5}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 9327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 127
    if-ne v1, v0, :cond_0

    .line 128
    invoke-virtual {v2, v4, v3}, Ljava/util/BitSet;->set(IZ)V

    .line 129
    invoke-virtual {v2, v5, v3}, Ljava/util/BitSet;->set(IZ)V

    goto :goto_0
.end method

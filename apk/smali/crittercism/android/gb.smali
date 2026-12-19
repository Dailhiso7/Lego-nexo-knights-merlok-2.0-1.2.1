.class public final Lcrittercism/android/gb;
.super Lcrittercism/android/ev;


# static fields
.field public static final b:Lcrittercism/android/ev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 38
    new-instance v0, Lcrittercism/android/gb;

    invoke-direct {v0}, Lcrittercism/android/gb;-><init>()V

    sput-object v0, Lcrittercism/android/gb;->b:Lcrittercism/android/ev;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 44
    invoke-direct {p0}, Lcrittercism/android/ev;-><init>()V

    .line 46
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .prologue
    .line 68
    const/4 v0, 0x3

    return v0
.end method

.method public final a(Lcrittercism/android/ep;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 51
    .line 1194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 52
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

    invoke-static {p1}, Lcrittercism/android/gb;->f(Lcrittercism/android/ep;)Ljava/lang/String;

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
    .line 58
    if-eqz p2, :cond_0

    .line 59
    invoke-static {p1}, Lcrittercism/android/gb;->g(Lcrittercism/android/ep;)Ljava/lang/String;

    move-result-object v0

    .line 61
    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public final a(Lcrittercism/android/kl;Lcrittercism/android/ep;)V
    .locals 3

    .prologue
    .line 137
    .line 10194
    iget-object v1, p2, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    move-object v0, p2

    .line 138
    check-cast v0, Lcrittercism/android/en;

    invoke-virtual {v0}, Lcrittercism/android/en;->b()I

    move-result v0

    .line 140
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v1

    .line 10327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 140
    invoke-static {p2, v1}, Lcrittercism/android/gb;->a(Lcrittercism/android/ep;I)S

    move-result v1

    invoke-static {p1, v1, v0}, Lcrittercism/android/gb;->a(Lcrittercism/android/kl;SI)V

    .line 141
    return-void
.end method

.method public final b(Lcrittercism/android/ep;)Z
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 74
    instance-of v0, p1, Lcrittercism/android/en;

    if-nez v0, :cond_0

    move v0, v1

    .line 109
    :goto_0
    return v0

    .line 2194
    :cond_0
    iget-object v3, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 3124
    iget-object v0, v3, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 81
    packed-switch v0, :pswitch_data_0

    move v0, v1

    .line 98
    goto :goto_0

    .line 83
    :pswitch_0
    invoke-virtual {v3, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 5327
    :cond_1
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 102
    invoke-static {v0}, Lcrittercism/android/gb;->c(I)Z

    move-result v0

    if-nez v0, :cond_2

    move v0, v1

    .line 103
    goto :goto_0

    .line 91
    :pswitch_1
    invoke-virtual {v3, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 3327
    iget v4, v0, Lcrittercism/android/iz;->a:I

    .line 92
    invoke-virtual {v3, v2}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v3

    .line 4327
    iget v3, v3, Lcrittercism/android/iz;->a:I

    .line 92
    if-eq v4, v3, :cond_1

    move v0, v1

    .line 93
    goto :goto_0

    .line 106
    :cond_2
    check-cast p1, Lcrittercism/android/en;

    .line 6107
    iget-object v0, p1, Lcrittercism/android/en;->a:Lcrittercism/android/ji;

    .line 109
    instance-of v3, v0, Lcrittercism/android/ke;

    if-nez v3, :cond_3

    instance-of v3, v0, Lcrittercism/android/jr;

    if-nez v3, :cond_3

    instance-of v0, v0, Lcrittercism/android/kd;

    if-eqz v0, :cond_4

    :cond_3
    move v0, v2

    goto :goto_0

    :cond_4
    move v0, v1

    goto :goto_0

    .line 81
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

    .line 117
    .line 6194
    iget-object v0, p1, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 7124
    iget-object v1, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v1, v1

    .line 119
    new-instance v2, Ljava/util/BitSet;

    invoke-direct {v2, v1}, Ljava/util/BitSet;-><init>(I)V

    .line 120
    invoke-virtual {v0, v4}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v3

    .line 7327
    iget v3, v3, Lcrittercism/android/iz;->a:I

    .line 120
    invoke-static {v3}, Lcrittercism/android/gb;->c(I)Z

    move-result v3

    .line 122
    if-ne v1, v5, :cond_1

    .line 123
    invoke-virtual {v2, v4, v3}, Ljava/util/BitSet;->set(IZ)V

    .line 131
    :cond_0
    :goto_0
    return-object v2

    .line 125
    :cond_1
    invoke-virtual {v0, v4}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v1

    .line 8327
    iget v1, v1, Lcrittercism/android/iz;->a:I

    .line 125
    invoke-virtual {v0, v5}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v0

    .line 9327
    iget v0, v0, Lcrittercism/android/iz;->a:I

    .line 125
    if-ne v1, v0, :cond_0

    .line 126
    invoke-virtual {v2, v4, v3}, Ljava/util/BitSet;->set(IZ)V

    .line 127
    invoke-virtual {v2, v5, v3}, Ljava/util/BitSet;->set(IZ)V

    goto :goto_0
.end method

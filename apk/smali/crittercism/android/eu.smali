.class public final Lcrittercism/android/eu;
.super Lcrittercism/android/fi;


# instance fields
.field private a:[Lcrittercism/android/ff;


# direct methods
.method public constructor <init>(Lcrittercism/android/jf;Lcrittercism/android/ja;)V
    .locals 2

    .prologue
    .line 45
    invoke-direct {p0, p1, p2}, Lcrittercism/android/fi;-><init>(Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    .line 1124
    iget-object v0, p2, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 47
    if-nez v0, :cond_0

    .line 48
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "registers.size() == 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 51
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcrittercism/android/eu;->a:[Lcrittercism/android/ff;

    .line 52
    return-void
.end method

.method private static a(Lcrittercism/android/iz;I)Lcrittercism/android/ff;
    .locals 2

    .prologue
    .line 143
    sget-object v0, Lcrittercism/android/jf;->a:Lcrittercism/android/jf;

    invoke-virtual {p0}, Lcrittercism/android/iz;->b()Lcrittercism/android/ki;

    move-result-object v1

    invoke-static {p1, v1}, Lcrittercism/android/iz;->a(ILcrittercism/android/kj;)Lcrittercism/android/iz;

    move-result-object v1

    invoke-static {v0, v1, p0}, Lcrittercism/android/ep;->a(Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/iz;)Lcrittercism/android/ff;

    move-result-object v0

    return-object v0
.end method

.method private b()V
    .locals 7

    .prologue
    const/4 v0, 0x0

    .line 83
    iget-object v1, p0, Lcrittercism/android/eu;->a:[Lcrittercism/android/ff;

    if-eqz v1, :cond_1

    .line 97
    :cond_0
    return-void

    .line 1194
    :cond_1
    iget-object v2, p0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 2124
    iget-object v1, v2, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v3, v1

    .line 90
    new-array v1, v3, [Lcrittercism/android/ff;

    iput-object v1, p0, Lcrittercism/android/eu;->a:[Lcrittercism/android/ff;

    move v1, v0

    .line 92
    :goto_0
    if-ge v1, v3, :cond_0

    .line 93
    invoke-virtual {v2, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v4

    .line 94
    iget-object v5, p0, Lcrittercism/android/eu;->a:[Lcrittercism/android/ff;

    invoke-static {v4, v0}, Lcrittercism/android/eu;->a(Lcrittercism/android/iz;I)Lcrittercism/android/ff;

    move-result-object v6

    aput-object v6, v5, v1

    .line 95
    invoke-virtual {v4}, Lcrittercism/android/iz;->e()I

    move-result v4

    add-int/2addr v0, v4

    .line 92
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method


# virtual methods
.method public final a(Lcrittercism/android/ja;)Lcrittercism/android/ep;
    .locals 2

    .prologue
    .line 102
    new-instance v0, Lcrittercism/android/eu;

    .line 2185
    iget-object v1, p0, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 102
    invoke-direct {v0, v1, p1}, Lcrittercism/android/eu;-><init>(Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    return-object v0
.end method

.method protected final a()Ljava/lang/String;
    .locals 1

    .prologue
    .line 108
    const/4 v0, 0x0

    return-object v0
.end method

.method protected final a(Z)Ljava/lang/String;
    .locals 8

    .prologue
    const/4 v0, 0x0

    .line 114
    .line 2194
    iget-object v2, p0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 3124
    iget-object v1, v2, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v3, v1

    .line 116
    new-instance v4, Ljava/lang/StringBuffer;

    const/16 v1, 0x64

    invoke-direct {v4, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    move v1, v0

    .line 118
    :goto_0
    if-ge v1, v3, :cond_1

    .line 119
    invoke-virtual {v2, v1}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v5

    .line 120
    invoke-static {v5, v0}, Lcrittercism/android/eu;->a(Lcrittercism/android/iz;I)Lcrittercism/android/ff;

    move-result-object v6

    .line 122
    if-eqz v1, :cond_0

    .line 123
    const/16 v7, 0xa

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 126
    :cond_0
    invoke-virtual {v6, p1}, Lcrittercism/android/ff;->a(Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 128
    invoke-virtual {v5}, Lcrittercism/android/iz;->e()I

    move-result v5

    add-int/2addr v0, v5

    .line 118
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 131
    :cond_1
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcrittercism/android/kl;)V
    .locals 4

    .prologue
    .line 71
    invoke-direct {p0}, Lcrittercism/android/eu;->b()V

    .line 73
    iget-object v1, p0, Lcrittercism/android/eu;->a:[Lcrittercism/android/ff;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_0

    aget-object v3, v1, v0

    .line 74
    invoke-virtual {v3, p1}, Lcrittercism/android/ff;->a(Lcrittercism/android/kl;)V

    .line 73
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 76
    :cond_0
    return-void
.end method

.method public final f()I
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 57
    .line 59
    invoke-direct {p0}, Lcrittercism/android/eu;->b()V

    .line 61
    iget-object v2, p0, Lcrittercism/android/eu;->a:[Lcrittercism/android/ff;

    array-length v3, v2

    move v1, v0

    :goto_0
    if-ge v0, v3, :cond_0

    aget-object v4, v2, v0

    .line 62
    invoke-virtual {v4}, Lcrittercism/android/ff;->f()I

    move-result v4

    add-int/2addr v1, v4

    .line 61
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 65
    :cond_0
    return v1
.end method

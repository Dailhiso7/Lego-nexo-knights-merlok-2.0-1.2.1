.class public final Lcrittercism/android/eq;
.super Lcrittercism/android/ks;


# instance fields
.field public final a:I


# direct methods
.method private constructor <init>(II)V
    .locals 0

    .prologue
    .line 75
    invoke-direct {p0, p1}, Lcrittercism/android/ks;-><init>(I)V

    .line 76
    iput p2, p0, Lcrittercism/android/eq;->a:I

    .line 77
    return-void
.end method

.method public static a(Ljava/util/ArrayList;I)Lcrittercism/android/eq;
    .locals 5

    .prologue
    const/4 v2, 0x0

    .line 58
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 59
    new-instance v4, Lcrittercism/android/eq;

    invoke-direct {v4, v3, p1}, Lcrittercism/android/eq;-><init>(II)V

    move v1, v2

    .line 61
    :goto_0
    if-ge v1, v3, :cond_0

    .line 62
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 1098
    invoke-virtual {v4, v1, v0}, Lcrittercism/android/eq;->a(ILjava/lang/Object;)V

    .line 61
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 2049
    :cond_0
    iput-boolean v2, v4, Lcrittercism/android/kz;->L:Z

    .line 66
    return-object v4
.end method


# virtual methods
.method public final a(I)Lcrittercism/android/ep;
    .locals 1

    .prologue
    .line 88
    invoke-virtual {p0, p1}, Lcrittercism/android/eq;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    return-object v0
.end method

.method public final a(Lcrittercism/android/kl;)V
    .locals 9

    .prologue
    const/4 v1, 0x0

    .line 126
    invoke-interface {p1}, Lcrittercism/android/kl;->f()I

    move-result v3

    .line 3124
    iget-object v0, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v4, v0

    .line 129
    invoke-interface {p1}, Lcrittercism/android/kl;->a()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 130
    invoke-interface {p1}, Lcrittercism/android/kl;->b()Z

    move-result v5

    move v2, v1

    .line 132
    :goto_0
    if-ge v2, v4, :cond_4

    .line 133
    invoke-virtual {p0, v2}, Lcrittercism/android/eq;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 134
    invoke-virtual {v0}, Lcrittercism/android/ep;->f()I

    move-result v6

    mul-int/lit8 v6, v6, 0x2

    .line 137
    if-nez v6, :cond_0

    if-eqz v5, :cond_2

    .line 138
    :cond_0
    const-string v7, "  "

    invoke-interface {p1}, Lcrittercism/android/kl;->d()I

    move-result v8

    invoke-virtual {v0, v7, v8}, Lcrittercism/android/ep;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 144
    :goto_1
    if-eqz v0, :cond_3

    .line 145
    invoke-interface {p1, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 132
    :cond_1
    :goto_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    .line 141
    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    .line 146
    :cond_3
    if-eqz v6, :cond_1

    .line 147
    const-string v0, ""

    invoke-interface {p1, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    goto :goto_2

    .line 152
    :cond_4
    :goto_3
    if-ge v1, v4, :cond_5

    .line 153
    invoke-virtual {p0, v1}, Lcrittercism/android/eq;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ep;

    .line 155
    :try_start_0
    invoke-virtual {v0, p1}, Lcrittercism/android/ep;->a(Lcrittercism/android/kl;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    .line 157
    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "...while writing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcrittercism/android/kr;->a(Ljava/lang/Throwable;Ljava/lang/String;)Lcrittercism/android/kr;

    move-result-object v0

    throw v0

    .line 163
    :cond_5
    invoke-interface {p1}, Lcrittercism/android/kl;->f()I

    move-result v0

    sub-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x2

    .line 164
    invoke-virtual {p0}, Lcrittercism/android/eq;->b()I

    move-result v1

    if-eq v0, v1, :cond_6

    .line 165
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "write length mismatch; expected "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcrittercism/android/eq;->b()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " but actually wrote "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 168
    :cond_6
    return-void
.end method

.method public final b()I
    .locals 2

    .prologue
    .line 109
    .line 2124
    iget-object v0, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 111
    if-nez v0, :cond_0

    .line 112
    const/4 v0, 0x0

    .line 116
    :goto_0
    return v0

    .line 115
    :cond_0
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcrittercism/android/eq;->a(I)Lcrittercism/android/ep;

    move-result-object v0

    .line 2381
    invoke-virtual {v0}, Lcrittercism/android/ep;->d()I

    move-result v1

    invoke-virtual {v0}, Lcrittercism/android/ep;->f()I

    move-result v0

    add-int/2addr v0, v1

    .line 116
    goto :goto_0
.end method

.class public final Lcrittercism/android/kv;
.super Lcrittercism/android/kz;


# static fields
.field public static final a:Lcrittercism/android/kv;


# instance fields
.field public b:I

.field private c:[I

.field private d:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 26
    new-instance v0, Lcrittercism/android/kv;

    invoke-direct {v0, v1}, Lcrittercism/android/kv;-><init>(I)V

    .line 38
    sput-object v0, Lcrittercism/android/kv;->a:Lcrittercism/android/kv;

    .line 2049
    iput-boolean v1, v0, Lcrittercism/android/kz;->L:Z

    .line 39
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 75
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcrittercism/android/kv;-><init>(I)V

    .line 76
    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 84
    invoke-direct {p0, v1}, Lcrittercism/android/kz;-><init>(Z)V

    .line 87
    :try_start_0
    new-array v0, p1, [I

    iput-object v0, p0, Lcrittercism/android/kv;->c:[I
    :try_end_0
    .catch Ljava/lang/NegativeArraySizeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    const/4 v0, 0x0

    iput v0, p0, Lcrittercism/android/kv;->b:I

    .line 94
    iput-boolean v1, p0, Lcrittercism/android/kv;->d:Z

    .line 95
    return-void

    .line 90
    :catch_0
    move-exception v0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "size < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final a(I)I
    .locals 2

    .prologue
    .line 172
    iget v0, p0, Lcrittercism/android/kv;->b:I

    if-lt p1, v0, :cond_0

    .line 173
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    const-string v1, "n >= size()"

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 177
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcrittercism/android/kv;->c:[I

    aget v0, v0, p1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 180
    :catch_0
    move-exception v0

    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    const-string v1, "n < 0"

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final a()V
    .locals 3

    .prologue
    .line 358
    invoke-virtual {p0}, Lcrittercism/android/kv;->f()V

    .line 360
    iget-boolean v0, p0, Lcrittercism/android/kv;->d:Z

    if-nez v0, :cond_0

    .line 361
    iget-object v0, p0, Lcrittercism/android/kv;->c:[I

    const/4 v1, 0x0

    iget v2, p0, Lcrittercism/android/kv;->b:I

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->sort([III)V

    .line 362
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcrittercism/android/kv;->d:Z

    .line 364
    :cond_0
    return-void
.end method

.method public final a(II)V
    .locals 2

    .prologue
    .line 191
    invoke-virtual {p0}, Lcrittercism/android/kv;->f()V

    .line 193
    iget v0, p0, Lcrittercism/android/kv;->b:I

    if-lt p1, v0, :cond_0

    .line 194
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    const-string v1, "n >= size()"

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 198
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcrittercism/android/kv;->c:[I

    aput p2, v0, p1

    .line 199
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcrittercism/android/kv;->d:Z
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 206
    :cond_1
    return-void

    .line 202
    :catch_0
    move-exception v0

    if-gez p1, :cond_1

    .line 203
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "n < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b(I)V
    .locals 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 215
    invoke-virtual {p0}, Lcrittercism/android/kv;->f()V

    .line 1272
    iget v2, p0, Lcrittercism/android/kv;->b:I

    iget-object v3, p0, Lcrittercism/android/kv;->c:[I

    array-length v3, v3

    if-ne v2, v3, :cond_0

    .line 1274
    iget v2, p0, Lcrittercism/android/kv;->b:I

    mul-int/lit8 v2, v2, 0x3

    div-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0xa

    new-array v2, v2, [I

    .line 1275
    iget-object v3, p0, Lcrittercism/android/kv;->c:[I

    iget v4, p0, Lcrittercism/android/kv;->b:I

    invoke-static {v3, v1, v2, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1276
    iput-object v2, p0, Lcrittercism/android/kv;->c:[I

    .line 219
    :cond_0
    iget-object v2, p0, Lcrittercism/android/kv;->c:[I

    iget v3, p0, Lcrittercism/android/kv;->b:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcrittercism/android/kv;->b:I

    aput p1, v2, v3

    .line 221
    iget-boolean v2, p0, Lcrittercism/android/kv;->d:Z

    if-eqz v2, :cond_1

    iget v2, p0, Lcrittercism/android/kv;->b:I

    if-le v2, v0, :cond_1

    .line 222
    iget-object v2, p0, Lcrittercism/android/kv;->c:[I

    iget v3, p0, Lcrittercism/android/kv;->b:I

    add-int/lit8 v3, v3, -0x2

    aget v2, v2, v3

    if-lt p1, v2, :cond_2

    :goto_0
    iput-boolean v0, p0, Lcrittercism/android/kv;->d:Z

    .line 224
    :cond_1
    return-void

    :cond_2
    move v0, v1

    .line 222
    goto :goto_0
.end method

.method public final c(I)I
    .locals 5

    .prologue
    .line 393
    iget v1, p0, Lcrittercism/android/kv;->b:I

    .line 395
    iget-boolean v0, p0, Lcrittercism/android/kv;->d:Z

    if-nez v0, :cond_3

    .line 397
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_2

    .line 398
    iget-object v2, p0, Lcrittercism/android/kv;->c:[I

    aget v2, v2, v0

    if-ne v2, p1, :cond_1

    .line 435
    :cond_0
    :goto_1
    return v0

    .line 397
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 403
    :cond_2
    neg-int v0, v1

    goto :goto_1

    .line 413
    :cond_3
    const/4 v2, -0x1

    move v0, v1

    move v3, v2

    .line 416
    :goto_2
    add-int/lit8 v2, v3, 0x1

    if-le v0, v2, :cond_5

    .line 422
    sub-int v2, v0, v3

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v3

    .line 423
    iget-object v4, p0, Lcrittercism/android/kv;->c:[I

    aget v4, v4, v2

    .line 425
    if-gt p1, v4, :cond_4

    move v0, v2

    .line 426
    goto :goto_2

    :cond_4
    move v3, v2

    .line 430
    goto :goto_2

    .line 432
    :cond_5
    if-eq v0, v1, :cond_6

    .line 433
    iget-object v1, p0, Lcrittercism/android/kv;->c:[I

    aget v1, v1, v0

    if-eq p1, v1, :cond_0

    neg-int v0, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 435
    :cond_6
    neg-int v0, v1

    add-int/lit8 v0, v0, -0x1

    goto :goto_1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "other"    # Ljava/lang/Object;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 112
    if-ne p1, p0, :cond_1

    move v1, v2

    .line 136
    .end local p1    # "other":Ljava/lang/Object;
    :cond_0
    :goto_0
    return v1

    .line 116
    .restart local p1    # "other":Ljava/lang/Object;
    :cond_1
    instance-of v0, p1, Lcrittercism/android/kv;

    if-eqz v0, :cond_0

    .line 120
    check-cast p1, Lcrittercism/android/kv;

    .line 122
    .end local p1    # "other":Ljava/lang/Object;
    iget-boolean v0, p0, Lcrittercism/android/kv;->d:Z

    iget-boolean v3, p1, Lcrittercism/android/kv;->d:Z

    if-ne v0, v3, :cond_0

    .line 126
    iget v0, p0, Lcrittercism/android/kv;->b:I

    iget v3, p1, Lcrittercism/android/kv;->b:I

    if-ne v0, v3, :cond_0

    move v0, v1

    .line 130
    :goto_1
    iget v3, p0, Lcrittercism/android/kv;->b:I

    if-ge v0, v3, :cond_2

    .line 131
    iget-object v3, p0, Lcrittercism/android/kv;->c:[I

    aget v3, v3, v0

    iget-object v4, p1, Lcrittercism/android/kv;->c:[I

    aget v4, v4, v0

    if-ne v3, v4, :cond_0

    .line 130
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    move v1, v2

    .line 136
    goto :goto_0
.end method

.method public final hashCode()I
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 100
    move v1, v0

    .line 102
    :goto_0
    iget v2, p0, Lcrittercism/android/kv;->b:I

    if-ge v0, v2, :cond_0

    .line 103
    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lcrittercism/android/kv;->c:[I

    aget v2, v2, v0

    add-int/2addr v1, v2

    .line 102
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 106
    :cond_0
    return v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 142
    new-instance v1, Ljava/lang/StringBuffer;

    iget v0, p0, Lcrittercism/android/kv;->b:I

    mul-int/lit8 v0, v0, 0x5

    add-int/lit8 v0, v0, 0xa

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 144
    const/16 v0, 0x7b

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 146
    const/4 v0, 0x0

    :goto_0
    iget v2, p0, Lcrittercism/android/kv;->b:I

    if-ge v0, v2, :cond_1

    .line 147
    if-eqz v0, :cond_0

    .line 148
    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 150
    :cond_0
    iget-object v2, p0, Lcrittercism/android/kv;->c:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 146
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 153
    :cond_1
    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 155
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

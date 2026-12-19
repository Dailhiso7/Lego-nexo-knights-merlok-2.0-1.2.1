.class public Lcrittercism/android/kx;
.super Lcrittercism/android/ks;


# instance fields
.field public final b:Lcrittercism/android/kv;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .prologue
    .line 33
    invoke-direct {p0, p1}, Lcrittercism/android/ks;-><init>(I)V

    .line 35
    new-instance v0, Lcrittercism/android/kv;

    invoke-direct {v0, p1}, Lcrittercism/android/kv;-><init>(I)V

    iput-object v0, p0, Lcrittercism/android/kx;->b:Lcrittercism/android/kv;

    .line 36
    return-void
.end method


# virtual methods
.method public final d()I
    .locals 3

    .prologue
    .line 63
    iget-object v0, p0, Lcrittercism/android/kx;->b:Lcrittercism/android/kv;

    .line 1162
    iget v0, v0, Lcrittercism/android/kv;->b:I

    .line 67
    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    iget-object v1, p0, Lcrittercism/android/kx;->b:Lcrittercism/android/kv;

    invoke-virtual {v1, v0}, Lcrittercism/android/kv;->a(I)I

    move-result v1

    if-gez v1, :cond_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 70
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 72
    iget-object v1, p0, Lcrittercism/android/kx;->b:Lcrittercism/android/kv;

    .line 1325
    if-gez v0, :cond_1

    .line 1326
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "newSize < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1329
    :cond_1
    iget v2, v1, Lcrittercism/android/kv;->b:I

    if-le v0, v2, :cond_2

    .line 1330
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "newSize > size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1333
    :cond_2
    invoke-virtual {v1}, Lcrittercism/android/kv;->f()V

    .line 1335
    iput v0, v1, Lcrittercism/android/kv;->b:I

    .line 74
    return v0
.end method

.class public final Lcrittercism/android/z;
.super Lcrittercism/android/v;


# direct methods
.method public constructor <init>(Lcrittercism/android/v;)V
    .locals 0

    .prologue
    .line 24
    invoke-direct {p0, p1}, Lcrittercism/android/v;-><init>(Lcrittercism/android/v;)V

    .line 25
    return-void
.end method


# virtual methods
.method public final a(I)Z
    .locals 2

    .prologue
    .line 29
    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 1132
    iget-object v0, p0, Lcrittercism/android/v;->a:Lcrittercism/android/ab;

    .line 30
    invoke-virtual {p0}, Lcrittercism/android/z;->a()I

    move-result v1

    invoke-interface {v0, v1}, Lcrittercism/android/ab;->b(I)V

    .line 2132
    iget-object v0, p0, Lcrittercism/android/v;->a:Lcrittercism/android/ab;

    .line 31
    sget-object v1, Lcrittercism/android/ai;->d:Lcrittercism/android/ai;

    invoke-interface {v0, v1}, Lcrittercism/android/ab;->a(Lcrittercism/android/v;)V

    .line 32
    const/4 v0, 0x1

    .line 36
    :goto_0
    return v0

    .line 35
    :cond_0
    iget v0, p0, Lcrittercism/android/z;->c:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcrittercism/android/z;->c:I

    .line 36
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final a(Lorg/apache/http/util/CharArrayBuffer;)Z
    .locals 1

    .prologue
    .line 99
    const/4 v0, 0x1

    return v0
.end method

.method public final b([BII)I
    .locals 3

    .prologue
    const/4 v0, -0x1

    .line 49
    if-ne p3, v0, :cond_0

    .line 3132
    iget-object v1, p0, Lcrittercism/android/v;->a:Lcrittercism/android/ab;

    .line 51
    invoke-virtual {p0}, Lcrittercism/android/z;->a()I

    move-result v2

    invoke-interface {v1, v2}, Lcrittercism/android/ab;->b(I)V

    .line 4132
    iget-object v1, p0, Lcrittercism/android/v;->a:Lcrittercism/android/ab;

    .line 52
    sget-object v2, Lcrittercism/android/ai;->d:Lcrittercism/android/ai;

    invoke-interface {v1, v2}, Lcrittercism/android/ab;->a(Lcrittercism/android/v;)V

    move p3, v0

    .line 57
    :goto_0
    return p3

    .line 56
    :cond_0
    iget v0, p0, Lcrittercism/android/z;->c:I

    add-int/2addr v0, p3

    iput v0, p0, Lcrittercism/android/z;->c:I

    goto :goto_0
.end method

.method public final b()Lcrittercism/android/v;
    .locals 1

    .prologue
    .line 79
    sget-object v0, Lcrittercism/android/ai;->d:Lcrittercism/android/ai;

    return-object v0
.end method

.method public final c()Lcrittercism/android/v;
    .locals 1

    .prologue
    .line 90
    sget-object v0, Lcrittercism/android/ai;->d:Lcrittercism/android/ai;

    return-object v0
.end method

.method protected final d()I
    .locals 1

    .prologue
    .line 109
    const/4 v0, 0x0

    return v0
.end method

.method protected final e()I
    .locals 1

    .prologue
    .line 117
    const v0, 0x7fffffff

    return v0
.end method

.method public final f()V
    .locals 2

    .prologue
    .line 66
    .line 5132
    iget-object v0, p0, Lcrittercism/android/v;->a:Lcrittercism/android/ab;

    .line 66
    invoke-virtual {p0}, Lcrittercism/android/z;->a()I

    move-result v1

    invoke-interface {v0, v1}, Lcrittercism/android/ab;->b(I)V

    .line 6132
    iget-object v0, p0, Lcrittercism/android/v;->a:Lcrittercism/android/ab;

    .line 67
    sget-object v1, Lcrittercism/android/ai;->d:Lcrittercism/android/ai;

    invoke-interface {v0, v1}, Lcrittercism/android/ab;->a(Lcrittercism/android/v;)V

    .line 68
    return-void
.end method

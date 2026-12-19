.class public final Lcrittercism/android/iu;
.super Lcrittercism/android/ks;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0, p1}, Lcrittercism/android/ks;-><init>(I)V

    .line 33
    return-void
.end method


# virtual methods
.method public final a(I)Lcrittercism/android/it;
    .locals 1

    .prologue
    .line 44
    invoke-virtual {p0, p1}, Lcrittercism/android/iu;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/it;

    return-object v0
.end method

.method public final a(Lcrittercism/android/it$b;)V
    .locals 3

    .prologue
    .line 73
    .line 2124
    iget-object v0, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v1, v0

    .line 75
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    .line 76
    invoke-virtual {p0, v0}, Lcrittercism/android/iu;->a(I)Lcrittercism/android/it;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcrittercism/android/it;->a(Lcrittercism/android/it$b;)V

    .line 75
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 78
    :cond_0
    return-void
.end method

.method public final b()Lcrittercism/android/it;
    .locals 1

    .prologue
    .line 64
    .line 1124
    iget-object v0, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 64
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcrittercism/android/iu;->a(I)Lcrittercism/android/it;

    move-result-object v0

    return-object v0
.end method

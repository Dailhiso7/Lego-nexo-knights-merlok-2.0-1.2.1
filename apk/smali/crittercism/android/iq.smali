.class public final Lcrittercism/android/iq;
.super Lcrittercism/android/kx;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcrittercism/android/iq$a;
    }
.end annotation


# instance fields
.field public a:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .prologue
    .line 42
    invoke-direct {p0, p1}, Lcrittercism/android/kx;-><init>(I)V

    .line 44
    const/4 v0, -0x1

    iput v0, p0, Lcrittercism/android/iq;->a:I

    .line 45
    return-void
.end method


# virtual methods
.method public final a(I)Lcrittercism/android/ip;
    .locals 1

    .prologue
    .line 67
    invoke-virtual {p0, p1}, Lcrittercism/android/iq;->d(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/ip;

    return-object v0
.end method

.method public final a(Lcrittercism/android/it$b;)V
    .locals 3

    .prologue
    .line 174
    .line 6124
    iget-object v0, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v1, v0

    .line 176
    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    .line 177
    invoke-virtual {p0, v0}, Lcrittercism/android/iq;->a(I)Lcrittercism/android/ip;

    move-result-object v2

    .line 6152
    iget-object v2, v2, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    .line 179
    invoke-virtual {v2, p1}, Lcrittercism/android/iu;->a(Lcrittercism/android/it$b;)V

    .line 176
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 181
    :cond_0
    return-void
.end method

.method public final b()I
    .locals 2

    .prologue
    .line 92
    iget v0, p0, Lcrittercism/android/iq;->a:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 93
    new-instance v0, Lcrittercism/android/iq$a;

    invoke-direct {v0}, Lcrittercism/android/iq$a;-><init>()V

    .line 94
    invoke-virtual {p0, v0}, Lcrittercism/android/iq;->a(Lcrittercism/android/it$b;)V

    .line 1330
    iget v0, v0, Lcrittercism/android/iq$a;->a:I

    .line 95
    iput v0, p0, Lcrittercism/android/iq;->a:I

    .line 98
    :cond_0
    iget v0, p0, Lcrittercism/android/iq;->a:I

    return v0
.end method

.method public final b(I)Lcrittercism/android/ip;
    .locals 3

    .prologue
    .line 158
    .line 5111
    iget-object v0, p0, Lcrittercism/android/kx;->b:Lcrittercism/android/kv;

    .line 5162
    iget v0, v0, Lcrittercism/android/kv;->b:I

    .line 5111
    if-lt p1, v0, :cond_0

    .line 5112
    const/4 v0, -0x1

    .line 160
    :goto_0
    if-gez v0, :cond_1

    .line 161
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "no such label: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcrittercism/android/kt;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5114
    :cond_0
    iget-object v0, p0, Lcrittercism/android/kx;->b:Lcrittercism/android/kv;

    invoke-virtual {v0, p1}, Lcrittercism/android/kv;->a(I)I

    move-result v0

    goto :goto_0

    .line 165
    :cond_1
    invoke-virtual {p0, v0}, Lcrittercism/android/iq;->a(I)Lcrittercism/android/ip;

    move-result-object v0

    return-object v0
.end method

.method public final c()I
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 108
    .line 2124
    iget-object v1, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v3, v1

    move v2, v0

    move v1, v0

    .line 111
    :goto_0
    if-ge v2, v3, :cond_0

    .line 2200
    iget-object v0, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    aget-object v0, v0, v2

    .line 112
    check-cast v0, Lcrittercism/android/ip;

    .line 113
    if-eqz v0, :cond_1

    .line 3152
    iget-object v0, v0, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    .line 4124
    iget-object v0, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v0, v0

    .line 114
    add-int/2addr v0, v1

    .line 111
    :goto_1
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move v1, v0

    goto :goto_0

    .line 118
    :cond_0
    return v1

    :cond_1
    move v0, v1

    goto :goto_1
.end method

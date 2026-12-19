.class public final Lcrittercism/android/eg;
.super Ljava/lang/Object;


# instance fields
.field final a:[Lcrittercism/android/ef;

.field final b:Lcrittercism/android/kh;


# direct methods
.method public constructor <init>([Lcrittercism/android/ef;)V
    .locals 3

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-virtual {p1}, [Lcrittercism/android/ef;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcrittercism/android/ef;

    iput-object v0, p0, Lcrittercism/android/eg;->a:[Lcrittercism/android/ef;

    .line 33
    new-instance v0, Lcrittercism/android/kh;

    array-length v1, p1

    invoke-direct {v0, v1}, Lcrittercism/android/kh;-><init>(I)V

    iput-object v0, p0, Lcrittercism/android/eg;->b:Lcrittercism/android/kh;

    .line 34
    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 35
    iget-object v1, p0, Lcrittercism/android/eg;->b:Lcrittercism/android/kh;

    aget-object v2, p1, v0

    iget-object v2, v2, Lcrittercism/android/ef;->m:Lcrittercism/android/ki;

    .line 1385
    invoke-virtual {v1, v0, v2}, Lcrittercism/android/kh;->a(ILjava/lang/Object;)V

    .line 34
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 37
    :cond_0
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .prologue
    .line 47
    instance-of v0, p1, Lcrittercism/android/eg;

    if-eqz v0, :cond_0

    check-cast p1, Lcrittercism/android/eg;

    .end local p1    # "o":Ljava/lang/Object;
    iget-object v0, p1, Lcrittercism/android/eg;->a:[Lcrittercism/android/ef;

    iget-object v1, p0, Lcrittercism/android/eg;->a:[Lcrittercism/android/ef;

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final hashCode()I
    .locals 1

    .prologue
    .line 51
    iget-object v0, p0, Lcrittercism/android/eg;->a:[Lcrittercism/android/ef;

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .prologue
    .line 55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 56
    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lcrittercism/android/eg;->a:[Lcrittercism/android/ef;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    .line 57
    if-lez v0, :cond_0

    .line 58
    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    :cond_0
    iget-object v2, p0, Lcrittercism/android/eg;->a:[Lcrittercism/android/ef;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 56
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 62
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

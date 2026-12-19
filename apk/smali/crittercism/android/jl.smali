.class public abstract Lcrittercism/android/jl;
.super Lcrittercism/android/jz;


# instance fields
.field public final a:Lcrittercism/android/kg;

.field private d:Lcrittercism/android/kg;


# direct methods
.method constructor <init>(Lcrittercism/android/ke;Lcrittercism/android/kb;)V
    .locals 1

    .prologue
    .line 47
    invoke-direct {p0, p1, p2}, Lcrittercism/android/jz;-><init>(Lcrittercism/android/ke;Lcrittercism/android/kb;)V

    .line 1120
    iget-object v0, p0, Lcrittercism/android/jz;->c:Lcrittercism/android/kb;

    .line 1123
    iget-object v0, v0, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    .line 1338
    iget-object v0, v0, Lcrittercism/android/kd;->b:Ljava/lang/String;

    .line 50
    invoke-static {v0}, Lcrittercism/android/kg;->a(Ljava/lang/String;)Lcrittercism/android/kg;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/jl;->a:Lcrittercism/android/kg;

    .line 51
    const/4 v0, 0x0

    iput-object v0, p0, Lcrittercism/android/jl;->d:Lcrittercism/android/kg;

    .line 52
    return-void
.end method


# virtual methods
.method public final a(Z)I
    .locals 5

    .prologue
    .line 125
    .line 3076
    if-eqz p1, :cond_0

    .line 3077
    iget-object v0, p0, Lcrittercism/android/jl;->a:Lcrittercism/android/kg;

    .line 4331
    :goto_0
    iget-object v0, v0, Lcrittercism/android/kg;->c:Lcrittercism/android/kh;

    .line 125
    invoke-virtual {v0}, Lcrittercism/android/kh;->b()I

    move-result v0

    return v0

    .line 3079
    :cond_0
    iget-object v0, p0, Lcrittercism/android/jl;->d:Lcrittercism/android/kg;

    if-nez v0, :cond_1

    .line 3111
    iget-object v0, p0, Lcrittercism/android/jz;->b:Lcrittercism/android/ke;

    .line 3217
    iget-object v0, v0, Lcrittercism/android/ke;->s:Lcrittercism/android/ki;

    .line 3081
    iget-object v1, p0, Lcrittercism/android/jl;->a:Lcrittercism/android/kg;

    .line 3370
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3573
    iget-object v3, v0, Lcrittercism/android/ki;->K:Ljava/lang/String;

    .line 3370
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcrittercism/android/kg;->a:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3371
    iget-object v3, v1, Lcrittercism/android/kg;->c:Lcrittercism/android/kh;

    invoke-virtual {v3, v0}, Lcrittercism/android/kh;->b(Lcrittercism/android/ki;)Lcrittercism/android/kh;

    move-result-object v0

    .line 4049
    const/4 v3, 0x0

    iput-boolean v3, v0, Lcrittercism/android/kz;->L:Z

    .line 3375
    new-instance v3, Lcrittercism/android/kg;

    iget-object v1, v1, Lcrittercism/android/kg;->b:Lcrittercism/android/ki;

    invoke-direct {v3, v2, v1, v0}, Lcrittercism/android/kg;-><init>(Ljava/lang/String;Lcrittercism/android/ki;Lcrittercism/android/kh;)V

    .line 3378
    invoke-static {v3}, Lcrittercism/android/kg;->b(Lcrittercism/android/kg;)Lcrittercism/android/kg;

    move-result-object v0

    .line 3081
    iput-object v0, p0, Lcrittercism/android/jl;->d:Lcrittercism/android/kg;

    .line 3083
    :cond_1
    iget-object v0, p0, Lcrittercism/android/jl;->d:Lcrittercism/android/kg;

    goto :goto_0
.end method

.method protected final b(Lcrittercism/android/ji;)I
    .locals 2

    .prologue
    .line 90
    invoke-super {p0, p1}, Lcrittercism/android/jz;->b(Lcrittercism/android/ji;)I

    move-result v0

    .line 92
    if-eqz v0, :cond_0

    .line 97
    :goto_0
    return v0

    .line 96
    :cond_0
    check-cast p1, Lcrittercism/android/jl;

    .line 97
    iget-object v0, p0, Lcrittercism/android/jl;->a:Lcrittercism/android/kg;

    iget-object v1, p1, Lcrittercism/android/jl;->a:Lcrittercism/android/kg;

    invoke-virtual {v0, v1}, Lcrittercism/android/kg;->a(Lcrittercism/android/kg;)I

    move-result v0

    goto :goto_0
.end method

.method public final b()Lcrittercism/android/ki;
    .locals 1

    .prologue
    .line 108
    iget-object v0, p0, Lcrittercism/android/jl;->a:Lcrittercism/android/kg;

    .line 2322
    iget-object v0, v0, Lcrittercism/android/kg;->b:Lcrittercism/android/ki;

    .line 108
    return-object v0
.end method

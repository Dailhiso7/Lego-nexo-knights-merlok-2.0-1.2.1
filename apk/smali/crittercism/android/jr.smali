.class public final Lcrittercism/android/jr;
.super Lcrittercism/android/jz;


# direct methods
.method public constructor <init>(Lcrittercism/android/ke;Lcrittercism/android/kb;)V
    .locals 0

    .prologue
    .line 47
    invoke-direct {p0, p1, p2}, Lcrittercism/android/jz;-><init>(Lcrittercism/android/ke;Lcrittercism/android/kb;)V

    .line 48
    return-void
.end method


# virtual methods
.method protected final b(Lcrittercism/android/ji;)I
    .locals 2

    .prologue
    .line 68
    invoke-super {p0, p1}, Lcrittercism/android/jz;->b(Lcrittercism/android/ji;)I

    move-result v0

    .line 70
    if-eqz v0, :cond_0

    .line 77
    :goto_0
    return v0

    .line 74
    :cond_0
    check-cast p1, Lcrittercism/android/jr;

    .line 2120
    iget-object v0, p0, Lcrittercism/android/jz;->c:Lcrittercism/android/kb;

    .line 2123
    iget-object v0, v0, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    .line 3120
    iget-object v1, p1, Lcrittercism/android/jz;->c:Lcrittercism/android/kb;

    .line 3123
    iget-object v1, v1, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    .line 77
    invoke-virtual {v0, v1}, Lcrittercism/android/kd;->a(Lcrittercism/android/ji;)I

    move-result v0

    goto :goto_0
.end method

.method public final b()Lcrittercism/android/ki;
    .locals 1

    .prologue
    .line 62
    .line 1120
    iget-object v0, p0, Lcrittercism/android/jz;->c:Lcrittercism/android/kb;

    .line 1144
    iget-object v0, v0, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    .line 1338
    iget-object v0, v0, Lcrittercism/android/kd;->b:Ljava/lang/String;

    .line 1144
    invoke-static {v0}, Lcrittercism/android/ki;->a(Ljava/lang/String;)Lcrittercism/android/ki;

    move-result-object v0

    .line 62
    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .prologue
    .line 53
    const-string v0, "field"

    return-object v0
.end method

.class public final Lcrittercism/android/hy;
.super Lcrittercism/android/hi;

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field final a:Lcrittercism/android/kd;

.field private b:Lcrittercism/android/hx;


# direct methods
.method public constructor <init>(Lcrittercism/android/kd;)V
    .locals 2

    .prologue
    .line 40
    invoke-direct {p0}, Lcrittercism/android/hi;-><init>()V

    .line 41
    if-nez p1, :cond_0

    .line 42
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "value == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 45
    :cond_0
    iput-object p1, p0, Lcrittercism/android/hy;->a:Lcrittercism/android/kd;

    .line 46
    const/4 v0, 0x0

    iput-object v0, p0, Lcrittercism/android/hy;->b:Lcrittercism/android/hx;

    .line 47
    return-void
.end method


# virtual methods
.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 75
    sget-object v0, Lcrittercism/android/hk;->b:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 3

    .prologue
    .line 87
    iget-object v0, p0, Lcrittercism/android/hy;->b:Lcrittercism/android/hx;

    if-nez v0, :cond_0

    .line 1265
    iget-object v0, p1, Lcrittercism/android/gx;->e:Lcrittercism/android/hr;

    .line 90
    new-instance v1, Lcrittercism/android/hx;

    iget-object v2, p0, Lcrittercism/android/hy;->a:Lcrittercism/android/kd;

    invoke-direct {v1, v2}, Lcrittercism/android/hx;-><init>(Lcrittercism/android/kd;)V

    iput-object v1, p0, Lcrittercism/android/hy;->b:Lcrittercism/android/hx;

    .line 91
    iget-object v1, p0, Lcrittercism/android/hy;->b:Lcrittercism/android/hx;

    invoke-virtual {v0, v1}, Lcrittercism/android/hr;->a(Lcrittercism/android/hs;)V

    .line 93
    :cond_0
    return-void
.end method

.method public final a(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 98
    iget-object v0, p0, Lcrittercism/android/hy;->b:Lcrittercism/android/hx;

    invoke-virtual {v0}, Lcrittercism/android/hx;->d()I

    move-result v2

    .line 100
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/hy;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, p0, Lcrittercism/android/hy;->a:Lcrittercism/android/kd;

    .line 1317
    invoke-virtual {v0}, Lcrittercism/android/kd;->a_()Ljava/lang/String;

    move-result-object v1

    .line 1318
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    .line 1321
    const/16 v4, 0x62

    if-gt v0, v4, :cond_1

    .line 1322
    const-string v0, ""

    .line 1328
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\""

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v6, v0}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 102
    const/4 v0, 0x4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "  string_data_off: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcrittercism/android/kt;->a(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lcrittercism/android/kl;->a(ILjava/lang/String;)V

    .line 105
    :cond_0
    invoke-interface {p2, v2}, Lcrittercism/android/kl;->d(I)V

    .line 106
    return-void

    .line 1324
    :cond_1
    const/16 v0, 0x5f

    invoke-virtual {v1, v6, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 1325
    const-string v0, "..."

    goto :goto_0
.end method

.method public final b_()I
    .locals 1

    .prologue
    .line 81
    const/4 v0, 0x4

    return v0
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .locals 2
    .param p1, "other"    # Ljava/lang/Object;

    .prologue
    .line 68
    check-cast p1, Lcrittercism/android/hy;

    .line 69
    .end local p1    # "other":Ljava/lang/Object;
    iget-object v0, p0, Lcrittercism/android/hy;->a:Lcrittercism/android/kd;

    iget-object v1, p1, Lcrittercism/android/hy;->a:Lcrittercism/android/kd;

    invoke-virtual {v0, v1}, Lcrittercism/android/kd;->a(Lcrittercism/android/ji;)I

    move-result v0

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "other"    # Ljava/lang/Object;

    .prologue
    .line 52
    instance-of v0, p1, Lcrittercism/android/hy;

    if-nez v0, :cond_0

    .line 53
    const/4 v0, 0x0

    .line 57
    .end local p1    # "other":Ljava/lang/Object;
    :goto_0
    return v0

    .line 56
    .restart local p1    # "other":Ljava/lang/Object;
    :cond_0
    check-cast p1, Lcrittercism/android/hy;

    .line 57
    .end local p1    # "other":Ljava/lang/Object;
    iget-object v0, p0, Lcrittercism/android/hy;->a:Lcrittercism/android/kd;

    iget-object v1, p1, Lcrittercism/android/hy;->a:Lcrittercism/android/kd;

    invoke-virtual {v0, v1}, Lcrittercism/android/kd;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0
.end method

.method public final hashCode()I
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lcrittercism/android/hy;->a:Lcrittercism/android/kd;

    invoke-virtual {v0}, Lcrittercism/android/kd;->hashCode()I

    move-result v0

    return v0
.end method

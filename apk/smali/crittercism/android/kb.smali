.class public final Lcrittercism/android/kb;
.super Lcrittercism/android/ji;


# static fields
.field public static final a:Lcrittercism/android/kb;


# instance fields
.field public final b:Lcrittercism/android/kd;

.field final c:Lcrittercism/android/kd;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    .line 30
    new-instance v0, Lcrittercism/android/kb;

    new-instance v1, Lcrittercism/android/kd;

    const-string v2, "TYPE"

    invoke-direct {v1, v2}, Lcrittercism/android/kd;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcrittercism/android/kd;

    const-string v3, "Ljava/lang/Class;"

    invoke-direct {v2, v3}, Lcrittercism/android/kd;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Lcrittercism/android/kb;-><init>(Lcrittercism/android/kd;Lcrittercism/android/kd;)V

    sput-object v0, Lcrittercism/android/kb;->a:Lcrittercism/android/kb;

    return-void
.end method

.method public constructor <init>(Lcrittercism/android/kd;Lcrittercism/android/kd;)V
    .locals 0

    .prologue
    .line 46
    invoke-direct {p0}, Lcrittercism/android/ji;-><init>()V

    .line 55
    iput-object p1, p0, Lcrittercism/android/kb;->b:Lcrittercism/android/kd;

    .line 56
    iput-object p2, p0, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    .line 57
    return-void
.end method


# virtual methods
.method public final a_()Ljava/lang/String;
    .locals 2

    .prologue
    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcrittercism/android/kb;->b:Lcrittercism/android/kd;

    invoke-virtual {v1}, Lcrittercism/android/kd;->a_()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    invoke-virtual {v1}, Lcrittercism/android/kd;->a_()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected final b(Lcrittercism/android/ji;)I
    .locals 2

    .prologue
    .line 80
    check-cast p1, Lcrittercism/android/kb;

    .line 81
    iget-object v0, p0, Lcrittercism/android/kb;->b:Lcrittercism/android/kd;

    iget-object v1, p1, Lcrittercism/android/kb;->b:Lcrittercism/android/kd;

    invoke-virtual {v0, v1}, Lcrittercism/android/kd;->a(Lcrittercism/android/ji;)I

    move-result v0

    .line 83
    if-eqz v0, :cond_0

    .line 87
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    iget-object v1, p1, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    invoke-virtual {v0, v1}, Lcrittercism/android/kd;->a(Lcrittercism/android/ji;)I

    move-result v0

    goto :goto_0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .prologue
    .line 99
    const-string v0, "nat"

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "other"    # Ljava/lang/Object;

    .prologue
    const/4 v0, 0x0

    .line 62
    instance-of v1, p1, Lcrittercism/android/kb;

    if-nez v1, :cond_1

    .line 67
    .end local p1    # "other":Ljava/lang/Object;
    :cond_0
    :goto_0
    return v0

    .line 66
    .restart local p1    # "other":Ljava/lang/Object;
    :cond_1
    check-cast p1, Lcrittercism/android/kb;

    .line 67
    .end local p1    # "other":Ljava/lang/Object;
    iget-object v1, p0, Lcrittercism/android/kb;->b:Lcrittercism/android/kd;

    iget-object v2, p1, Lcrittercism/android/kb;->b:Lcrittercism/android/kd;

    invoke-virtual {v1, v2}, Lcrittercism/android/kd;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    iget-object v2, p1, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    invoke-virtual {v1, v2}, Lcrittercism/android/kd;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public final hashCode()I
    .locals 2

    .prologue
    .line 74
    iget-object v0, p0, Lcrittercism/android/kb;->b:Lcrittercism/android/kd;

    invoke-virtual {v0}, Lcrittercism/android/kd;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcrittercism/android/kb;->c:Lcrittercism/android/kd;

    invoke-virtual {v1}, Lcrittercism/android/kd;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "nat{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcrittercism/android/kb;->a_()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

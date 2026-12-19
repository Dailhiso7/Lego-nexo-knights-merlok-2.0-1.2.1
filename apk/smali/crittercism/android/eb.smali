.class public final Lcrittercism/android/eb;
.super Ljava/lang/Object;


# instance fields
.field final a:Lcrittercism/android/ef;

.field final b:Lcrittercism/android/ef;

.field final c:Ljava/lang/String;

.field final d:Lcrittercism/android/kb;

.field public final e:Lcrittercism/android/jr;


# direct methods
.method constructor <init>(Lcrittercism/android/ef;Lcrittercism/android/ef;Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    if-nez p3, :cond_1

    .line 40
    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 42
    :cond_1
    iput-object p1, p0, Lcrittercism/android/eb;->a:Lcrittercism/android/ef;

    .line 43
    iput-object p2, p0, Lcrittercism/android/eb;->b:Lcrittercism/android/ef;

    .line 44
    iput-object p3, p0, Lcrittercism/android/eb;->c:Ljava/lang/String;

    .line 45
    new-instance v0, Lcrittercism/android/kb;

    new-instance v1, Lcrittercism/android/kd;

    invoke-direct {v1, p3}, Lcrittercism/android/kd;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcrittercism/android/kd;

    iget-object v3, p2, Lcrittercism/android/ef;->l:Ljava/lang/String;

    invoke-direct {v2, v3}, Lcrittercism/android/kd;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Lcrittercism/android/kb;-><init>(Lcrittercism/android/kd;Lcrittercism/android/kd;)V

    iput-object v0, p0, Lcrittercism/android/eb;->d:Lcrittercism/android/kb;

    .line 46
    new-instance v0, Lcrittercism/android/jr;

    iget-object v1, p1, Lcrittercism/android/ef;->n:Lcrittercism/android/ke;

    iget-object v2, p0, Lcrittercism/android/eb;->d:Lcrittercism/android/kb;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/jr;-><init>(Lcrittercism/android/ke;Lcrittercism/android/kb;)V

    iput-object v0, p0, Lcrittercism/android/eb;->e:Lcrittercism/android/jr;

    .line 47
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .prologue
    .line 62
    .local p0, "this":Lcrittercism/android/eb;, "Lcrittercism/android/eb<TD;TV;>;"
    instance-of v0, p1, Lcrittercism/android/eb;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcrittercism/android/eb;

    iget-object v0, v0, Lcrittercism/android/eb;->a:Lcrittercism/android/ef;

    iget-object v1, p0, Lcrittercism/android/eb;->a:Lcrittercism/android/ef;

    invoke-virtual {v0, v1}, Lcrittercism/android/ef;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p1, Lcrittercism/android/eb;

    .end local p1    # "o":Ljava/lang/Object;
    iget-object v0, p1, Lcrittercism/android/eb;->c:Ljava/lang/String;

    iget-object v1, p0, Lcrittercism/android/eb;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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
    .locals 2

    .prologue
    .line 68
    iget-object v0, p0, Lcrittercism/android/eb;->a:Lcrittercism/android/ef;

    invoke-virtual {v0}, Lcrittercism/android/ef;->hashCode()I

    move-result v0

    iget-object v1, p0, Lcrittercism/android/eb;->c:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    mul-int/lit8 v1, v1, 0x25

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcrittercism/android/eb;->a:Lcrittercism/android/ef;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcrittercism/android/eb;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

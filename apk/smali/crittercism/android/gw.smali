.class public final Lcrittercism/android/gw;
.super Lcrittercism/android/hs;


# instance fields
.field private final a:Lcrittercism/android/eo;

.field private b:[B

.field private final c:Z

.field private final d:Lcrittercism/android/ka;


# direct methods
.method public constructor <init>(Lcrittercism/android/eo;ZLcrittercism/android/ka;)V
    .locals 2

    .prologue
    .line 45
    const/4 v0, 0x1

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcrittercism/android/hs;-><init>(II)V

    .line 47
    if-nez p1, :cond_0

    .line 48
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "code == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 51
    :cond_0
    iput-object p1, p0, Lcrittercism/android/gw;->a:Lcrittercism/android/eo;

    .line 52
    iput-boolean p2, p0, Lcrittercism/android/gw;->c:Z

    .line 53
    iput-object p3, p0, Lcrittercism/android/gw;->d:Lcrittercism/android/ka;

    .line 54
    return-void
.end method


# virtual methods
.method public final a()Lcrittercism/android/hk;
    .locals 1

    .prologue
    .line 59
    sget-object v0, Lcrittercism/android/hk;->o:Lcrittercism/android/hk;

    return-object v0
.end method

.method public final a(Lcrittercism/android/gx;)V
    .locals 0

    .prologue
    .line 66
    return-void
.end method

.method protected final a(Lcrittercism/android/hw;I)V
    .locals 4

    .prologue
    .line 74
    .line 1089
    :try_start_0
    iget-object v0, p1, Lcrittercism/android/hw;->b:Lcrittercism/android/gx;

    .line 74
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcrittercism/android/gw;->a(Lcrittercism/android/gx;Ljava/lang/String;Lcrittercism/android/kl;Z)[B

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/gw;->b:[B

    .line 75
    iget-object v0, p0, Lcrittercism/android/gw;->b:[B

    array-length v0, v0

    invoke-virtual {p0, v0}, Lcrittercism/android/gw;->a(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    return-void

    .line 77
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "...while placing debug info for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcrittercism/android/gw;->d:Lcrittercism/android/ka;

    invoke-virtual {v2}, Lcrittercism/android/ka;->a_()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcrittercism/android/kr;->a(Ljava/lang/Throwable;Ljava/lang/String;)Lcrittercism/android/kr;

    move-result-object v0

    throw v0
.end method

.method final a(Lcrittercism/android/gx;Ljava/lang/String;Lcrittercism/android/kl;Z)[B
    .locals 8

    .prologue
    .line 142
    .line 1173
    iget-object v0, p0, Lcrittercism/android/gw;->a:Lcrittercism/android/eo;

    .line 1205
    invoke-virtual {v0}, Lcrittercism/android/eo;->a()V

    .line 1206
    iget-object v1, v0, Lcrittercism/android/eo;->e:Lcrittercism/android/fc;

    .line 1174
    iget-object v0, p0, Lcrittercism/android/gw;->a:Lcrittercism/android/eo;

    .line 1215
    invoke-virtual {v0}, Lcrittercism/android/eo;->a()V

    .line 1216
    iget-object v2, v0, Lcrittercism/android/eo;->f:Lcrittercism/android/ex;

    .line 1175
    iget-object v0, p0, Lcrittercism/android/gw;->a:Lcrittercism/android/eo;

    invoke-virtual {v0}, Lcrittercism/android/eo;->b()Lcrittercism/android/eq;

    move-result-object v0

    .line 1176
    invoke-virtual {v0}, Lcrittercism/android/eq;->b()I

    move-result v4

    .line 2177
    iget v5, v0, Lcrittercism/android/eq;->a:I

    .line 1179
    new-instance v0, Lcrittercism/android/gv;

    iget-boolean v6, p0, Lcrittercism/android/gw;->c:Z

    iget-object v7, p0, Lcrittercism/android/gw;->d:Lcrittercism/android/ka;

    move-object v3, p1

    invoke-direct/range {v0 .. v7}, Lcrittercism/android/gv;-><init>(Lcrittercism/android/fc;Lcrittercism/android/ex;Lcrittercism/android/gx;IIZLcrittercism/android/ka;)V

    .line 1185
    if-nez p3, :cond_0

    .line 1186
    invoke-virtual {v0}, Lcrittercism/android/gv;->a()[B

    move-result-object v0

    .line 156
    :goto_0
    return-object v0

    .line 2183
    :cond_0
    iput-object p2, v0, Lcrittercism/android/gv;->c:Ljava/lang/String;

    .line 2184
    const/4 v1, 0x0

    iput-object v1, v0, Lcrittercism/android/gv;->b:Ljava/io/PrintWriter;

    .line 2185
    iput-object p3, v0, Lcrittercism/android/gv;->a:Lcrittercism/android/kl;

    .line 2186
    iput-boolean p4, v0, Lcrittercism/android/gv;->d:Z

    .line 2188
    invoke-virtual {v0}, Lcrittercism/android/gv;->a()[B

    move-result-object v0

    goto :goto_0
.end method

.method protected final a_(Lcrittercism/android/gx;Lcrittercism/android/kl;)V
    .locals 2

    .prologue
    .line 115
    invoke-interface {p2}, Lcrittercism/android/kl;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcrittercism/android/gw;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " debug info"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Lcrittercism/android/kl;->a(Ljava/lang/String;)V

    .line 122
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, p2, v1}, Lcrittercism/android/gw;->a(Lcrittercism/android/gx;Ljava/lang/String;Lcrittercism/android/kl;Z)[B

    .line 125
    :cond_0
    iget-object v0, p0, Lcrittercism/android/gw;->b:[B

    invoke-interface {p2, v0}, Lcrittercism/android/kl;->a([B)V

    .line 126
    return-void
.end method

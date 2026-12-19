.class public final Lcrittercism/android/fh;
.super Lcrittercism/android/et;


# instance fields
.field a:Lcrittercism/android/em;


# direct methods
.method public constructor <init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/em;)V
    .locals 2

    .prologue
    .line 43
    invoke-direct {p0, p1, p2, p3}, Lcrittercism/android/et;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;)V

    .line 45
    if-nez p4, :cond_0

    .line 46
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "target == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 49
    :cond_0
    iput-object p4, p0, Lcrittercism/android/fh;->a:Lcrittercism/android/em;

    .line 50
    return-void
.end method


# virtual methods
.method public final a(Lcrittercism/android/er;)Lcrittercism/android/ep;
    .locals 4

    .prologue
    .line 55
    new-instance v0, Lcrittercism/android/fh;

    .line 1185
    iget-object v1, p0, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 1194
    iget-object v2, p0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 55
    iget-object v3, p0, Lcrittercism/android/fh;->a:Lcrittercism/android/em;

    invoke-direct {v0, p1, v1, v2, v3}, Lcrittercism/android/fh;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/em;)V

    return-object v0
.end method

.method public final a(Lcrittercism/android/ja;)Lcrittercism/android/ep;
    .locals 4

    .prologue
    .line 61
    new-instance v0, Lcrittercism/android/fh;

    .line 2176
    iget-object v1, p0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 2185
    iget-object v2, p0, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 61
    iget-object v3, p0, Lcrittercism/android/fh;->a:Lcrittercism/android/em;

    invoke-direct {v0, v1, v2, p1, v3}, Lcrittercism/android/fh;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/em;)V

    return-object v0
.end method

.method public final a(Lcrittercism/android/em;)Lcrittercism/android/fh;
    .locals 4

    .prologue
    .line 75
    .line 3176
    iget-object v0, p0, Lcrittercism/android/ep;->d:Lcrittercism/android/er;

    .line 4156
    iget v1, v0, Lcrittercism/android/er;->a:I

    packed-switch v1, :pswitch_data_0

    .line 4171
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bogus opcode: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4157
    :pswitch_0
    sget-object v0, Lcrittercism/android/es;->aa:Lcrittercism/android/er;

    .line 77
    :goto_0
    new-instance v1, Lcrittercism/android/fh;

    .line 4185
    iget-object v2, p0, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 4194
    iget-object v3, p0, Lcrittercism/android/ep;->f:Lcrittercism/android/ja;

    .line 77
    invoke-direct {v1, v0, v2, v3, p1}, Lcrittercism/android/fh;-><init>(Lcrittercism/android/er;Lcrittercism/android/jf;Lcrittercism/android/ja;Lcrittercism/android/em;)V

    return-object v1

    .line 4158
    :pswitch_1
    sget-object v0, Lcrittercism/android/es;->Z:Lcrittercism/android/er;

    goto :goto_0

    .line 4159
    :pswitch_2
    sget-object v0, Lcrittercism/android/es;->ac:Lcrittercism/android/er;

    goto :goto_0

    .line 4160
    :pswitch_3
    sget-object v0, Lcrittercism/android/es;->ab:Lcrittercism/android/er;

    goto :goto_0

    .line 4161
    :pswitch_4
    sget-object v0, Lcrittercism/android/es;->ae:Lcrittercism/android/er;

    goto :goto_0

    .line 4162
    :pswitch_5
    sget-object v0, Lcrittercism/android/es;->ad:Lcrittercism/android/er;

    goto :goto_0

    .line 4163
    :pswitch_6
    sget-object v0, Lcrittercism/android/es;->ag:Lcrittercism/android/er;

    goto :goto_0

    .line 4164
    :pswitch_7
    sget-object v0, Lcrittercism/android/es;->af:Lcrittercism/android/er;

    goto :goto_0

    .line 4165
    :pswitch_8
    sget-object v0, Lcrittercism/android/es;->ai:Lcrittercism/android/er;

    goto :goto_0

    .line 4166
    :pswitch_9
    sget-object v0, Lcrittercism/android/es;->ah:Lcrittercism/android/er;

    goto :goto_0

    .line 4167
    :pswitch_a
    sget-object v0, Lcrittercism/android/es;->ak:Lcrittercism/android/er;

    goto :goto_0

    .line 4168
    :pswitch_b
    sget-object v0, Lcrittercism/android/es;->aj:Lcrittercism/android/er;

    goto :goto_0

    .line 4156
    nop

    :pswitch_data_0
    .packed-switch 0x32
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
    .end packed-switch
.end method

.method protected final a()Ljava/lang/String;
    .locals 1

    .prologue
    .line 126
    iget-object v0, p0, Lcrittercism/android/fh;->a:Lcrittercism/android/em;

    if-nez v0, :cond_0

    .line 127
    const-string v0, "????"

    .line 130
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcrittercism/android/fh;->a:Lcrittercism/android/em;

    invoke-virtual {v0}, Lcrittercism/android/em;->e()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public final b()I
    .locals 2

    .prologue
    .line 110
    iget-object v0, p0, Lcrittercism/android/fh;->a:Lcrittercism/android/em;

    invoke-virtual {v0}, Lcrittercism/android/em;->d()I

    move-result v0

    invoke-virtual {p0}, Lcrittercism/android/fh;->d()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public final g()Z
    .locals 1

    .prologue
    .line 120
    invoke-virtual {p0}, Lcrittercism/android/fh;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/fh;->a:Lcrittercism/android/em;

    invoke-virtual {v0}, Lcrittercism/android/em;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

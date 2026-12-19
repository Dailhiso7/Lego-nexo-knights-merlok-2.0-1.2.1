.class final Lcrittercism/android/gu$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcrittercism/android/eo$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcrittercism/android/gu;->a(Lcrittercism/android/hw;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcrittercism/android/gx;

.field final synthetic b:Lcrittercism/android/gu;


# direct methods
.method constructor <init>(Lcrittercism/android/gu;Lcrittercism/android/gx;)V
    .locals 0

    .prologue
    .line 200
    iput-object p1, p0, Lcrittercism/android/gu$1;->b:Lcrittercism/android/gu;

    iput-object p2, p0, Lcrittercism/android/gu$1;->a:Lcrittercism/android/gx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcrittercism/android/ji;)I
    .locals 2

    .prologue
    .line 202
    iget-object v0, p0, Lcrittercism/android/gu$1;->a:Lcrittercism/android/gx;

    .line 1473
    instance-of v1, p1, Lcrittercism/android/kd;

    if-eqz v1, :cond_0

    .line 1474
    iget-object v0, v0, Lcrittercism/android/gx;->f:Lcrittercism/android/hz;

    invoke-virtual {v0, p1}, Lcrittercism/android/hz;->a(Lcrittercism/android/ji;)Lcrittercism/android/hi;

    move-result-object v0

    .line 203
    :goto_0
    if-nez v0, :cond_4

    .line 204
    const/4 v0, -0x1

    .line 206
    :goto_1
    return v0

    .line 1475
    :cond_0
    instance-of v1, p1, Lcrittercism/android/ke;

    if-eqz v1, :cond_1

    .line 1476
    iget-object v0, v0, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    invoke-virtual {v0, p1}, Lcrittercism/android/ib;->a(Lcrittercism/android/ji;)Lcrittercism/android/hi;

    move-result-object v0

    goto :goto_0

    .line 1477
    :cond_1
    instance-of v1, p1, Lcrittercism/android/jl;

    if-eqz v1, :cond_2

    .line 1478
    iget-object v0, v0, Lcrittercism/android/gx;->j:Lcrittercism/android/hq;

    invoke-virtual {v0, p1}, Lcrittercism/android/hq;->a(Lcrittercism/android/ji;)Lcrittercism/android/hi;

    move-result-object v0

    goto :goto_0

    .line 1479
    :cond_2
    instance-of v1, p1, Lcrittercism/android/jr;

    if-eqz v1, :cond_3

    .line 1480
    iget-object v0, v0, Lcrittercism/android/gx;->i:Lcrittercism/android/he;

    invoke-virtual {v0, p1}, Lcrittercism/android/he;->a(Lcrittercism/android/ji;)Lcrittercism/android/hi;

    move-result-object v0

    goto :goto_0

    .line 1482
    :cond_3
    const/4 v0, 0x0

    goto :goto_0

    .line 206
    :cond_4
    invoke-virtual {v0}, Lcrittercism/android/hi;->d()I

    move-result v0

    goto :goto_1
.end method

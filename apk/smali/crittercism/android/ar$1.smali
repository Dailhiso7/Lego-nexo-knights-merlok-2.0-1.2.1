.class public final Lcrittercism/android/ar$1;
.super Lcrittercism/android/db;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/ar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcrittercism/android/ar;


# direct methods
.method public constructor <init>(Lcrittercism/android/ar;)V
    .locals 0

    .prologue
    .line 669
    iput-object p1, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    invoke-direct {p0}, Lcrittercism/android/db;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    .line 671
    iget-object v0, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 1095
    iget-object v0, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 671
    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 719
    :goto_0
    return-void

    .line 675
    :cond_0
    iget-object v0, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 2095
    iget-object v0, v0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    .line 2451
    iget-object v0, v0, Lcrittercism/android/cz;->c:Lcrittercism/android/be;

    .line 677
    if-eqz v0, :cond_1

    .line 678
    iget-object v1, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 2993
    iget-object v1, v1, Lcrittercism/android/ar;->g:Lcrittercism/android/bk;

    .line 678
    invoke-virtual {v1, v0}, Lcrittercism/android/bk;->a(Lcrittercism/android/bz;)Z

    .line 681
    :cond_1
    new-instance v0, Lcrittercism/android/cy;

    iget-object v1, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 3095
    iget-object v1, v1, Lcrittercism/android/ar;->c:Landroid/content/Context;

    .line 681
    invoke-direct {v0, v1}, Lcrittercism/android/cy;-><init>(Landroid/content/Context;)V

    .line 682
    iget-object v1, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 3993
    iget-object v1, v1, Lcrittercism/android/ar;->g:Lcrittercism/android/bk;

    .line 682
    new-instance v2, Lcrittercism/android/cm$a;

    invoke-direct {v2}, Lcrittercism/android/cm$a;-><init>()V

    iget-object v3, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 4095
    iget-object v3, v3, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 4096
    iget-object v3, v3, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 5089
    iget-object v3, v3, Lcrittercism/android/bf;->d:Ljava/lang/String;

    .line 682
    const-string v4, "/v0/appload"

    iget-object v5, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 5095
    iget-object v5, v5, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 6072
    iget-object v5, v5, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 6081
    iget-object v5, v5, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 6095
    sget-object v6, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 682
    new-instance v7, Lcrittercism/android/cl$b;

    invoke-direct {v7}, Lcrittercism/android/cl$b;-><init>()V

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 691
    iget-object v1, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 6997
    iget-object v1, v1, Lcrittercism/android/ar;->h:Lcrittercism/android/bk;

    .line 691
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v3, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 7095
    iget-object v3, v3, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 8072
    iget-object v3, v3, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 8081
    iget-object v3, v3, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 691
    const-string v4, "/android_v2/handle_exceptions"

    .line 8095
    sget-object v6, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 691
    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    move-object v5, v8

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 700
    iget-object v1, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 9005
    iget-object v1, v1, Lcrittercism/android/ar;->i:Lcrittercism/android/bk;

    .line 700
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v3, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 9095
    iget-object v3, v3, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 10072
    iget-object v3, v3, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 10081
    iget-object v3, v3, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 700
    const-string v4, "/android_v2/handle_ndk_crashes"

    .line 10095
    sget-object v6, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 700
    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    move-object v5, v8

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 709
    iget-object v1, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 11009
    iget-object v1, v1, Lcrittercism/android/ar;->j:Lcrittercism/android/bk;

    .line 709
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v3, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 11095
    iget-object v3, v3, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 12072
    iget-object v3, v3, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 12081
    iget-object v3, v3, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 709
    const-string v4, "/android_v2/handle_crashes"

    .line 12095
    sget-object v6, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 709
    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    move-object v5, v8

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 718
    iget-object v1, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 13095
    iget-object v1, v1, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    .line 718
    iget-object v2, p0, Lcrittercism/android/ar$1;->a:Lcrittercism/android/ar;

    .line 14095
    iget-object v2, v2, Lcrittercism/android/ar;->s:Ljava/util/concurrent/ExecutorService;

    .line 718
    invoke-virtual {v0, v1, v2}, Lcrittercism/android/cy;->a(Lcrittercism/android/cz;Ljava/util/concurrent/ExecutorService;)V

    goto/16 :goto_0
.end method

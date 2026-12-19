.class final Lcrittercism/android/ar$6;
.super Lcrittercism/android/db;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/ar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Throwable;

.field final synthetic b:J

.field final synthetic c:Lcrittercism/android/ar;


# direct methods
.method constructor <init>(Lcrittercism/android/ar;Ljava/lang/Throwable;J)V
    .locals 1

    .prologue
    .line 797
    iput-object p1, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    iput-object p2, p0, Lcrittercism/android/ar$6;->a:Ljava/lang/Throwable;

    iput-wide p3, p0, Lcrittercism/android/ar$6;->b:J

    invoke-direct {p0}, Lcrittercism/android/db;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 8

    .prologue
    .line 799
    iget-object v0, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 1095
    iget-object v0, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 799
    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 846
    :cond_0
    :goto_0
    return-void

    .line 801
    :cond_1
    new-instance v1, Lcrittercism/android/bc;

    iget-object v0, p0, Lcrittercism/android/ar$6;->a:Ljava/lang/Throwable;

    iget-wide v2, p0, Lcrittercism/android/ar$6;->b:J

    invoke-direct {v1, v0, v2, v3}, Lcrittercism/android/bc;-><init>(Ljava/lang/Throwable;J)V

    .line 802
    const-string v0, "current_session"

    iget-object v2, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 2095
    iget-object v2, v2, Lcrittercism/android/ar;->k:Lcrittercism/android/bk;

    .line 802
    invoke-virtual {v1, v0, v2}, Lcrittercism/android/bc;->a(Ljava/lang/String;Lcrittercism/android/bk;)V

    .line 804
    const-string v0, "he"

    .line 2272
    iput-object v0, v1, Lcrittercism/android/bc;->e:Ljava/lang/String;

    .line 805
    iget-object v0, p0, Lcrittercism/android/ar$6;->a:Ljava/lang/Throwable;

    instance-of v0, v0, Lcrittercism/android/ci;

    if-eqz v0, :cond_2

    .line 806
    iget-object v0, p0, Lcrittercism/android/ar$6;->a:Ljava/lang/Throwable;

    check-cast v0, Lcrittercism/android/ci;

    .line 3042
    iget-boolean v0, v0, Lcrittercism/android/ci;->a:Z

    .line 3277
    iput-boolean v0, v1, Lcrittercism/android/bc;->g:Z

    .line 813
    :goto_1
    iget-object v0, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 4997
    iget-object v0, v0, Lcrittercism/android/ar;->h:Lcrittercism/android/bk;

    .line 813
    invoke-virtual {v0, v1}, Lcrittercism/android/bk;->a(Lcrittercism/android/bz;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 814
    iget-object v0, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 5095
    iget-object v0, v0, Lcrittercism/android/ar;->m:Lcrittercism/android/bk;

    .line 814
    new-instance v2, Lcrittercism/android/bq;

    .line 5380
    iget-object v3, v1, Lcrittercism/android/bc;->b:Ljava/lang/String;

    .line 5387
    iget-object v4, v1, Lcrittercism/android/bc;->c:Ljava/lang/String;

    .line 814
    invoke-direct {v2, v3, v4}, Lcrittercism/android/bq;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcrittercism/android/bk;->a(Lcrittercism/android/bz;)Z

    .line 816
    iget-object v0, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 6095
    iget-object v0, v0, Lcrittercism/android/ar;->l:Lcrittercism/android/bk;

    .line 816
    invoke-virtual {v1, v0}, Lcrittercism/android/bc;->a(Lcrittercism/android/bk;)V

    .line 817
    iget-object v0, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 7095
    iget-object v0, v0, Lcrittercism/android/ar;->m:Lcrittercism/android/bk;

    .line 817
    invoke-virtual {v1, v0}, Lcrittercism/android/bc;->b(Lcrittercism/android/bk;)V

    .line 828
    iget-object v0, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 7997
    iget-object v0, v0, Lcrittercism/android/ar;->h:Lcrittercism/android/bk;

    .line 828
    invoke-virtual {v0, v1}, Lcrittercism/android/bk;->b(Lcrittercism/android/bz;)Z

    .line 830
    iget-object v0, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 8095
    iget-object v0, v0, Lcrittercism/android/ar;->p:Lcrittercism/android/co;

    .line 830
    invoke-virtual {v0}, Lcrittercism/android/co;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 831
    new-instance v0, Lcrittercism/android/cy;

    iget-object v1, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 9095
    iget-object v1, v1, Lcrittercism/android/ar;->c:Landroid/content/Context;

    .line 831
    invoke-direct {v0, v1}, Lcrittercism/android/cy;-><init>(Landroid/content/Context;)V

    .line 833
    iget-object v1, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 9997
    iget-object v1, v1, Lcrittercism/android/ar;->h:Lcrittercism/android/bk;

    .line 833
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v3, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 10095
    iget-object v3, v3, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 11072
    iget-object v3, v3, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 11081
    iget-object v3, v3, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 833
    const-string v4, "/android_v2/handle_exceptions"

    const/4 v5, 0x0

    .line 11095
    sget-object v6, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 833
    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 842
    iget-object v1, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 12095
    iget-object v1, v1, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    .line 842
    iget-object v2, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 13095
    iget-object v2, v2, Lcrittercism/android/ar;->s:Ljava/util/concurrent/ExecutorService;

    .line 842
    invoke-virtual {v0, v1, v2}, Lcrittercism/android/cy;->a(Lcrittercism/android/cz;Ljava/util/concurrent/ExecutorService;)V

    .line 843
    iget-object v0, p0, Lcrittercism/android/ar$6;->c:Lcrittercism/android/ar;

    .line 14095
    iget-object v0, v0, Lcrittercism/android/ar;->p:Lcrittercism/android/co;

    .line 843
    invoke-virtual {v0}, Lcrittercism/android/co;->b()V

    goto/16 :goto_0

    .line 4277
    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcrittercism/android/bc;->g:Z

    goto :goto_1
.end method

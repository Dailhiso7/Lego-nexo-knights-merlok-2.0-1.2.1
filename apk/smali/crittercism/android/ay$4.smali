.class final Lcrittercism/android/ay$4;
.super Lcrittercism/android/db;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcrittercism/android/ay;->p()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcrittercism/android/ay;

.field final synthetic b:Lcrittercism/android/ay;


# direct methods
.method constructor <init>(Lcrittercism/android/ay;Lcrittercism/android/ay;)V
    .locals 0

    .prologue
    .line 615
    iput-object p1, p0, Lcrittercism/android/ay$4;->b:Lcrittercism/android/ay;

    iput-object p2, p0, Lcrittercism/android/ay$4;->a:Lcrittercism/android/ay;

    invoke-direct {p0}, Lcrittercism/android/db;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .prologue
    .line 618
    iget-object v0, p0, Lcrittercism/android/ay$4;->b:Lcrittercism/android/ay;

    iget-object v0, v0, Lcrittercism/android/ay;->a:Lcrittercism/android/ar;

    .line 1626
    iget-object v0, v0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    .line 2447
    iget-object v0, v0, Lcrittercism/android/cz;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    .line 619
    invoke-static {}, Lcrittercism/android/ay;->l()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 620
    iget-object v0, p0, Lcrittercism/android/ay$4;->b:Lcrittercism/android/ay;

    iget-object v0, v0, Lcrittercism/android/ay;->a:Lcrittercism/android/ar;

    .line 3039
    iget-object v0, v0, Lcrittercism/android/ar;->n:Lcrittercism/android/bk;

    .line 620
    iget-object v1, p0, Lcrittercism/android/ay$4;->a:Lcrittercism/android/ay;

    invoke-virtual {v0, v1}, Lcrittercism/android/bk;->a(Lcrittercism/android/bz;)Z

    .line 624
    :goto_0
    return-void

    .line 622
    :cond_0
    invoke-static {}, Lcrittercism/android/ay;->m()Ljava/util/List;

    move-result-object v1

    monitor-enter v1

    .line 623
    :try_start_0
    invoke-static {}, Lcrittercism/android/ay;->m()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 624
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

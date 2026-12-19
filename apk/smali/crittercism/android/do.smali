.class public final Lcrittercism/android/do;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcrittercism/android/dm;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()Lcrittercism/android/dm;
    .locals 1

    .prologue
    .line 17
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcrittercism/android/do;->a:Lcrittercism/android/dm;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized a(Lcrittercism/android/an;)V
    .locals 2

    .prologue
    .line 1058
    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 2018
    iget-object v0, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 1061
    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z

    move-result v0

    .line 35
    if-nez v0, :cond_0

    .line 36
    sget-object v0, Lcrittercism/android/cj;->j:Lcrittercism/android/cj;

    .line 2026
    iget-object v0, v0, Lcrittercism/android/cj;->m:Ljava/lang/String;

    .line 37
    sget-object v1, Lcrittercism/android/cj;->j:Lcrittercism/android/cj;

    .line 2030
    iget-object v1, v1, Lcrittercism/android/cj;->n:Ljava/lang/String;

    .line 3015
    invoke-interface {p1, v0, v1}, Lcrittercism/android/an;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 3016
    new-instance v1, Lcrittercism/android/dm;

    invoke-direct {v1, v0}, Lcrittercism/android/dm;-><init>(I)V

    .line 3025
    iget v0, v1, Lcrittercism/android/dm;->a:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lcrittercism/android/dm;->a:I

    .line 38
    iput-object v1, p0, Lcrittercism/android/do;->a:Lcrittercism/android/dm;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    :cond_0
    monitor-exit p0

    return-void

    .line 1058
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

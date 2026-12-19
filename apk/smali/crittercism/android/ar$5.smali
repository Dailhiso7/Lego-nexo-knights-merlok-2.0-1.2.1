.class final Lcrittercism/android/ar$5;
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
    .line 746
    iput-object p1, p0, Lcrittercism/android/ar$5;->c:Lcrittercism/android/ar;

    iput-object p2, p0, Lcrittercism/android/ar$5;->a:Ljava/lang/Throwable;

    iput-wide p3, p0, Lcrittercism/android/ar$5;->b:J

    invoke-direct {p0}, Lcrittercism/android/db;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 7

    .prologue
    .line 749
    iget-object v0, p0, Lcrittercism/android/ar$5;->c:Lcrittercism/android/ar;

    .line 1095
    iget-object v0, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 749
    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 785
    :goto_0
    return-void

    .line 753
    :cond_0
    iget-object v0, p0, Lcrittercism/android/ar$5;->c:Lcrittercism/android/ar;

    .line 2095
    iget-object v1, v0, Lcrittercism/android/ar;->p:Lcrittercism/android/co;

    .line 753
    monitor-enter v1

    .line 754
    :try_start_0
    iget-object v0, p0, Lcrittercism/android/ar$5;->c:Lcrittercism/android/ar;

    .line 3095
    iget v0, v0, Lcrittercism/android/ar;->E:I

    .line 754
    const/16 v2, 0xa

    if-ge v0, v2, :cond_1

    .line 755
    new-instance v0, Lcrittercism/android/bc;

    iget-object v2, p0, Lcrittercism/android/ar$5;->a:Ljava/lang/Throwable;

    iget-wide v4, p0, Lcrittercism/android/ar$5;->b:J

    invoke-direct {v0, v2, v4, v5}, Lcrittercism/android/bc;-><init>(Ljava/lang/Throwable;J)V

    .line 756
    const-string v2, "current_session"

    iget-object v3, p0, Lcrittercism/android/ar$5;->c:Lcrittercism/android/ar;

    .line 4095
    iget-object v3, v3, Lcrittercism/android/ar;->k:Lcrittercism/android/bk;

    .line 756
    invoke-virtual {v0, v2, v3}, Lcrittercism/android/bc;->a(Ljava/lang/String;Lcrittercism/android/bk;)V

    .line 762
    iget-object v2, p0, Lcrittercism/android/ar$5;->c:Lcrittercism/android/ar;

    .line 5095
    iget-object v2, v2, Lcrittercism/android/ar;->l:Lcrittercism/android/bk;

    .line 762
    invoke-virtual {v0, v2}, Lcrittercism/android/bc;->a(Lcrittercism/android/bk;)V

    .line 763
    const-string v2, "he"

    .line 5272
    iput-object v2, v0, Lcrittercism/android/bc;->e:Ljava/lang/String;

    .line 5277
    const/4 v2, 0x1

    iput-boolean v2, v0, Lcrittercism/android/bc;->g:Z

    .line 770
    iget-object v2, p0, Lcrittercism/android/ar$5;->c:Lcrittercism/android/ar;

    .line 6095
    iget-object v2, v2, Lcrittercism/android/ar;->p:Lcrittercism/android/co;

    .line 770
    invoke-virtual {v2}, Lcrittercism/android/co;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 771
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Lcrittercism/android/bc;->b()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    .line 773
    new-instance v2, Lcrittercism/android/cn;

    .line 7095
    sget-object v3, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 773
    invoke-direct {v2, v3}, Lcrittercism/android/cn;-><init>(Lcrittercism/android/ak;)V

    sget-object v3, Lcrittercism/android/bj;->b:Lcrittercism/android/bj;

    .line 7135
    iget-object v3, v3, Lcrittercism/android/bj;->q:Ljava/lang/String;

    .line 773
    invoke-virtual {v2, v3, v0}, Lcrittercism/android/cn;->a(Ljava/lang/String;Lorg/json/JSONArray;)Lcrittercism/android/cn;

    move-result-object v0

    .line 777
    new-instance v2, Lcrittercism/android/dc;

    new-instance v3, Lcrittercism/android/cv;

    new-instance v4, Lcrittercism/android/cu;

    iget-object v5, p0, Lcrittercism/android/ar$5;->c:Lcrittercism/android/ar;

    .line 8095
    iget-object v5, v5, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 9072
    iget-object v5, v5, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 9081
    iget-object v5, v5, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 777
    const-string v6, "/android_v2/handle_exceptions"

    invoke-direct {v4, v5, v6}, Lcrittercism/android/cu;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcrittercism/android/cu;->a()Ljava/net/URL;

    move-result-object v4

    invoke-direct {v3, v4}, Lcrittercism/android/cv;-><init>(Ljava/net/URL;)V

    const/4 v4, 0x0

    invoke-direct {v2, v0, v3, v4}, Lcrittercism/android/dc;-><init>(Lcrittercism/android/cp;Lcrittercism/android/cv;Lcrittercism/android/cr;)V

    invoke-virtual {v2}, Lcrittercism/android/dc;->run()V

    .line 781
    iget-object v0, p0, Lcrittercism/android/ar$5;->c:Lcrittercism/android/ar;

    .line 9095
    iget v2, v0, Lcrittercism/android/ar;->E:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lcrittercism/android/ar;->E:I

    .line 782
    iget-object v0, p0, Lcrittercism/android/ar$5;->c:Lcrittercism/android/ar;

    .line 10095
    iget-object v0, v0, Lcrittercism/android/ar;->p:Lcrittercism/android/co;

    .line 782
    invoke-virtual {v0}, Lcrittercism/android/co;->b()V

    .line 785
    :cond_1
    monitor-exit v1

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

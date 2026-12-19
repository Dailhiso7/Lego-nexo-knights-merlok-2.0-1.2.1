.class public final Lcrittercism/android/ar;
.super Ljava/lang/Object;

# interfaces
.implements Lcrittercism/android/ak;
.implements Lcrittercism/android/am;
.implements Lcrittercism/android/an;
.implements Lcrittercism/android/g;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcrittercism/android/ar$4;,
        Lcrittercism/android/ar$a;,
        Lcrittercism/android/ar$b;
    }
.end annotation


# static fields
.field static a:Lcrittercism/android/ar;


# instance fields
.field A:Lcrittercism/android/dn;

.field public B:Lcrittercism/android/ba;

.field public C:Ljava/util/Map;

.field public D:Lcrittercism/android/dl;

.field E:I

.field public F:Z

.field public G:Ljava/util/Set;

.field private H:Lcrittercism/android/do;

.field private I:Lcrittercism/android/bk;

.field private J:Lcrittercism/android/bk;

.field private K:Lcrittercism/android/aj;

.field private L:Ljava/lang/String;

.field public b:Z

.field public c:Landroid/content/Context;

.field public d:Ljava/lang/String;

.field public final e:Landroid/os/ConditionVariable;

.field public f:Lcrittercism/android/dk;

.field g:Lcrittercism/android/bk;

.field h:Lcrittercism/android/bk;

.field i:Lcrittercism/android/bk;

.field j:Lcrittercism/android/bk;

.field k:Lcrittercism/android/bk;

.field l:Lcrittercism/android/bk;

.field m:Lcrittercism/android/bk;

.field n:Lcrittercism/android/bk;

.field o:Lcrittercism/android/bk;

.field p:Lcrittercism/android/co;

.field public q:Lcrittercism/android/cz;

.field r:Lcrittercism/android/h;

.field s:Ljava/util/concurrent/ExecutorService;

.field public t:Ljava/util/concurrent/ExecutorService;

.field u:Z

.field public v:Z

.field public w:Lcom/crittercism/app/CrittercismConfig;

.field public x:Lcrittercism/android/at;

.field protected y:Lcrittercism/android/f;

.field public z:Lcrittercism/android/dj;


# direct methods
.method protected constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    iput-boolean v2, p0, Lcrittercism/android/ar;->b:Z

    .line 105
    iput-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    .line 106
    iput-object v1, p0, Lcrittercism/android/ar;->d:Ljava/lang/String;

    .line 109
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0, v2}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object v0, p0, Lcrittercism/android/ar;->e:Landroid/os/ConditionVariable;

    .line 111
    new-instance v0, Lcrittercism/android/dk;

    invoke-direct {v0}, Lcrittercism/android/dk;-><init>()V

    iput-object v0, p0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 112
    new-instance v0, Lcrittercism/android/do;

    invoke-direct {v0}, Lcrittercism/android/do;-><init>()V

    iput-object v0, p0, Lcrittercism/android/ar;->H:Lcrittercism/android/do;

    .line 125
    iput-object v1, p0, Lcrittercism/android/ar;->p:Lcrittercism/android/co;

    .line 127
    iput-object v1, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    .line 128
    iput-object v1, p0, Lcrittercism/android/ar;->r:Lcrittercism/android/h;

    .line 131
    new-instance v0, Lcrittercism/android/dr;

    invoke-direct {v0}, Lcrittercism/android/dr;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/ar;->s:Ljava/util/concurrent/ExecutorService;

    .line 134
    new-instance v0, Lcrittercism/android/dr;

    invoke-direct {v0}, Lcrittercism/android/dr;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/ar;->t:Ljava/util/concurrent/ExecutorService;

    .line 138
    iput-boolean v2, p0, Lcrittercism/android/ar;->u:Z

    .line 139
    iput-boolean v2, p0, Lcrittercism/android/ar;->v:Z

    .line 141
    const-string v0, ""

    iput-object v0, p0, Lcrittercism/android/ar;->L:Ljava/lang/String;

    .line 150
    iput-object v1, p0, Lcrittercism/android/ar;->A:Lcrittercism/android/dn;

    .line 153
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcrittercism/android/ar;->C:Ljava/util/Map;

    .line 154
    iput-object v1, p0, Lcrittercism/android/ar;->D:Lcrittercism/android/dl;

    .line 156
    iput v2, p0, Lcrittercism/android/ar;->E:I

    .line 157
    iput-boolean v2, p0, Lcrittercism/android/ar;->F:Z

    .line 159
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcrittercism/android/ar;->G:Ljava/util/Set;

    .line 163
    new-instance v0, Lcrittercism/android/f;

    iget-object v1, p0, Lcrittercism/android/ar;->t:Ljava/util/concurrent/ExecutorService;

    invoke-direct {v0, v1}, Lcrittercism/android/f;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object v0, p0, Lcrittercism/android/ar;->y:Lcrittercism/android/f;

    .line 164
    return-void
.end method

.method public static C()Lcrittercism/android/ar;
    .locals 1

    .prologue
    .line 167
    sget-object v0, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    if-nez v0, :cond_0

    .line 168
    new-instance v0, Lcrittercism/android/ar;

    invoke-direct {v0}, Lcrittercism/android/ar;-><init>()V

    sput-object v0, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 171
    :cond_0
    sget-object v0, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    return-object v0
.end method

.method private static H()Z
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 274
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    move v0, v1

    .line 276
    :goto_0
    array-length v3, v2

    if-ge v0, v3, :cond_1

    .line 277
    aget-object v3, v2, v0

    .line 278
    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "onCreate"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "onResume"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 280
    :cond_0
    const/4 v1, 0x1

    .line 283
    :cond_1
    return v1

    .line 276
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private I()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v3, 0x0

    .line 338
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v4

    .line 339
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v5

    .line 342
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 344
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v1

    .line 347
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v2, v3

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 348
    iget v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->uid:I

    if-ne v1, v4, :cond_4

    .line 349
    add-int/lit8 v1, v2, 0x1

    :goto_1
    move v2, v1

    .line 351
    goto :goto_0

    .line 353
    :cond_0
    if-gt v2, v7, :cond_2

    .line 354
    iput-boolean v3, p0, Lcrittercism/android/ar;->v:Z

    .line 369
    :cond_1
    :goto_2
    return-void

    .line 358
    :cond_2
    const v1, 0x7fffffff

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object v0

    .line 363
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningServiceInfo;

    .line 364
    iget v0, v0, Landroid/app/ActivityManager$RunningServiceInfo;->pid:I

    if-ne v0, v5, :cond_3

    .line 365
    iput-boolean v7, p0, Lcrittercism/android/ar;->v:Z

    goto :goto_2

    :cond_4
    move v1, v2

    goto :goto_1
.end method

.method private J()Ljava/lang/String;
    .locals 2

    .prologue
    .line 637
    :try_start_0
    iget-object v0, p0, Lcrittercism/android/ar;->L:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcrittercism/android/ar;->L:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 638
    :cond_0
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/ar;->L:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 645
    :cond_1
    :goto_0
    iget-object v0, p0, Lcrittercism/android/ar;->L:Ljava/lang/String;

    return-object v0

    .line 642
    :catch_0
    move-exception v0

    const-string v0, "Call to getPackageName() failed.  Please contact us at support@crittercism.com."

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 643
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    iput-object v0, p0, Lcrittercism/android/ar;->L:Ljava/lang/String;

    goto :goto_0
.end method


# virtual methods
.method public final A()V
    .locals 3

    .prologue
    .line 968
    iget-boolean v0, p0, Lcrittercism/android/ar;->v:Z

    if-eqz v0, :cond_1

    .line 969
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->f:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcrittercism/android/bk;->a(Landroid/content/Context;)Lcrittercism/android/bk;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/ar;->k:Lcrittercism/android/bk;

    .line 976
    :goto_0
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->h:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->J:Lcrittercism/android/bk;

    .line 977
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->g:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->l:Lcrittercism/android/bk;

    .line 978
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->k:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->m:Lcrittercism/android/bk;

    .line 980
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->a:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->g:Lcrittercism/android/bk;

    .line 981
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->b:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->h:Lcrittercism/android/bk;

    .line 982
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->c:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->I:Lcrittercism/android/bk;

    .line 983
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->d:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->i:Lcrittercism/android/bk;

    .line 984
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->e:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->j:Lcrittercism/android/bk;

    .line 985
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->i:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->n:Lcrittercism/android/bk;

    .line 986
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->j:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->o:Lcrittercism/android/bk;

    .line 987
    iget-boolean v0, p0, Lcrittercism/android/ar;->v:Z

    if-nez v0, :cond_0

    .line 988
    new-instance v0, Lcrittercism/android/dn;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    iget-object v2, p0, Lcrittercism/android/ar;->d:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/dn;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcrittercism/android/ar;->A:Lcrittercism/android/dn;

    .line 990
    :cond_0
    return-void

    .line 973
    :cond_1
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->f:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    iput-object v0, p0, Lcrittercism/android/ar;->k:Lcrittercism/android/bk;

    goto/16 :goto_0
.end method

.method public final B()Z
    .locals 1

    .prologue
    .line 182
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final D()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Initializing Crittercism 5.4.3 for App ID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcrittercism/android/ar;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->c(Ljava/lang/String;)V

    .line 219
    new-instance v0, Lcrittercism/android/bf;

    iget-object v1, p0, Lcrittercism/android/ar;->d:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcrittercism/android/bf;-><init>(Ljava/lang/String;)V

    .line 221
    new-instance v1, Lcrittercism/android/at;

    iget-object v2, p0, Lcrittercism/android/ar;->w:Lcom/crittercism/app/CrittercismConfig;

    invoke-direct {v1, v0, v2}, Lcrittercism/android/at;-><init>(Lcrittercism/android/bf;Lcom/crittercism/app/CrittercismConfig;)V

    iput-object v1, p0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 222
    new-instance v0, Lcrittercism/android/aj;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    iget-object v2, p0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/aj;-><init>(Landroid/content/Context;Lcom/crittercism/app/CrittercismConfig;)V

    iput-object v0, p0, Lcrittercism/android/ar;->K:Lcrittercism/android/aj;

    .line 223
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/ar;->L:Ljava/lang/String;

    .line 225
    new-instance v0, Lcrittercism/android/dj;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcrittercism/android/dj;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcrittercism/android/ar;->z:Lcrittercism/android/dj;

    .line 227
    invoke-direct {p0}, Lcrittercism/android/ar;->I()V

    .line 228
    const-wide v0, 0xdf8475800L

    .line 229
    iget-boolean v2, p0, Lcrittercism/android/ar;->v:Z

    if-eqz v2, :cond_0

    .line 230
    const-wide v0, 0x2cb417800L

    .line 232
    :cond_0
    new-instance v2, Lcrittercism/android/co;

    invoke-direct {v2, v0, v1}, Lcrittercism/android/co;-><init>(J)V

    iput-object v2, p0, Lcrittercism/android/ar;->p:Lcrittercism/android/co;

    .line 235
    invoke-static {}, Lcrittercism/android/ar;->H()Z

    move-result v0

    if-nez v0, :cond_1

    .line 236
    const-string v0, "Crittercism should be initialized in onCreate() of MainActivity"

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 239
    :cond_1
    iget-object v0, p0, Lcrittercism/android/ar;->K:Lcrittercism/android/aj;

    invoke-static {v0}, Lcrittercism/android/bp;->a(Lcrittercism/android/aj;)V

    .line 240
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-static {v0}, Lcrittercism/android/bp;->a(Landroid/content/Context;)V

    .line 241
    new-instance v0, Lcrittercism/android/bu;

    invoke-direct {v0}, Lcrittercism/android/bu;-><init>()V

    invoke-static {v0}, Lcrittercism/android/bp;->a(Lcrittercism/android/bt;)V

    .line 242
    new-instance v0, Lcrittercism/android/ax;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    iget-object v2, p0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/ax;-><init>(Landroid/content/Context;Lcom/crittercism/app/CrittercismConfig;)V

    invoke-static {v0}, Lcrittercism/android/bp;->a(Lcrittercism/android/ax;)V

    .line 2058
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcrittercism/android/ar$a;

    invoke-direct {v1, v6}, Lcrittercism/android/ar$a;-><init>(B)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2059
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2061
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 245
    :goto_0
    new-instance v0, Lcrittercism/android/cz;

    iget-object v1, p0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    iget-object v2, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    move-object v3, p0

    move-object v4, p0

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lcrittercism/android/cz;-><init>(Lcrittercism/android/at;Landroid/content/Context;Lcrittercism/android/am;Lcrittercism/android/an;Lcrittercism/android/ak;)V

    iput-object v0, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    .line 246
    iget-boolean v0, p0, Lcrittercism/android/ar;->v:Z

    if-nez v0, :cond_2

    .line 247
    new-instance v0, Lcrittercism/android/dt;

    iget-object v1, p0, Lcrittercism/android/ar;->t:Ljava/util/concurrent/ExecutorService;

    iget-object v2, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    iget-object v3, p0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    invoke-direct {v0, p0, v1, v2, v3}, Lcrittercism/android/dt;-><init>(Lcrittercism/android/am;Ljava/util/concurrent/ExecutorService;Lcrittercism/android/cz;Lcrittercism/android/dk;)V

    .line 250
    invoke-static {v0}, Lcrittercism/android/dp;->a(Lcrittercism/android/dt;)V

    .line 257
    :cond_2
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 258
    instance-of v1, v0, Lcrittercism/android/aq;

    if-nez v1, :cond_3

    .line 259
    new-instance v1, Lcrittercism/android/aq;

    invoke-direct {v1, p0, v0}, Lcrittercism/android/aq;-><init>(Lcrittercism/android/ar;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 261
    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 2313
    :cond_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xe

    if-lt v0, v1, :cond_6

    .line 2314
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Application;

    if-nez v0, :cond_5

    .line 2315
    const-string v0, "Application context not provided. Automatic breadcrumbs will not be recorded."

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 265
    :goto_1
    iget-boolean v0, p0, Lcrittercism/android/ar;->v:Z

    if-nez v0, :cond_4

    .line 3287
    invoke-static {p0}, Lcrittercism/android/ay;->b(Lcrittercism/android/ar;)V

    .line 3288
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    .line 3291
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_4

    .line 3292
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    .line 3293
    new-instance v1, Lcrittercism/android/ar$b;

    invoke-direct {v1, v6}, Lcrittercism/android/ar$b;-><init>(B)V

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 269
    :cond_4
    new-instance v0, Lcrittercism/android/dq;

    iget-object v1, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    invoke-direct {v0, v1}, Lcrittercism/android/dq;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Lcrittercism/android/dq;->start()V

    .line 270
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcrittercism/android/ar;->b:Z

    .line 271
    return-void

    .line 2063
    :catch_0
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 2319
    :cond_5
    const-string v0, "registering lifecycle callbacks"

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 2320
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    check-cast v0, Landroid/app/Application;

    .line 2321
    new-instance v1, Lcrittercism/android/al;

    iget-object v2, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-direct {v1, v2, p0}, Lcrittercism/android/al;-><init>(Landroid/content/Context;Lcrittercism/android/ar;)V

    .line 2323
    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    goto :goto_1

    .line 2325
    :cond_6
    const-string v0, "API Level is less than 14. Automatic breadcrumbs are not supported."

    invoke-static {v0}, Lcrittercism/android/dp;->c(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public final E()V
    .locals 1
    .annotation build Landroid/annotation/TargetApi;
        value = 0x5
    .end annotation

    .prologue
    .line 1293
    iget-object v0, p0, Lcrittercism/android/ar;->D:Lcrittercism/android/dl;

    if-eqz v0, :cond_0

    .line 1294
    iget-object v0, p0, Lcrittercism/android/ar;->D:Lcrittercism/android/dl;

    invoke-virtual {v0}, Lcrittercism/android/dl;->d()V

    .line 1296
    :cond_0
    return-void
.end method

.method public final F()Ljava/lang/String;
    .locals 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x5
    .end annotation

    .prologue
    .line 1331
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1332
    invoke-direct {p0}, Lcrittercism/android/ar;->J()Ljava/lang/String;

    move-result-object v2

    .line 1333
    const/4 v0, 0x0

    .line 1334
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 1335
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1336
    invoke-static {v0}, Lcrittercism/android/dh;->a(Ljava/lang/String;)Lcrittercism/android/df;

    move-result-object v0

    .line 1337
    if-eqz v0, :cond_1

    .line 1338
    invoke-interface {v0, v2}, Lcrittercism/android/df;->a(Ljava/lang/String;)Lcrittercism/android/de;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/de;->a()Ljava/lang/String;

    move-result-object v0

    .line 1344
    :cond_0
    :goto_0
    return-object v0

    .line 1340
    :cond_1
    const-string v0, "Could not find app market for this app.  Will try rate-my-app test target in config."

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 1341
    iget-object v0, p0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    invoke-virtual {v0}, Lcrittercism/android/at;->getRateMyAppTestTarget()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public final G()V
    .locals 2

    .prologue
    .line 1498
    iget-boolean v0, p0, Lcrittercism/android/ar;->v:Z

    if-eqz v0, :cond_1

    .line 1527
    :cond_0
    :goto_0
    return-void

    .line 1504
    :cond_1
    new-instance v0, Lcrittercism/android/ar$3;

    invoke-direct {v0, p0, p0}, Lcrittercism/android/ar$3;-><init>(Lcrittercism/android/ar;Lcrittercism/android/ar;)V

    .line 1524
    iget-object v1, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    invoke-virtual {v1, v0}, Lcrittercism/android/cz;->a(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1525
    iget-object v1, p0, Lcrittercism/android/ar;->s:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/AlertDialog;
    .locals 5

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1403
    .line 18304
    iget-object v2, p0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    invoke-virtual {v2}, Lcrittercism/android/dk;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 18305
    const-string v2, "User has opted out of crittercism. generateRateMyAppAlertDialog returning null."

    .line 18307
    invoke-static {v2}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 1403
    :goto_0
    if-nez v1, :cond_5

    .line 1455
    :goto_1
    return-object v0

    .line 18311
    :cond_0
    instance-of v2, p1, Landroid/app/Activity;

    if-nez v2, :cond_1

    .line 18312
    const-string v2, "Context object must be an instance of Activity for AlertDialog to form correctly.  generateRateMyAppAlertDialog returning null."

    invoke-static {v2}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 18316
    :cond_1
    if-eqz p3, :cond_2

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    .line 18317
    :cond_2
    const-string v2, "Message has to be a non-empty string.  generateRateMyAppAlertDialog returning null."

    invoke-static {v2}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 18322
    :cond_3
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v3, 0x5

    if-ge v2, v3, :cond_4

    .line 18323
    const-string v2, "Rate my app not supported below api level 5"

    invoke-static {v2}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 18326
    :cond_4
    const/4 v1, 0x1

    goto :goto_0

    .line 1407
    :cond_5
    invoke-virtual {p0}, Lcrittercism/android/ar;->F()Ljava/lang/String;

    move-result-object v1

    .line 1408
    if-nez v1, :cond_6

    .line 1409
    const-string v1, "Cannot create proper URI to open app market.  Returning null."

    invoke-static {v1}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 1413
    :cond_6
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1414
    invoke-virtual {v2, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1419
    :try_start_0
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 1425
    const/4 v2, -0x1

    const-string v3, "Yes"

    new-instance v4, Lcrittercism/android/ar$10;

    invoke-direct {v4, p0, v1}, Lcrittercism/android/ar$10;-><init>(Lcrittercism/android/ar;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3, v4}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 1435
    const/4 v1, -0x2

    const-string v2, "No"

    new-instance v3, Lcrittercism/android/ar$11;

    invoke-direct {v3, p0}, Lcrittercism/android/ar$11;-><init>(Lcrittercism/android/ar;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 1445
    const/4 v1, -0x3

    const-string v2, "Maybe Later"

    new-instance v3, Lcrittercism/android/ar$12;

    invoke-direct {v3, p0}, Lcrittercism/android/ar$12;-><init>(Lcrittercism/android/ar;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_1

    .line 1421
    :catch_0
    move-exception v1

    const-string v1, "Failed to create AlertDialog instance from AlertDialog.Builder.  Did you remember to call Looper.prepare() before calling Crittercism.generateRateMyAppAlertDialog()?"

    invoke-static {v1}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public final a()Ljava/lang/String;
    .locals 1

    .prologue
    .line 910
    iget-object v0, p0, Lcrittercism/android/ar;->d:Ljava/lang/String;

    .line 912
    if-nez v0, :cond_0

    .line 913
    const-string v0, ""

    .line 916
    :cond_0
    return-object v0
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 1108
    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1111
    if-eqz v1, :cond_0

    .line 1112
    invoke-interface {v1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1115
    :cond_0
    return-object v0
.end method

.method public final a(Lcrittercism/android/az;)V
    .locals 6

    .prologue
    .line 1133
    iget-object v0, p0, Lcrittercism/android/ar;->B:Lcrittercism/android/ba;

    if-nez v0, :cond_1

    .line 1144
    :cond_0
    :goto_0
    return-void

    .line 1137
    :cond_1
    invoke-static {p1}, Lcrittercism/android/ay;->a(Lcrittercism/android/az;)V

    .line 1138
    invoke-static {}, Lcrittercism/android/ay;->j()V

    .line 15091
    iget-boolean v0, p1, Lcrittercism/android/az;->a:Z

    .line 1140
    if-eqz v0, :cond_0

    .line 1141
    iget-object v0, p0, Lcrittercism/android/ar;->B:Lcrittercism/android/ba;

    .line 15095
    iget v1, p1, Lcrittercism/android/az;->b:I

    .line 1141
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 15156
    int-to-long v4, v1

    invoke-virtual {v2, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    iput-wide v2, v0, Lcrittercism/android/ba;->a:J

    .line 1142
    iget-object v0, p0, Lcrittercism/android/ar;->B:Lcrittercism/android/ba;

    .line 16132
    iget-object v0, v0, Lcrittercism/android/ba;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    goto :goto_0
.end method

.method public final a(Lcrittercism/android/ca;)V
    .locals 2

    .prologue
    .line 888
    iget-object v0, p0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 902
    :cond_0
    :goto_0
    return-void

    .line 892
    :cond_1
    new-instance v0, Lcrittercism/android/ar$9;

    invoke-direct {v0, p0, p1}, Lcrittercism/android/ar$9;-><init>(Lcrittercism/android/ar;Lcrittercism/android/ca;)V

    .line 899
    iget-object v1, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    invoke-virtual {v1, v0}, Lcrittercism/android/cz;->a(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 900
    iget-object v1, p0, Lcrittercism/android/ar;->t:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public final a(Lcrittercism/android/d;)V
    .locals 2

    .prologue
    .line 876
    new-instance v0, Lcrittercism/android/ar$8;

    invoke-direct {v0, p0, p1}, Lcrittercism/android/ar$8;-><init>(Lcrittercism/android/ar;Lcrittercism/android/d;)V

    .line 882
    iget-object v1, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    invoke-virtual {v1, v0}, Lcrittercism/android/cz;->a(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 883
    iget-object v1, p0, Lcrittercism/android/ar;->t:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 885
    :cond_0
    return-void
.end method

.method public final a(Lcrittercism/android/i;)V
    .locals 6

    .prologue
    .line 1164
    iget-object v0, p0, Lcrittercism/android/ar;->r:Lcrittercism/android/h;

    if-nez v0, :cond_1

    .line 1173
    :cond_0
    :goto_0
    return-void

    .line 16277
    :cond_1
    iget-boolean v0, p1, Lcrittercism/android/i;->a:Z

    .line 1168
    if-eqz v0, :cond_0

    .line 16294
    iget-boolean v0, p1, Lcrittercism/android/i;->c:Z

    .line 1168
    if-nez v0, :cond_0

    .line 1169
    const-string v0, "Enabling OPTMZ"

    invoke-static {v0}, Lcrittercism/android/dp;->c(Ljava/lang/String;)V

    .line 1170
    iget-object v0, p0, Lcrittercism/android/ar;->r:Lcrittercism/android/h;

    .line 16314
    iget v1, p1, Lcrittercism/android/i;->d:I

    .line 1170
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 16477
    int-to-long v4, v1

    invoke-virtual {v2, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    iput-wide v2, v0, Lcrittercism/android/h;->b:J

    .line 1171
    iget-object v0, p0, Lcrittercism/android/ar;->r:Lcrittercism/android/h;

    .line 17210
    iget-object v0, v0, Lcrittercism/android/h;->a:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    goto :goto_0
.end method

.method public final a(Ljava/lang/String;)V
    .locals 2
    .annotation build Landroid/annotation/TargetApi;
        value = 0x5
    .end annotation

    .prologue
    .line 1279
    iget-object v0, p0, Lcrittercism/android/ar;->D:Lcrittercism/android/dl;

    if-eqz v0, :cond_0

    .line 1280
    iget-object v0, p0, Lcrittercism/android/ar;->D:Lcrittercism/android/dl;

    invoke-virtual {v0}, Lcrittercism/android/dl;->d()V

    .line 1283
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1284
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1285
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1286
    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 1287
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .prologue
    .line 1193
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1194
    if-eqz v0, :cond_0

    .line 1195
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1196
    if-eqz v0, :cond_0

    .line 1197
    invoke-interface {v0, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1198
    invoke-interface {v0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1199
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1202
    :cond_0
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 1119
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1121
    if-eqz v0, :cond_0

    .line 1122
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1123
    if-eqz v0, :cond_0

    .line 1124
    invoke-interface {v0, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1125
    invoke-interface {v0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1126
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1129
    :cond_0
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/net/URL;JJJILjava/lang/Exception;J)V
    .locals 7

    .prologue
    .line 475
    if-nez p1, :cond_0

    .line 476
    const-string v2, "Null HTTP request method provided. Endpoint will not be logged."

    invoke-static {v2}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    .line 563
    :goto_0
    return-void

    .line 479
    :cond_0
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 480
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 481
    const-string v4, "GET"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 482
    const-string v4, "POST"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 483
    const-string v4, "HEAD"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 484
    const-string v4, "PUT"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 485
    const-string v4, "DELETE"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 486
    const-string v4, "TRACE"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 487
    const-string v4, "OPTIONS"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 488
    const-string v4, "CONNECT"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 489
    const-string v4, "PATCH"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 490
    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 491
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Logging endpoint with invalid HTTP request method: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 496
    :cond_1
    if-nez p2, :cond_2

    .line 497
    const-string v2, "Null URL provided. Endpoint will not be logged"

    invoke-static {v2}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 501
    :cond_2
    const-wide/16 v4, 0x0

    cmp-long v3, p5, v4

    if-ltz v3, :cond_3

    const-wide/16 v4, 0x0

    cmp-long v3, p7, v4

    if-gez v3, :cond_4

    .line 502
    :cond_3
    const-string v2, "Invalid byte values. Bytes need to be non-negative. Endpoint will not be logged."

    invoke-static {v2}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 506
    :cond_4
    if-eqz p9, :cond_7

    .line 507
    const/16 v3, 0x64

    move/from16 v0, p9

    if-lt v0, v3, :cond_5

    const/16 v3, 0x258

    move/from16 v0, p9

    if-lt v0, v3, :cond_6

    .line 508
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Logging endpoint with invalid HTTP response code: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p9 .. p9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 520
    :cond_6
    :goto_1
    new-instance v3, Lcrittercism/android/e;

    iget-object v4, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcrittercism/android/e;-><init>(Landroid/content/Context;)V

    .line 522
    invoke-virtual {v3}, Lcrittercism/android/e;->a()Lcrittercism/android/b;

    move-result-object v3

    .line 529
    const-wide/16 v4, 0x0

    cmp-long v4, p3, v4

    if-gez v4, :cond_8

    .line 530
    const-string v2, "Invalid latency. Endpoint will not be logged."

    invoke-static {v2}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 511
    :cond_7
    if-nez p10, :cond_6

    .line 512
    const-string v3, "Logging endpoint with null error and response code of 0."

    invoke-static {v3}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    goto :goto_1

    .line 536
    :cond_8
    const-wide/16 v4, 0x0

    cmp-long v4, p11, v4

    if-gez v4, :cond_9

    .line 537
    const-string v2, "Invalid start time. Endpoint will not be logged."

    invoke-static {v2}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 541
    :cond_9
    new-instance v4, Lcrittercism/android/d;

    invoke-direct {v4}, Lcrittercism/android/d;-><init>()V

    .line 11325
    iput-object v2, v4, Lcrittercism/android/d;->h:Ljava/lang/String;

    .line 543
    invoke-virtual {p2}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcrittercism/android/d;->a(Ljava/lang/String;)V

    .line 544
    invoke-virtual {v4, p5, p6}, Lcrittercism/android/d;->a(J)V

    .line 545
    invoke-virtual {v4, p7, p8}, Lcrittercism/android/d;->b(J)V

    .line 12174
    move/from16 v0, p9

    iput v0, v4, Lcrittercism/android/d;->g:I

    .line 12275
    iput-object v3, v4, Lcrittercism/android/d;->l:Lcrittercism/android/b;

    .line 548
    move-wide/from16 v0, p11

    invoke-virtual {v4, v0, v1}, Lcrittercism/android/d;->c(J)V

    .line 549
    add-long v2, p11, p3

    .line 13260
    iput-wide v2, v4, Lcrittercism/android/d;->b:J

    .line 13261
    const/4 v2, 0x1

    iput-boolean v2, v4, Lcrittercism/android/d;->c:Z

    .line 554
    invoke-static {}, Lcrittercism/android/au;->b()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 555
    invoke-static {}, Lcrittercism/android/au;->a()Landroid/location/Location;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcrittercism/android/d;->a(Landroid/location/Location;)V

    .line 559
    :cond_a
    move-object/from16 v0, p10

    invoke-virtual {v4, v0}, Lcrittercism/android/d;->a(Ljava/lang/Throwable;)V

    .line 560
    iget-object v2, p0, Lcrittercism/android/ar;->y:Lcrittercism/android/f;

    sget-object v3, Lcrittercism/android/d$a;->l:Lcrittercism/android/d$a;

    invoke-virtual {v2, v4, v3}, Lcrittercism/android/f;->a(Lcrittercism/android/d;Lcrittercism/android/d$a;)V

    goto/16 :goto_0
.end method

.method public final a(Ljava/lang/Throwable;)V
    .locals 8

    .prologue
    const/4 v5, 0x0

    .line 376
    iget-object v0, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    if-nez v0, :cond_1

    .line 378
    const-string v0, "Unable to handle application crash. Crittercism not yet initialized"

    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    .line 6468
    :cond_0
    :goto_0
    return-void

    .line 382
    :cond_1
    iget-object v0, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    .line 3443
    iget-object v0, v0, Lcrittercism/android/cz;->a:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    .line 384
    iget-object v0, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcrittercism/android/di;->a(Landroid/content/Context;Z)V

    .line 386
    iget-object v0, p0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z

    move-result v0

    if-nez v0, :cond_0

    .line 387
    iget-boolean v0, p0, Lcrittercism/android/ar;->v:Z

    if-eqz v0, :cond_2

    .line 4396
    new-instance v0, Lcrittercism/android/bc;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-direct {v0, p1, v2, v3}, Lcrittercism/android/bc;-><init>(Ljava/lang/Throwable;J)V

    .line 4397
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Lcrittercism/android/bc;->b()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    .line 4398
    new-instance v1, Lcrittercism/android/cn;

    invoke-direct {v1, p0}, Lcrittercism/android/cn;-><init>(Lcrittercism/android/ak;)V

    sget-object v2, Lcrittercism/android/bj;->e:Lcrittercism/android/bj;

    .line 5135
    iget-object v2, v2, Lcrittercism/android/bj;->q:Ljava/lang/String;

    .line 4398
    invoke-virtual {v1, v2, v0}, Lcrittercism/android/cn;->a(Ljava/lang/String;Lorg/json/JSONArray;)Lcrittercism/android/cn;

    move-result-object v0

    .line 4400
    new-instance v1, Lcrittercism/android/dc;

    new-instance v2, Lcrittercism/android/cv;

    new-instance v3, Lcrittercism/android/cu;

    iget-object v4, p0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 6072
    iget-object v4, v4, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 6081
    iget-object v4, v4, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 4400
    const-string v6, "/android_v2/handle_crashes"

    invoke-direct {v3, v4, v6}, Lcrittercism/android/cu;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcrittercism/android/cu;->a()Ljava/net/URL;

    move-result-object v3

    invoke-direct {v2, v3}, Lcrittercism/android/cv;-><init>(Ljava/net/URL;)V

    invoke-direct {v1, v0, v2, v5}, Lcrittercism/android/dc;-><init>(Lcrittercism/android/cp;Lcrittercism/android/cv;Lcrittercism/android/cr;)V

    invoke-virtual {v1}, Lcrittercism/android/dc;->run()V

    goto :goto_0

    .line 6406
    :cond_2
    instance-of v0, p1, Lcom/crittercism/integrations/PluginException;

    invoke-static {p0, v0}, Lcrittercism/android/ay;->a(Lcrittercism/android/ar;Z)Ljava/util/List;

    move-result-object v0

    .line 6408
    new-instance v1, Lcrittercism/android/bc;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-direct {v1, p1, v2, v3}, Lcrittercism/android/bc;-><init>(Ljava/lang/Throwable;J)V

    .line 6409
    const-string v2, "crashed_session"

    iget-object v3, p0, Lcrittercism/android/ar;->k:Lcrittercism/android/bk;

    invoke-virtual {v1, v2, v3}, Lcrittercism/android/bc;->a(Ljava/lang/String;Lcrittercism/android/bk;)V

    .line 6411
    iget-object v2, p0, Lcrittercism/android/ar;->J:Lcrittercism/android/bk;

    invoke-virtual {v2}, Lcrittercism/android/bk;->b()I

    move-result v2

    if-lez v2, :cond_3

    .line 6412
    const-string v2, "previous_session"

    iget-object v3, p0, Lcrittercism/android/ar;->J:Lcrittercism/android/bk;

    invoke-virtual {v1, v2, v3}, Lcrittercism/android/bc;->a(Ljava/lang/String;Lcrittercism/android/bk;)V

    .line 6415
    :cond_3
    iget-object v2, p0, Lcrittercism/android/ar;->l:Lcrittercism/android/bk;

    invoke-virtual {v1, v2}, Lcrittercism/android/bc;->a(Lcrittercism/android/bk;)V

    .line 6416
    iget-object v2, p0, Lcrittercism/android/ar;->m:Lcrittercism/android/bk;

    invoke-virtual {v1, v2}, Lcrittercism/android/bc;->b(Lcrittercism/android/bk;)V

    .line 6417
    invoke-virtual {v1}, Lcrittercism/android/bc;->a()V

    .line 6418
    invoke-virtual {v1, v0}, Lcrittercism/android/bc;->a(Ljava/util/List;)V

    .line 6419
    iget-object v0, p0, Lcrittercism/android/ar;->j:Lcrittercism/android/bk;

    invoke-virtual {v0, v1}, Lcrittercism/android/bk;->a(Lcrittercism/android/bz;)Z

    .line 6421
    new-instance v0, Lcrittercism/android/cy;

    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcrittercism/android/cy;-><init>(Landroid/content/Context;)V

    .line 6993
    iget-object v1, p0, Lcrittercism/android/ar;->g:Lcrittercism/android/bk;

    .line 6422
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v3, p0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 7096
    iget-object v3, v3, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 8089
    iget-object v3, v3, Lcrittercism/android/bf;->d:Ljava/lang/String;

    .line 6422
    const-string v4, "/v0/appload"

    new-instance v7, Lcrittercism/android/cl$b;

    invoke-direct {v7}, Lcrittercism/android/cl$b;-><init>()V

    move-object v6, p0

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 8997
    iget-object v1, p0, Lcrittercism/android/ar;->h:Lcrittercism/android/bk;

    .line 6431
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v3, p0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 9072
    iget-object v3, v3, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 9081
    iget-object v3, v3, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 6431
    const-string v4, "/android_v2/handle_exceptions"

    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    move-object v6, p0

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 10005
    iget-object v1, p0, Lcrittercism/android/ar;->i:Lcrittercism/android/bk;

    .line 6440
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v3, p0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 10072
    iget-object v3, v3, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 10081
    iget-object v3, v3, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 6440
    const-string v4, "/android_v2/handle_ndk_crashes"

    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    move-object v6, p0

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 11009
    iget-object v1, p0, Lcrittercism/android/ar;->j:Lcrittercism/android/bk;

    .line 6449
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v3, p0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 11072
    iget-object v3, v3, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 11081
    iget-object v3, v3, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 6449
    const-string v4, "/android_v2/handle_crashes"

    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    move-object v6, p0

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 6459
    :try_start_0
    invoke-virtual {v0}, Lcrittercism/android/cy;->a()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_0

    .line 6460
    :catch_0
    move-exception v0

    .line 6461
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "InterruptedException in logCrashException: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 6462
    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/Throwable;)V

    goto/16 :goto_0

    .line 6464
    :catch_1
    move-exception v0

    .line 6465
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected throwable in logCrashException: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 6466
    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/Throwable;)V

    goto/16 :goto_0
.end method

.method public final a(Lorg/json/JSONObject;)V
    .locals 2

    .prologue
    .line 1469
    iget-boolean v0, p0, Lcrittercism/android/ar;->v:Z

    if-eqz v0, :cond_1

    .line 1495
    :cond_0
    :goto_0
    return-void

    .line 1475
    :cond_1
    new-instance v0, Lcrittercism/android/ar$2;

    invoke-direct {v0, p0, p0, p1}, Lcrittercism/android/ar$2;-><init>(Lcrittercism/android/ar;Lcrittercism/android/ar;Lorg/json/JSONObject;)V

    .line 1491
    iget-object v1, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    invoke-virtual {v1, v0}, Lcrittercism/android/cz;->a(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1492
    iget-object v1, p0, Lcrittercism/android/ar;->t:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public final b(Ljava/lang/String;)I
    .locals 3

    .prologue
    const/4 v1, -0x1

    .line 1620
    .line 1622
    iget-boolean v0, p0, Lcrittercism/android/ar;->v:Z

    if-eqz v0, :cond_0

    .line 1623
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Transactions are not supported for services. Returning default value of -1 for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    move v0, v1

    .line 1634
    :goto_0
    return v0

    .line 1628
    :cond_0
    iget-object v2, p0, Lcrittercism/android/ar;->C:Ljava/util/Map;

    monitor-enter v2

    .line 1629
    :try_start_0
    iget-object v0, p0, Lcrittercism/android/ar;->C:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/crittercism/app/Transaction;

    .line 1630
    if-eqz v0, :cond_1

    .line 1631
    invoke-virtual {v0}, Lcom/crittercism/app/Transaction;->d()I

    move-result v0

    .line 1633
    :goto_1
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 1182
    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-virtual {v1, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1185
    if-eqz v1, :cond_0

    .line 1186
    invoke-interface {v1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 1189
    :cond_0
    return v0
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1247
    iget-object v0, p0, Lcrittercism/android/ar;->K:Lcrittercism/android/aj;

    .line 18040
    iget-object v0, v0, Lcrittercism/android/aj;->a:Ljava/lang/String;

    .line 1247
    return-object v0
.end method

.method public final declared-synchronized b(Ljava/lang/Throwable;)V
    .locals 3

    .prologue
    .line 731
    monitor-enter p0

    if-nez p1, :cond_1

    .line 732
    :try_start_0
    const-string v0, "Calling logHandledException with a null java.lang.Throwable. Nothing will be reported to Crittercism"

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 741
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 736
    :cond_1
    :try_start_1
    iget-boolean v0, p0, Lcrittercism/android/ar;->v:Z

    if-eqz v0, :cond_2

    .line 13744
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    .line 13746
    new-instance v2, Lcrittercism/android/ar$5;

    invoke-direct {v2, p0, p1, v0, v1}, Lcrittercism/android/ar$5;-><init>(Lcrittercism/android/ar;Ljava/lang/Throwable;J)V

    .line 13789
    iget-object v0, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    invoke-virtual {v0, v2}, Lcrittercism/android/cz;->a(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 13790
    iget-object v0, p0, Lcrittercism/android/ar;->t:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 731
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    .line 13795
    :cond_2
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    .line 13797
    new-instance v2, Lcrittercism/android/ar$6;

    invoke-direct {v2, p0, p1, v0, v1}, Lcrittercism/android/ar$6;-><init>(Lcrittercism/android/ar;Ljava/lang/Throwable;J)V

    .line 13849
    iget-object v0, p0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    invoke-virtual {v0, v2}, Lcrittercism/android/cz;->a(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 13850
    iget-object v0, p0, Lcrittercism/android/ar;->t:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method public final c()Ljava/lang/String;
    .locals 2

    .prologue
    .line 922
    const-string v0, ""

    .line 924
    iget-object v1, p0, Lcrittercism/android/ar;->z:Lcrittercism/android/dj;

    if-eqz v1, :cond_0

    .line 925
    iget-object v0, p0, Lcrittercism/android/ar;->z:Lcrittercism/android/dj;

    invoke-virtual {v0}, Lcrittercism/android/dj;->a()Ljava/lang/String;

    move-result-object v0

    .line 928
    :cond_0
    return-object v0
.end method

.method public final c(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 1205
    iget-object v1, p0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-virtual {v1, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1208
    if-eqz v1, :cond_0

    .line 1209
    invoke-interface {v1, p2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 1212
    :cond_0
    return v0
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1257
    const-string v0, "5.4.3"

    return-object v0
.end method

.method public final e()I
    .locals 2

    .prologue
    .line 957
    const/4 v0, -0x1

    .line 958
    iget-object v1, p0, Lcrittercism/android/ar;->H:Lcrittercism/android/do;

    if-eqz v1, :cond_0

    .line 959
    iget-object v0, p0, Lcrittercism/android/ar;->H:Lcrittercism/android/do;

    invoke-virtual {v0}, Lcrittercism/android/do;->a()Lcrittercism/android/dm;

    move-result-object v0

    .line 15034
    iget v0, v0, Lcrittercism/android/dm;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 959
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 961
    :cond_0
    return v0
.end method

.method public final f()Ljava/lang/String;
    .locals 1

    .prologue
    .line 938
    new-instance v0, Lcrittercism/android/bp$f;

    invoke-direct {v0}, Lcrittercism/android/bp$f;-><init>()V

    .line 14148
    iget-object v0, v0, Lcrittercism/android/bp$f;->a:Ljava/lang/String;

    .line 938
    return-object v0
.end method

.method public final g()I
    .locals 1

    .prologue
    .line 943
    new-instance v0, Lcrittercism/android/bp$o;

    invoke-direct {v0}, Lcrittercism/android/bp$o;-><init>()V

    .line 14173
    iget-object v0, v0, Lcrittercism/android/bp$o;->a:Ljava/lang/Integer;

    .line 943
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public final h()I
    .locals 1

    .prologue
    .line 948
    new-instance v0, Lcrittercism/android/bp$p;

    invoke-direct {v0}, Lcrittercism/android/bp$p;-><init>()V

    .line 14198
    iget-object v0, v0, Lcrittercism/android/bp$p;->a:Ljava/lang/Integer;

    .line 948
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public final i()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1262
    const-string v0, "Android"

    return-object v0
.end method

.method public final j()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1267
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method public final k()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1272
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    return-object v0
.end method

.method public final l()Lcrittercism/android/do;
    .locals 1

    .prologue
    .line 1013
    iget-object v0, p0, Lcrittercism/android/ar;->H:Lcrittercism/android/do;

    return-object v0
.end method

.method public final m()Lcrittercism/android/dk;
    .locals 1

    .prologue
    .line 1018
    iget-object v0, p0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    return-object v0
.end method

.method public final n()Lcrittercism/android/dl;
    .locals 1

    .prologue
    .line 1678
    iget-object v0, p0, Lcrittercism/android/ar;->D:Lcrittercism/android/dl;

    return-object v0
.end method

.method public final o()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 993
    iget-object v0, p0, Lcrittercism/android/ar;->g:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final p()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 997
    iget-object v0, p0, Lcrittercism/android/ar;->h:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final q()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 1001
    iget-object v0, p0, Lcrittercism/android/ar;->I:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final r()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 1005
    iget-object v0, p0, Lcrittercism/android/ar;->i:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final s()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 1009
    iget-object v0, p0, Lcrittercism/android/ar;->j:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final t()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 1228
    iget-object v0, p0, Lcrittercism/android/ar;->k:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final u()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 1237
    iget-object v0, p0, Lcrittercism/android/ar;->l:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final v()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 1233
    iget-object v0, p0, Lcrittercism/android/ar;->J:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final w()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 1242
    iget-object v0, p0, Lcrittercism/android/ar;->m:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final x()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 1039
    iget-object v0, p0, Lcrittercism/android/ar;->n:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final y()Lcrittercism/android/bk;
    .locals 1

    .prologue
    .line 1044
    iget-object v0, p0, Lcrittercism/android/ar;->o:Lcrittercism/android/bk;

    return-object v0
.end method

.method public final z()Lcrittercism/android/dn;
    .locals 1

    .prologue
    .line 1531
    iget-object v0, p0, Lcrittercism/android/ar;->A:Lcrittercism/android/dn;

    return-object v0
.end method

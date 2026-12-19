.class public final Lcrittercism/android/cz;
.super Lcrittercism/android/db;


# instance fields
.field public a:Landroid/os/ConditionVariable;

.field public b:Landroid/os/ConditionVariable;

.field public c:Lcrittercism/android/be;

.field private d:Lcrittercism/android/at;

.field private e:Landroid/content/Context;

.field private f:Lcrittercism/android/am;

.field private g:Lcrittercism/android/an;

.field private h:Lcrittercism/android/ak;

.field private i:Ljava/util/List;

.field private j:Z

.field private k:Z

.field private l:Ljava/lang/Exception;


# direct methods
.method public constructor <init>(Lcrittercism/android/at;Landroid/content/Context;Lcrittercism/android/am;Lcrittercism/android/an;Lcrittercism/android/ak;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 67
    invoke-direct {p0}, Lcrittercism/android/db;-><init>()V

    .line 48
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    iput-object v0, p0, Lcrittercism/android/cz;->a:Landroid/os/ConditionVariable;

    .line 49
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    iput-object v0, p0, Lcrittercism/android/cz;->b:Landroid/os/ConditionVariable;

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcrittercism/android/cz;->i:Ljava/util/List;

    .line 56
    iput-boolean v1, p0, Lcrittercism/android/cz;->j:Z

    .line 58
    iput-object v2, p0, Lcrittercism/android/cz;->c:Lcrittercism/android/be;

    .line 60
    iput-object v2, p0, Lcrittercism/android/cz;->l:Ljava/lang/Exception;

    .line 74
    iput-object p1, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    .line 75
    iput-object p2, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    .line 76
    iput-object p3, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    .line 77
    iput-object p4, p0, Lcrittercism/android/cz;->g:Lcrittercism/android/an;

    .line 78
    iput-object p5, p0, Lcrittercism/android/cz;->h:Lcrittercism/android/ak;

    .line 79
    iput-boolean v1, p0, Lcrittercism/android/cz;->k:Z

    .line 80
    return-void
.end method

.method private a(Ljava/io/File;)V
    .locals 7

    .prologue
    .line 215
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 2372
    iget-boolean v1, v0, Lcrittercism/android/ar;->v:Z

    .line 217
    if-eqz v1, :cond_0

    .line 260
    :goto_0
    return-void

    .line 221
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    .line 224
    :cond_1
    iget-object v1, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v1}, Lcrittercism/android/am;->t()Lcrittercism/android/bk;

    move-result-object v2

    .line 225
    iget-object v1, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v1}, Lcrittercism/android/am;->u()Lcrittercism/android/bk;

    move-result-object v4

    .line 226
    iget-object v1, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v1}, Lcrittercism/android/am;->v()Lcrittercism/android/bk;

    move-result-object v3

    .line 227
    iget-object v1, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v1}, Lcrittercism/android/am;->w()Lcrittercism/android/bk;

    move-result-object v5

    .line 229
    iget-object v1, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v1}, Lcrittercism/android/am;->r()Lcrittercism/android/bk;

    move-result-object v6

    .line 237
    if-eqz p1, :cond_2

    .line 238
    const/4 v1, 0x1

    sput-boolean v1, Lcrittercism/android/di;->a:Z

    .line 2464
    iget-object v0, v0, Lcrittercism/android/ar;->e:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    .line 242
    new-instance v0, Lcrittercism/android/bv;

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcrittercism/android/bv;-><init>(Ljava/io/File;Lcrittercism/android/bk;Lcrittercism/android/bk;Lcrittercism/android/bk;Lcrittercism/android/bk;)V

    .line 244
    invoke-virtual {v6, v0}, Lcrittercism/android/bk;->a(Lcrittercism/android/bz;)Z

    .line 245
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 249
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->x()Lcrittercism/android/bk;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/bk;->a()V

    .line 256
    :goto_1
    invoke-virtual {v3}, Lcrittercism/android/bk;->a()V

    .line 257
    invoke-virtual {v4}, Lcrittercism/android/bk;->a()V

    .line 258
    invoke-virtual {v5}, Lcrittercism/android/bk;->a()V

    .line 259
    invoke-virtual {v2, v3}, Lcrittercism/android/bk;->a(Lcrittercism/android/bk;)V

    goto :goto_0

    .line 3464
    :cond_2
    iget-object v0, v0, Lcrittercism/android/ar;->e:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    .line 253
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-static {v0}, Lcrittercism/android/ay;->a(Lcrittercism/android/am;)V

    goto :goto_1
.end method

.method private declared-synchronized b()V
    .locals 1

    .prologue
    .line 83
    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcrittercism/android/cz;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    monitor-exit p0

    return-void

    .line 83
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized c()Z
    .locals 1

    .prologue
    .line 87
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcrittercism/android/cz;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private d()Ljava/io/File;
    .locals 5

    .prologue
    const/4 v0, 0x0

    const/4 v4, 0x1

    const/4 v1, 0x0

    .line 99
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    invoke-virtual {v3}, Lcrittercism/android/at;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 100
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 101
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 102
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    .line 121
    :cond_0
    :goto_0
    return-object v0

    .line 107
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    .line 108
    if-eqz v2, :cond_0

    .line 109
    array-length v3, v2

    if-ne v3, v4, :cond_2

    .line 110
    aget-object v1, v2, v1

    .line 111
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    .line 112
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 113
    :cond_2
    array-length v3, v2

    if-le v3, v4, :cond_0

    .line 114
    array-length v3, v2

    :goto_1
    if-ge v1, v3, :cond_0

    aget-object v4, v2, v1

    .line 115
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    .line 116
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 114
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private e()V
    .locals 14

    .prologue
    const/4 v13, 0x0

    .line 285
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 4372
    iget-boolean v0, v0, Lcrittercism/android/ar;->v:Z

    .line 285
    if-eqz v0, :cond_1

    .line 366
    :cond_0
    :goto_0
    return-void

    .line 290
    :cond_1
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->o()Lcrittercism/android/bk;

    move-result-object v1

    .line 291
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->p()Lcrittercism/android/bk;

    move-result-object v8

    .line 292
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->q()Lcrittercism/android/bk;

    move-result-object v9

    .line 293
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->r()Lcrittercism/android/bk;

    move-result-object v10

    .line 294
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->s()Lcrittercism/android/bk;

    move-result-object v11

    .line 295
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->z()Lcrittercism/android/dn;

    move-result-object v12

    .line 302
    iget-object v0, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    .line 5072
    iget-object v0, v0, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 5081
    iget-object v0, v0, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 305
    new-instance v0, Lcrittercism/android/be;

    iget-object v2, p0, Lcrittercism/android/cz;->h:Lcrittercism/android/ak;

    invoke-direct {v0, v2}, Lcrittercism/android/be;-><init>(Lcrittercism/android/ak;)V

    iput-object v0, p0, Lcrittercism/android/cz;->c:Lcrittercism/android/be;

    .line 306
    iget-object v0, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    invoke-virtual {v0}, Lcrittercism/android/at;->delaySendingAppLoad()Z

    move-result v0

    if-nez v0, :cond_2

    .line 307
    iget-object v0, p0, Lcrittercism/android/cz;->c:Lcrittercism/android/be;

    invoke-virtual {v1, v0}, Lcrittercism/android/bk;->a(Lcrittercism/android/bz;)Z

    .line 308
    new-instance v0, Lcrittercism/android/cy;

    iget-object v2, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcrittercism/android/cy;-><init>(Landroid/content/Context;)V

    .line 309
    new-instance v2, Lcrittercism/android/cm$a;

    invoke-direct {v2}, Lcrittercism/android/cm$a;-><init>()V

    iget-object v3, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    .line 5096
    iget-object v3, v3, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 6089
    iget-object v3, v3, Lcrittercism/android/bf;->d:Ljava/lang/String;

    .line 309
    const-string v4, "/v0/appload"

    iget-object v5, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    .line 7072
    iget-object v5, v5, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 7081
    iget-object v5, v5, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 309
    iget-object v6, p0, Lcrittercism/android/cz;->h:Lcrittercism/android/ak;

    new-instance v7, Lcrittercism/android/cl$b;

    invoke-direct {v7}, Lcrittercism/android/cl$b;-><init>()V

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 318
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v1, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    .line 8072
    iget-object v1, v1, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 8081
    iget-object v3, v1, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 318
    const-string v4, "/android_v2/handle_exceptions"

    iget-object v6, p0, Lcrittercism/android/cz;->h:Lcrittercism/android/ak;

    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    move-object v1, v8

    move-object v5, v13

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 327
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v1, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    .line 9072
    iget-object v1, v1, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 9081
    iget-object v3, v1, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 327
    const-string v4, "/android_v2/handle_ndk_crashes"

    iget-object v6, p0, Lcrittercism/android/cz;->h:Lcrittercism/android/ak;

    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    move-object v1, v10

    move-object v5, v13

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 336
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v1, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    .line 10072
    iget-object v1, v1, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 10081
    iget-object v3, v1, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 336
    const-string v4, "/android_v2/handle_crashes"

    iget-object v6, p0, Lcrittercism/android/cz;->h:Lcrittercism/android/ak;

    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    move-object v1, v11

    move-object v5, v13

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 345
    new-instance v2, Lcrittercism/android/ct$a;

    invoke-direct {v2}, Lcrittercism/android/ct$a;-><init>()V

    iget-object v1, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    .line 11072
    iget-object v1, v1, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 11081
    iget-object v3, v1, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 345
    const-string v4, "/android_v2/handle_exceptions"

    new-instance v6, Lcrittercism/android/as;

    iget-object v1, p0, Lcrittercism/android/cz;->h:Lcrittercism/android/ak;

    iget-object v5, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    invoke-direct {v6, v1, v5}, Lcrittercism/android/as;-><init>(Lcrittercism/android/ak;Lcrittercism/android/at;)V

    new-instance v7, Lcrittercism/android/cn$a;

    invoke-direct {v7}, Lcrittercism/android/cn$a;-><init>()V

    move-object v1, v9

    move-object v5, v13

    invoke-virtual/range {v0 .. v7}, Lcrittercism/android/cy;->a(Lcrittercism/android/bk;Lcrittercism/android/cs;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcrittercism/android/ak;Lcrittercism/android/cq;)V

    .line 354
    invoke-virtual {v0}, Lcrittercism/android/cy;->a()V

    .line 357
    :cond_2
    invoke-virtual {v12}, Lcrittercism/android/dn;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 364
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/ar;->G()V

    goto/16 :goto_0
.end method


# virtual methods
.method public final a()V
    .locals 10

    .prologue
    const/4 v1, 0x0

    .line 390
    :try_start_0
    const-string v0, "Running critter init task"

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 11125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/com.crittercism/pending"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 11126
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 11127
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_3

    .line 11129
    const-string v0, "Someone is tampering!!!!"

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 395
    :goto_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 11932
    iget-object v0, v0, Lcrittercism/android/ar;->z:Lcrittercism/android/dj;

    .line 397
    invoke-virtual {v0}, Lcrittercism/android/dj;->a()Ljava/lang/String;

    .line 400
    iget-object v0, p0, Lcrittercism/android/cz;->h:Lcrittercism/android/ak;

    invoke-interface {v0}, Lcrittercism/android/ak;->l()Lcrittercism/android/do;

    move-result-object v0

    .line 401
    iget-object v2, p0, Lcrittercism/android/cz;->g:Lcrittercism/android/an;

    invoke-virtual {v0, v2}, Lcrittercism/android/do;->a(Lcrittercism/android/an;)V

    .line 403
    iget-object v2, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    invoke-static {v2}, Lcrittercism/android/di;->a(Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    sput-boolean v2, Lcrittercism/android/di;->a:Z

    .line 404
    iget-object v2, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcrittercism/android/di;->a(Landroid/content/Context;Z)V

    .line 406
    iget-object v2, p0, Lcrittercism/android/cz;->h:Lcrittercism/android/ak;

    invoke-interface {v2}, Lcrittercism/android/ak;->m()Lcrittercism/android/dk;

    move-result-object v2

    .line 407
    invoke-virtual {v2}, Lcrittercism/android/dk;->a()Z

    move-result v2

    iput-boolean v2, p0, Lcrittercism/android/cz;->k:Z

    .line 408
    iget-boolean v2, p0, Lcrittercism/android/cz;->k:Z

    if-nez v2, :cond_0

    .line 409
    new-instance v2, Lcrittercism/android/dl;

    iget-object v3, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcrittercism/android/dl;-><init>(Landroid/content/Context;)V

    .line 12042
    invoke-virtual {v2}, Lcrittercism/android/dl;->a()I

    move-result v3

    .line 12043
    add-int/lit8 v3, v3, 0x1

    .line 12044
    iget-object v4, v2, Lcrittercism/android/dl;->a:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "numAppLoads"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 411
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v3

    .line 12682
    iput-object v2, v3, Lcrittercism/android/ar;->D:Lcrittercism/android/dl;

    .line 413
    invoke-virtual {v0}, Lcrittercism/android/do;->a()Lcrittercism/android/dm;

    move-result-object v0

    iget-object v2, p0, Lcrittercism/android/cz;->g:Lcrittercism/android/an;

    sget-object v3, Lcrittercism/android/cj;->j:Lcrittercism/android/cj;

    .line 13026
    iget-object v3, v3, Lcrittercism/android/cj;->m:Ljava/lang/String;

    .line 413
    sget-object v4, Lcrittercism/android/cj;->j:Lcrittercism/android/cj;

    .line 13030
    iget-object v4, v4, Lcrittercism/android/cj;->n:Ljava/lang/String;

    .line 413
    invoke-virtual {v0, v2, v3, v4}, Lcrittercism/android/dm;->a(Lcrittercism/android/an;Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    :cond_0
    invoke-direct {p0}, Lcrittercism/android/cz;->d()Ljava/io/File;

    move-result-object v8

    .line 420
    iget-boolean v0, p0, Lcrittercism/android/cz;->k:Z

    if-eqz v0, :cond_4

    .line 13151
    iget-object v0, p0, Lcrittercism/android/cz;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    .line 13152
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 13372
    iget-boolean v0, v0, Lcrittercism/android/ar;->v:Z

    .line 13152
    if-nez v0, :cond_2

    .line 13153
    if-eqz v8, :cond_1

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    .line 14137
    :cond_1
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->a:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    invoke-virtual {v0}, Lcrittercism/android/bk;->a()V

    .line 14138
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->b:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    invoke-virtual {v0}, Lcrittercism/android/bk;->a()V

    .line 14139
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->c:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    invoke-virtual {v0}, Lcrittercism/android/bk;->a()V

    .line 14140
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->d:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    invoke-virtual {v0}, Lcrittercism/android/bk;->a()V

    .line 14141
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->e:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    invoke-virtual {v0}, Lcrittercism/android/bk;->a()V

    .line 14142
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->f:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    invoke-virtual {v0}, Lcrittercism/android/bk;->a()V

    .line 14143
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->h:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    invoke-virtual {v0}, Lcrittercism/android/bk;->a()V

    .line 14144
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->g:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    invoke-virtual {v0}, Lcrittercism/android/bk;->a()V

    .line 14145
    new-instance v0, Lcrittercism/android/bk;

    iget-object v1, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    sget-object v2, Lcrittercism/android/bj;->k:Lcrittercism/android/bj;

    invoke-direct {v0, v1, v2}, Lcrittercism/android/bk;-><init>(Landroid/content/Context;Lcrittercism/android/bj;)V

    invoke-virtual {v0}, Lcrittercism/android/bk;->a()V

    .line 13155
    if-eqz v8, :cond_2

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 13160
    :cond_2
    iget-object v0, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    invoke-static {v0}, Lcrittercism/android/i;->b(Landroid/content/Context;)V

    .line 426
    :goto_1
    invoke-direct {p0}, Lcrittercism/android/cz;->b()V

    .line 429
    iget-object v0, p0, Lcrittercism/android/cz;->i:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 430
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 432
    :catch_0
    move-exception v0

    .line 433
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Exception in run(): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 434
    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/Throwable;)V

    .line 435
    iput-object v0, p0, Lcrittercism/android/cz;->l:Ljava/lang/Exception;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 437
    iget-object v0, p0, Lcrittercism/android/cz;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    .line 438
    iget-object v0, p0, Lcrittercism/android/cz;->a:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    .line 439
    :goto_3
    return-void

    .line 11133
    :cond_3
    :try_start_2
    invoke-static {v2}, Lcrittercism/android/ds;->a(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_0

    .line 437
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcrittercism/android/cz;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v1}, Landroid/os/ConditionVariable;->open()V

    .line 438
    iget-object v1, p0, Lcrittercism/android/cz;->a:Landroid/os/ConditionVariable;

    invoke-virtual {v1}, Landroid/os/ConditionVariable;->open()V

    throw v0

    .line 15166
    :cond_4
    :try_start_3
    iget-object v2, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    .line 16134
    new-instance v0, Lcrittercism/android/i;

    invoke-direct {v0, v2}, Lcrittercism/android/i;-><init>(Landroid/content/Context;)V

    .line 16135
    const-string v3, "com.crittercism.optmz.config"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 16137
    const-string v3, "interval"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 16138
    const-string v3, "interval"

    const/16 v4, 0xa

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 16318
    iput v3, v0, Lcrittercism/android/i;->d:I

    .line 16147
    const-string v3, "kill"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 16148
    const-string v3, "kill"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 17309
    iput-boolean v3, v0, Lcrittercism/android/i;->c:Z

    .line 16153
    const-string v3, "persist"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 16154
    const-string v3, "persist"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 17327
    iput-boolean v3, v0, Lcrittercism/android/i;->b:Z

    .line 16163
    const-string v3, "enabled"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 16164
    const-string v1, "enabled"

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 18289
    iput-boolean v1, v0, Lcrittercism/android/i;->a:Z

    .line 15167
    :goto_4
    if-eqz v0, :cond_5

    .line 15168
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcrittercism/android/ar;->a(Lcrittercism/android/i;)V

    .line 19208
    :cond_5
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->A()V

    .line 20173
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 20372
    iget-boolean v0, v0, Lcrittercism/android/ar;->v:Z

    .line 20176
    if-nez v0, :cond_6

    .line 20180
    iget-object v0, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    invoke-static {v0}, Lcrittercism/android/az;->a(Landroid/content/Context;)Lcrittercism/android/az;

    move-result-object v9

    .line 20181
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->y()Lcrittercism/android/bk;

    move-result-object v3

    .line 20182
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->t()Lcrittercism/android/bk;

    move-result-object v4

    .line 20183
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->u()Lcrittercism/android/bk;

    move-result-object v5

    .line 20184
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->w()Lcrittercism/android/bk;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-result-object v6

    .line 20189
    :try_start_4
    new-instance v7, Ljava/net/URL;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    .line 21088
    iget-object v1, v1, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 21093
    iget-object v1, v1, Lcrittercism/android/bf;->c:Ljava/lang/String;

    .line 20189
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/api/v1/transactions"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/net/MalformedURLException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 20196
    :try_start_5
    new-instance v0, Lcrittercism/android/ba;

    iget-object v1, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    iget-object v2, p0, Lcrittercism/android/cz;->h:Lcrittercism/android/ak;

    invoke-direct/range {v0 .. v7}, Lcrittercism/android/ba;-><init>(Landroid/content/Context;Lcrittercism/android/ak;Lcrittercism/android/bk;Lcrittercism/android/bk;Lcrittercism/android/bk;Lcrittercism/android/bk;Ljava/net/URL;)V

    .line 20199
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v1

    .line 21148
    iput-object v0, v1, Lcrittercism/android/ar;->B:Lcrittercism/android/ba;

    .line 20201
    new-instance v2, Lcrittercism/android/dq;

    const-string v3, "TXN Thread"

    invoke-direct {v2, v0, v3}, Lcrittercism/android/dq;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 20202
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 20203
    invoke-virtual {v1, v9}, Lcrittercism/android/ar;->a(Lcrittercism/android/az;)V

    .line 14374
    :cond_6
    :goto_5
    invoke-direct {p0, v8}, Lcrittercism/android/cz;->a(Ljava/io/File;)V

    .line 14379
    invoke-static {}, Lcrittercism/android/ay;->f()V

    .line 14380
    iget-object v0, p0, Lcrittercism/android/cz;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    .line 21263
    iget-object v0, p0, Lcrittercism/android/cz;->f:Lcrittercism/android/am;

    invoke-interface {v0}, Lcrittercism/android/am;->t()Lcrittercism/android/bk;

    move-result-object v0

    sget-object v1, Lcrittercism/android/bx;->a:Lcrittercism/android/bx;

    invoke-virtual {v0, v1}, Lcrittercism/android/bk;->a(Lcrittercism/android/bz;)Z

    .line 21268
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 21372
    iget-boolean v0, v0, Lcrittercism/android/ar;->v:Z

    .line 21268
    if-nez v0, :cond_7

    .line 21273
    iget-object v0, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    invoke-virtual {v0}, Lcrittercism/android/at;->isNdkCrashReportingEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 21274
    const-string v0, "Installing NDK Library"

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 21277
    :try_start_6
    iget-object v0, p0, Lcrittercism/android/cz;->e:Landroid/content/Context;

    iget-object v1, p0, Lcrittercism/android/cz;->d:Lcrittercism/android/at;

    invoke-virtual {v1}, Lcrittercism/android/at;->b()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/crittercism/app/CrittercismNDK;->installNdkLib(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 14384
    :cond_7
    :goto_6
    :try_start_7
    invoke-direct {p0}, Lcrittercism/android/cz;->e()V

    goto/16 :goto_1

    :cond_8
    move-object v0, v1

    .line 16144
    goto/16 :goto_4

    :cond_9
    move-object v0, v1

    .line 16150
    goto/16 :goto_4

    :cond_a
    move-object v0, v1

    .line 16160
    goto/16 :goto_4

    :cond_b
    move-object v0, v1

    .line 16167
    goto/16 :goto_4

    .line 20190
    :catch_1
    move-exception v0

    .line 20192
    const-string v1, "Bad transactions URL. Transactions will be disabled"

    invoke-static {v1, v0}, Lcrittercism/android/dp;->c(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5

    .line 21278
    :catch_2
    move-exception v0

    .line 21279
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Exception installing ndk library: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_6

    .line 437
    :cond_c
    iget-object v0, p0, Lcrittercism/android/cz;->b:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    .line 438
    iget-object v0, p0, Lcrittercism/android/cz;->a:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    goto/16 :goto_3
.end method

.method public final declared-synchronized a(Ljava/lang/Runnable;)Z
    .locals 1

    .prologue
    .line 91
    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lcrittercism/android/cz;->c()Z

    move-result v0

    if-nez v0, :cond_0

    .line 92
    iget-object v0, p0, Lcrittercism/android/cz;->i:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    const/4 v0, 0x1

    .line 95
    :goto_0
    monitor-exit p0

    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 91
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

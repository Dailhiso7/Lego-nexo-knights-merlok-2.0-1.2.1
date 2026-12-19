.class public final Lcrittercism/android/c;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljava/io/File;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, 0x0

    iput-object v0, p0, Lcrittercism/android/c;->a:Ljava/io/File;

    .line 60
    const-string v0, "dx"

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/c;->a:Ljava/io/File;

    .line 63
    iget-object v0, p0, Lcrittercism/android/c;->a:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    .line 64
    new-instance v0, Lcrittercism/android/cc;

    const-string v1, "dxDir is not a directory!"

    invoke-direct {v0, v1, v2}, Lcrittercism/android/cc;-><init>(Ljava/lang/String;B)V

    throw v0

    .line 66
    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 78
    if-nez p3, :cond_0

    .line 79
    new-array p3, v0, [Ljava/lang/Class;

    .line 82
    :cond_0
    if-nez p4, :cond_1

    .line 83
    new-array p4, v0, [Ljava/lang/Object;

    .line 87
    :cond_1
    monitor-enter p1

    .line 88
    :try_start_0
    invoke-static {p1}, Lcrittercism/android/le;->a(Ljava/lang/Class;)Lcrittercism/android/le;

    move-result-object v0

    iget-object v1, p0, Lcrittercism/android/c;->a:Ljava/io/File;

    .line 1171
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "v"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, v0, Lcrittercism/android/le;->b:Ljava/io/File;

    .line 1172
    iget-object v1, v0, Lcrittercism/android/le;->b:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z

    .line 2161
    iput-object p2, v0, Lcrittercism/android/le;->a:Ljava/lang/reflect/InvocationHandler;

    .line 2192
    iput-object p3, v0, Lcrittercism/android/le;->c:[Ljava/lang/Class;

    .line 3187
    iput-object p4, v0, Lcrittercism/android/le;->d:[Ljava/lang/Object;

    .line 88
    invoke-virtual {v0}, Lcrittercism/android/le;->a()Ljava/lang/Object;

    move-result-object v0

    monitor-exit p1

    return-object v0

    .line 94
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

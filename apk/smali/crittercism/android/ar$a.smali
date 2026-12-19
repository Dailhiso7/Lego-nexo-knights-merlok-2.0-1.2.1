.class final Lcrittercism/android/ar$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/ar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 1067
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(B)V
    .locals 0

    .prologue
    .line 1067
    invoke-direct {p0}, Lcrittercism/android/ar$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .prologue
    .line 2095
    :try_start_0
    sget-object v0, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 1074
    iget-object v0, v0, Lcrittercism/android/ar;->y:Lcrittercism/android/f;

    .line 3095
    sget-object v1, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 4095
    iget-object v1, v1, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 1074
    invoke-virtual {v1}, Lcrittercism/android/at;->a()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcrittercism/android/f;->a(Ljava/util/List;)V

    .line 5095
    sget-object v0, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 1075
    iget-object v0, v0, Lcrittercism/android/ar;->y:Lcrittercism/android/f;

    .line 6095
    sget-object v1, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 7095
    iget-object v1, v1, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 1075
    invoke-virtual {v1}, Lcrittercism/android/at;->getPreserveQueryStringPatterns()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcrittercism/android/f;->b(Ljava/util/List;)V

    .line 1077
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 8095
    sget-object v2, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 9095
    iget-object v2, v2, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 10080
    iget-object v2, v2, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 10085
    iget-object v2, v2, Lcrittercism/android/bf;->a:Ljava/lang/String;

    .line 1077
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/api/apm/network"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 10095
    sget-object v1, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 1079
    new-instance v2, Lcrittercism/android/h;

    .line 11095
    sget-object v3, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 1079
    invoke-direct {v2, v3, v0}, Lcrittercism/android/h;-><init>(Lcrittercism/android/ak;Ljava/net/URL;)V

    .line 12095
    iput-object v2, v1, Lcrittercism/android/ar;->r:Lcrittercism/android/h;

    .line 13095
    sget-object v0, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 1080
    iget-object v0, v0, Lcrittercism/android/ar;->y:Lcrittercism/android/f;

    .line 14095
    sget-object v1, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 15095
    iget-object v1, v1, Lcrittercism/android/ar;->r:Lcrittercism/android/h;

    .line 1080
    invoke-virtual {v0, v1}, Lcrittercism/android/f;->a(Lcrittercism/android/g;)V

    .line 16095
    sget-object v0, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 1081
    iget-object v0, v0, Lcrittercism/android/ar;->y:Lcrittercism/android/f;

    .line 17095
    sget-object v1, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 1081
    invoke-virtual {v0, v1}, Lcrittercism/android/f;->a(Lcrittercism/android/g;)V

    .line 1082
    new-instance v0, Lcrittercism/android/dq;

    .line 18095
    sget-object v1, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 19095
    iget-object v1, v1, Lcrittercism/android/ar;->r:Lcrittercism/android/h;

    .line 1082
    const-string v2, "OPTMZ"

    invoke-direct {v0, v1, v2}, Lcrittercism/android/dq;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1083
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 20095
    sget-object v0, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 21095
    iget-object v0, v0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    .line 21192
    invoke-static {v0}, Lcrittercism/android/i;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    .line 1085
    if-nez v0, :cond_0

    .line 22095
    sget-object v0, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 23095
    iget-object v0, v0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 1085
    invoke-virtual {v0}, Lcrittercism/android/at;->isServiceMonitoringEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1104
    :cond_0
    :goto_0
    return-void

    .line 1089
    :cond_1
    new-instance v0, Lcrittercism/android/e;

    .line 24095
    sget-object v1, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 25095
    iget-object v1, v1, Lcrittercism/android/ar;->c:Landroid/content/Context;

    .line 1089
    invoke-direct {v0, v1}, Lcrittercism/android/e;-><init>(Landroid/content/Context;)V

    .line 26095
    sget-object v1, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 27095
    iget-object v1, v1, Lcrittercism/android/ar;->c:Landroid/content/Context;

    .line 28055
    new-instance v2, Lcrittercism/android/c;

    invoke-direct {v2, v1}, Lcrittercism/android/c;-><init>(Landroid/content/Context;)V

    .line 1091
    new-instance v1, Lcrittercism/android/j;

    .line 28095
    sget-object v3, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 1091
    iget-object v3, v3, Lcrittercism/android/ar;->y:Lcrittercism/android/f;

    invoke-direct {v1, v3, v0, v2}, Lcrittercism/android/j;-><init>(Lcrittercism/android/f;Lcrittercism/android/e;Lcrittercism/android/c;)V

    .line 29095
    sget-object v0, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 1098
    invoke-virtual {v1}, Lcrittercism/android/j;->a()Z

    move-result v1

    .line 30095
    iput-boolean v1, v0, Lcrittercism/android/ar;->u:Z

    .line 1099
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "installedApm = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31095
    sget-object v1, Lcrittercism/android/ar;->a:Lcrittercism/android/ar;

    .line 32095
    iget-boolean v1, v1, Lcrittercism/android/ar;->u:Z

    .line 1099
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1100
    :catch_0
    move-exception v0

    .line 1101
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Exception in installApm: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 1102
    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

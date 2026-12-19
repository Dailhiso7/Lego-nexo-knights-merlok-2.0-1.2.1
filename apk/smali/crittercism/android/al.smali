.class public final Lcrittercism/android/al;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "NewApi"
    }
.end annotation


# instance fields
.field private a:I

.field private b:Z

.field private c:Z

.field private d:Z

.field private e:Landroid/content/Context;

.field private f:Lcrittercism/android/ar;

.field private g:Lcrittercism/android/av;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcrittercism/android/ar;)V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput v0, p0, Lcrittercism/android/al;->a:I

    .line 25
    iput-boolean v0, p0, Lcrittercism/android/al;->b:Z

    .line 26
    iput-boolean v0, p0, Lcrittercism/android/al;->c:Z

    .line 27
    iput-boolean v0, p0, Lcrittercism/android/al;->d:Z

    .line 36
    iput-object p1, p0, Lcrittercism/android/al;->e:Landroid/content/Context;

    .line 37
    iput-object p2, p0, Lcrittercism/android/al;->f:Lcrittercism/android/ar;

    .line 38
    new-instance v0, Lcrittercism/android/av;

    invoke-direct {v0, p1, p2}, Lcrittercism/android/av;-><init>(Landroid/content/Context;Lcrittercism/android/ar;)V

    iput-object v0, p0, Lcrittercism/android/al;->g:Lcrittercism/android/av;

    .line 39
    return-void
.end method


# virtual methods
.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 44
    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 190
    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 112
    .line 1121
    if-eqz p1, :cond_0

    .line 1125
    :try_start_0
    iget-boolean v0, p0, Lcrittercism/android/al;->c:Z

    if-eqz v0, :cond_0

    .line 1126
    iget-object v0, p0, Lcrittercism/android/al;->g:Lcrittercism/android/av;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1127
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcrittercism/android/al;->c:Z
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 118
    :cond_0
    :goto_0
    return-void

    .line 114
    :catch_0
    move-exception v0

    throw v0

    .line 116
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 54
    .line 1063
    if-eqz p1, :cond_1

    .line 1067
    :try_start_0
    iget-boolean v0, p0, Lcrittercism/android/al;->b:Z

    if-eqz v0, :cond_2

    .line 1068
    const-string v0, "not a foreground. rotation event."

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 1069
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcrittercism/android/al;->b:Z

    .line 1098
    :cond_0
    :goto_0
    iget v0, p0, Lcrittercism/android/al;->a:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcrittercism/android/al;->a:I

    .line 1099
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1101
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1102
    iget-object v1, p0, Lcrittercism/android/al;->g:Lcrittercism/android/av;

    invoke-virtual {p1, v1, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1103
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcrittercism/android/al;->c:Z

    .line 60
    :cond_1
    :goto_1
    return-void

    .line 1070
    :cond_2
    iget v0, p0, Lcrittercism/android/al;->a:I

    if-nez v0, :cond_4

    .line 1071
    iget-object v0, p0, Lcrittercism/android/al;->f:Lcrittercism/android/ar;

    new-instance v1, Lcrittercism/android/bd;

    sget-object v2, Lcrittercism/android/bd$a;->a:Lcrittercism/android/bd$a;

    invoke-direct {v1, v2}, Lcrittercism/android/bd;-><init>(Lcrittercism/android/bd$a;)V

    invoke-virtual {v0, v1}, Lcrittercism/android/ar;->a(Lcrittercism/android/ca;)V

    .line 1073
    invoke-static {}, Lcrittercism/android/ay;->g()V

    .line 1075
    iget-boolean v0, p0, Lcrittercism/android/al;->d:Z

    if-nez v0, :cond_0

    .line 1076
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcrittercism/android/al;->d:Z

    .line 1077
    new-instance v0, Lcrittercism/android/e;

    iget-object v1, p0, Lcrittercism/android/al;->e:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcrittercism/android/e;-><init>(Landroid/content/Context;)V

    .line 1078
    invoke-virtual {v0}, Lcrittercism/android/e;->a()Lcrittercism/android/b;

    move-result-object v0

    .line 1079
    sget-object v1, Lcrittercism/android/b;->c:Lcrittercism/android/b;

    if-eq v0, v1, :cond_0

    .line 1080
    sget-object v1, Lcrittercism/android/b;->d:Lcrittercism/android/b;

    if-ne v0, v1, :cond_3

    .line 1081
    iget-object v0, p0, Lcrittercism/android/al;->f:Lcrittercism/android/ar;

    new-instance v1, Lcrittercism/android/bw;

    sget v2, Lcrittercism/android/bw$a;->b:I

    invoke-direct {v1, v2}, Lcrittercism/android/bw;-><init>(I)V

    invoke-virtual {v0, v1}, Lcrittercism/android/ar;->a(Lcrittercism/android/ca;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 56
    :catch_0
    move-exception v0

    throw v0

    .line 1084
    :cond_3
    :try_start_1
    iget-object v0, p0, Lcrittercism/android/al;->f:Lcrittercism/android/ar;

    new-instance v1, Lcrittercism/android/bw;

    sget v2, Lcrittercism/android/bw$a;->a:I

    invoke-direct {v1, v2}, Lcrittercism/android/bw;-><init>(I)V

    invoke-virtual {v0, v1}, Lcrittercism/android/ar;->a(Lcrittercism/android/ca;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 58
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_1

    .line 1093
    :cond_4
    :try_start_2
    iget-object v0, p0, Lcrittercism/android/al;->f:Lcrittercism/android/ar;

    new-instance v1, Lcrittercism/android/bb;

    sget v2, Lcrittercism/android/bb$a;->a:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcrittercism/android/bb;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcrittercism/android/ar;->a(Lcrittercism/android/ca;)V
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 185
    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .locals 0
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 49
    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .locals 4
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 153
    .line 1162
    if-eqz p1, :cond_0

    .line 1166
    :try_start_0
    iget v0, p0, Lcrittercism/android/al;->a:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcrittercism/android/al;->a:I

    .line 1168
    invoke-virtual {p1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1169
    const-string v0, "not a background. rotation event."

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 1170
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcrittercism/android/al;->b:Z

    .line 1174
    :cond_0
    :goto_0
    return-void

    .line 1171
    :cond_1
    iget v0, p0, Lcrittercism/android/al;->a:I

    if-nez v0, :cond_2

    .line 1172
    iget-object v0, p0, Lcrittercism/android/al;->f:Lcrittercism/android/ar;

    new-instance v1, Lcrittercism/android/bd;

    sget-object v2, Lcrittercism/android/bd$a;->b:Lcrittercism/android/bd$a;

    invoke-direct {v1, v2}, Lcrittercism/android/bd;-><init>(Lcrittercism/android/bd$a;)V

    invoke-virtual {v0, v1}, Lcrittercism/android/ar;->a(Lcrittercism/android/ca;)V

    .line 1174
    iget-object v0, p0, Lcrittercism/android/al;->f:Lcrittercism/android/ar;

    invoke-static {v0}, Lcrittercism/android/ay;->a(Lcrittercism/android/ar;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 155
    :catch_0
    move-exception v0

    throw v0

    .line 1176
    :cond_2
    :try_start_1
    iget-object v0, p0, Lcrittercism/android/al;->f:Lcrittercism/android/ar;

    new-instance v1, Lcrittercism/android/bb;

    sget v2, Lcrittercism/android/bb$a;->b:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcrittercism/android/bb;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcrittercism/android/ar;->a(Lcrittercism/android/ca;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 157
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

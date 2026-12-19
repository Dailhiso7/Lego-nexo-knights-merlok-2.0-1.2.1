.class abstract Lcom/qihoo/appstore/updatelib/MultiIntentService;
.super Landroid/app/Service;
.source "MultiIntentService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qihoo/appstore/updatelib/MultiIntentService$DefaultThreadFactory;
    }
.end annotation


# instance fields
.field private mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private mName:Ljava/lang/String;

.field private mRedelivery:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 46
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mName:Ljava/lang/String;

    .line 48
    return-void
.end method


# virtual methods
.method public getActiveCount()I
    .locals 1

    .prologue
    .line 127
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getActiveCount()I

    move-result v0

    return v0
.end method

.method public getCompletedTaskCount()J
    .locals 2

    .prologue
    .line 134
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getCompletedTaskCount()J

    move-result-wide v0

    return-wide v0
.end method

.method protected getCorePoolSize()I
    .locals 1

    .prologue
    .line 116
    const/16 v0, 0x3e8

    return v0
.end method

.method protected getMaximumPoolSize()I
    .locals 1

    .prologue
    .line 120
    const v0, 0x7fffffff

    return v0
.end method

.method public getTaskCount()J
    .locals 2

    .prologue
    .line 141
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getTaskCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTaskQueue()Ljava/util/concurrent/BlockingQueue;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/BlockingQueue",
            "<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation

    .prologue
    .line 148
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    return-object v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 194
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 9

    .prologue
    const-wide/16 v4, 0x3c

    .line 101
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 102
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->getCorePoolSize()I

    move-result v2

    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->getMaximumPoolSize()I

    move-result v3

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v7}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v8, Lcom/qihoo/appstore/updatelib/MultiIntentService$DefaultThreadFactory;

    const-string v0, "MultiIntentService"

    invoke-direct {v8, v0}, Lcom/qihoo/appstore/updatelib/MultiIntentService$DefaultThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v1, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 113
    :goto_0
    return-void

    .line 108
    :cond_0
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->getCorePoolSize()I

    move-result v2

    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->getMaximumPoolSize()I

    move-result v3

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v7}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v8, Lcom/qihoo/appstore/updatelib/MultiIntentService$DefaultThreadFactory;

    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mName:Ljava/lang/String;

    invoke-direct {v8, v0}, Lcom/qihoo/appstore/updatelib/MultiIntentService$DefaultThreadFactory;-><init>(Ljava/lang/String;)V

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v1, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 1

    .prologue
    .line 182
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 183
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 184
    return-void
.end method

.method protected abstract onHandleIntent(Landroid/content/Intent;)V
.end method

.method public onStart(Landroid/content/Intent;I)V
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "startId"    # I

    .prologue
    .line 153
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;-><init>(Lcom/qihoo/appstore/updatelib/MultiIntentService;Landroid/content/Intent;I)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 165
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .prologue
    .line 176
    invoke-virtual {p0, p1, p3}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->onStart(Landroid/content/Intent;I)V

    .line 177
    iget-boolean v0, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mRedelivery:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x2

    goto :goto_0
.end method

.method public setIntentRedelivery(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .prologue
    .line 66
    iput-boolean p1, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService;->mRedelivery:Z

    .line 67
    return-void
.end method

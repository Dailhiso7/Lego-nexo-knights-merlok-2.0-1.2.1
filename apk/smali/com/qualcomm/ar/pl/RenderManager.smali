.class public Lcom/qualcomm/ar/pl/RenderManager;
.super Ljava/lang/Object;
.source "RenderManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qualcomm/ar/pl/RenderManager$FixedFrameRateRunner;,
        Lcom/qualcomm/ar/pl/RenderManager$RenderRequestWatcher;
    }
.end annotation


# static fields
.field private static final AR_RENDERING_MODE_CONTINUOUS:I = 0x1

.field private static final AR_RENDERING_MODE_DISABLED:I = 0x0

.field private static final AR_RENDERING_MODE_WHENDIRTY:I = 0x2

.field private static final MODULENAME:Ljava/lang/String; = "RenderManager"

.field private static viewId:I


# instance fields
.field delayMS:J

.field fixedFrameRateRunnerTask:Ljava/util/concurrent/ScheduledFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ScheduledFuture",
            "<*>;"
        }
    .end annotation
.end field

.field maxMS:J

.field minMS:J

.field renderMode:I

.field renderRequestServiced:Ljava/util/concurrent/atomic/AtomicBoolean;

.field renderRequestWatcherTask:Ljava/util/concurrent/ScheduledFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ScheduledFuture",
            "<*>;"
        }
    .end annotation
.end field

.field renderRequested:Ljava/util/concurrent/atomic/AtomicBoolean;

.field surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;

.field synchronousMode:Z

.field timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 37
    const/4 v0, 0x0

    sput v0, Lcom/qualcomm/ar/pl/RenderManager;->viewId:I

    return-void
.end method

.method public constructor <init>(Lcom/qualcomm/ar/pl/SurfaceManager;)V
    .locals 5
    .param p1, "sm"    # Lcom/qualcomm/ar/pl/SurfaceManager;

    .prologue
    const/4 v4, 0x1

    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-wide v2, p0, Lcom/qualcomm/ar/pl/RenderManager;->delayMS:J

    .line 48
    iput-wide v2, p0, Lcom/qualcomm/ar/pl/RenderManager;->minMS:J

    .line 49
    iput-wide v2, p0, Lcom/qualcomm/ar/pl/RenderManager;->maxMS:J

    .line 109
    iput-object p1, p0, Lcom/qualcomm/ar/pl/RenderManager;->surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;

    .line 112
    iput v4, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderMode:I

    .line 115
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-direct {v0, v4}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    iput-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 116
    iput-boolean v1, p0, Lcom/qualcomm/ar/pl/RenderManager;->synchronousMode:Z

    .line 117
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderRequestServiced:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 118
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderRequested:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 119
    return-void
.end method


# virtual methods
.method public addOverlay([BII[F[I)Landroid/view/View;
    .locals 7
    .param p1, "byteArray"    # [B
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "scale"    # [F
    .param p5, "size"    # [I

    .prologue
    .line 317
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v1

    .line 320
    .local v1, "activity":Landroid/app/Activity;
    if-nez v1, :cond_0

    .line 322
    const-string v2, "RenderManager"

    const-string v3, "drawOverlay could not get access to an activity"

    invoke-static {v2, v3}, Lcom/qualcomm/ar/pl/DebugLog;->LOGE(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    const/4 v0, 0x0

    .line 335
    :goto_0
    return-object v0

    .line 326
    :cond_0
    new-instance v0, Lcom/qualcomm/ar/pl/DrawOverlayView;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/qualcomm/ar/pl/DrawOverlayView;-><init>(Landroid/content/Context;[BII[F[I)V

    .line 328
    .local v0, "wm":Lcom/qualcomm/ar/pl/DrawOverlayView;
    new-instance v2, Lcom/qualcomm/ar/pl/RenderManager$1;

    invoke-direct {v2, p0, v0, v1}, Lcom/qualcomm/ar/pl/RenderManager$1;-><init>(Lcom/qualcomm/ar/pl/RenderManager;Lcom/qualcomm/ar/pl/DrawOverlayView;Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public getRenderMode()I
    .locals 1

    .prologue
    .line 177
    iget v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderMode:I

    return v0
.end method

.method public removeOverlay(Landroid/view/View;)Z
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    const/4 v1, 0x0

    .line 341
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    .line 344
    .local v0, "activity":Landroid/app/Activity;
    if-nez v0, :cond_1

    .line 366
    :cond_0
    :goto_0
    return v1

    .line 351
    :cond_1
    if-eqz p1, :cond_0

    .line 357
    new-instance v1, Lcom/qualcomm/ar/pl/RenderManager$2;

    invoke-direct {v1, p0, v0, p1}, Lcom/qualcomm/ar/pl/RenderManager$2;-><init>(Lcom/qualcomm/ar/pl/RenderManager;Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 366
    const/4 v1, 0x1

    goto :goto_0
.end method

.method public requestRender()Z
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 296
    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderRequested:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 297
    return v1
.end method

.method public setRenderFpsLimits(ZII)Z
    .locals 8
    .param p1, "synchronous"    # Z
    .param p2, "minFps"    # I
    .param p3, "maxFps"    # I

    .prologue
    const-wide/16 v6, 0x3e8

    const/4 v4, 0x2

    .line 262
    iput-boolean p1, p0, Lcom/qualcomm/ar/pl/RenderManager;->synchronousMode:Z

    .line 264
    if-eqz p2, :cond_0

    if-nez p3, :cond_1

    .line 266
    :cond_0
    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 268
    const/4 v2, 0x0

    .line 288
    :goto_0
    return v2

    .line 272
    :cond_1
    int-to-long v2, p2

    div-long v2, v6, v2

    iput-wide v2, p0, Lcom/qualcomm/ar/pl/RenderManager;->minMS:J

    .line 273
    int-to-long v2, p3

    div-long v2, v6, v2

    iput-wide v2, p0, Lcom/qualcomm/ar/pl/RenderManager;->maxMS:J

    .line 276
    iget v2, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderMode:I

    if-ne v2, v4, :cond_2

    .line 278
    iget-boolean v2, p0, Lcom/qualcomm/ar/pl/RenderManager;->synchronousMode:Z

    if-eqz v2, :cond_3

    iget-wide v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->minMS:J

    .line 281
    .local v0, "delayMSTemp":J
    :goto_1
    iget-wide v2, p0, Lcom/qualcomm/ar/pl/RenderManager;->delayMS:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_2

    .line 283
    iput-wide v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->delayMS:J

    .line 284
    invoke-virtual {p0}, Lcom/qualcomm/ar/pl/RenderManager;->startTimer()V

    .line 288
    .end local v0    # "delayMSTemp":J
    :cond_2
    const/4 v2, 0x1

    goto :goto_0

    .line 278
    :cond_3
    iget-wide v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->maxMS:J

    goto :goto_1
.end method

.method public setRenderMode(I)Z
    .locals 7
    .param p1, "mode"    # I

    .prologue
    const/4 v6, 0x6

    const/4 v3, 0x0

    .line 185
    const/4 v2, 0x0

    .line 187
    .local v2, "result":Z
    iget-object v4, p0, Lcom/qualcomm/ar/pl/RenderManager;->surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;

    if-nez v4, :cond_0

    .line 189
    invoke-static {v6}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 253
    :goto_0
    return v3

    .line 195
    :cond_0
    iget-object v4, p0, Lcom/qualcomm/ar/pl/RenderManager;->surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;

    invoke-virtual {v4}, Lcom/qualcomm/ar/pl/SurfaceManager;->retrieveGLSurfaceView()Z

    .line 197
    packed-switch p1, :pswitch_data_0

    .line 235
    const/4 v4, 0x2

    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 200
    :pswitch_0
    iget-object v4, p0, Lcom/qualcomm/ar/pl/RenderManager;->surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;

    invoke-virtual {v4, v3}, Lcom/qualcomm/ar/pl/SurfaceManager;->setEnableRenderWhenDirty(Z)Z

    move-result v2

    .line 201
    if-eqz v2, :cond_1

    .line 203
    invoke-virtual {p0}, Lcom/qualcomm/ar/pl/RenderManager;->shutdownTimer()V

    .line 240
    :cond_1
    :goto_1
    if-nez v2, :cond_5

    .line 242
    invoke-static {v6}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    :goto_2
    move v3, v2

    .line 253
    goto :goto_0

    .line 209
    :pswitch_1
    iget-object v3, p0, Lcom/qualcomm/ar/pl/RenderManager;->surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/qualcomm/ar/pl/SurfaceManager;->setEnableRenderWhenDirty(Z)Z

    move-result v2

    .line 210
    if-eqz v2, :cond_1

    .line 212
    if-nez p1, :cond_2

    .line 216
    invoke-virtual {p0}, Lcom/qualcomm/ar/pl/RenderManager;->shutdownTimer()V

    goto :goto_1

    .line 221
    :cond_2
    iget v3, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderMode:I

    if-ne p1, v3, :cond_3

    iget-object v3, p0, Lcom/qualcomm/ar/pl/RenderManager;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {v3}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->isShutdown()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 223
    :cond_3
    iget-boolean v3, p0, Lcom/qualcomm/ar/pl/RenderManager;->synchronousMode:Z

    if-eqz v3, :cond_4

    iget-wide v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->minMS:J

    .line 224
    .local v0, "delayMSTemp":J
    :goto_3
    const-wide/16 v4, 0x0

    cmp-long v3, v0, v4

    if-eqz v3, :cond_1

    .line 226
    iput-wide v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->delayMS:J

    .line 227
    invoke-virtual {p0}, Lcom/qualcomm/ar/pl/RenderManager;->startTimer()V

    goto :goto_1

    .line 223
    .end local v0    # "delayMSTemp":J
    :cond_4
    iget-wide v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->maxMS:J

    goto :goto_3

    .line 248
    :cond_5
    iput p1, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderMode:I

    goto :goto_2

    .line 197
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method shutdownTimer()V
    .locals 1

    .prologue
    .line 163
    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    .line 165
    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdown()V

    .line 167
    :cond_0
    return-void
.end method

.method startTimer()V
    .locals 8

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 129
    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 131
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-direct {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    iput-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->fixedFrameRateRunnerTask:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->fixedFrameRateRunnerTask:Ljava/util/concurrent/ScheduledFuture;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledFuture;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 136
    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->fixedFrameRateRunnerTask:Ljava/util/concurrent/ScheduledFuture;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 139
    :cond_1
    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderRequestWatcherTask:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderRequestWatcherTask:Ljava/util/concurrent/ScheduledFuture;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledFuture;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 141
    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderRequestWatcherTask:Ljava/util/concurrent/ScheduledFuture;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 144
    :cond_2
    iput-object v2, p0, Lcom/qualcomm/ar/pl/RenderManager;->fixedFrameRateRunnerTask:Ljava/util/concurrent/ScheduledFuture;

    .line 145
    iput-object v2, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderRequestWatcherTask:Ljava/util/concurrent/ScheduledFuture;

    .line 157
    iget-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v1, Lcom/qualcomm/ar/pl/RenderManager$RenderRequestWatcher;

    invoke-direct {v1, p0, v2}, Lcom/qualcomm/ar/pl/RenderManager$RenderRequestWatcher;-><init>(Lcom/qualcomm/ar/pl/RenderManager;Lcom/qualcomm/ar/pl/RenderManager$1;)V

    const-wide/16 v2, 0x0

    iget-wide v4, p0, Lcom/qualcomm/ar/pl/RenderManager;->delayMS:J

    const-wide/16 v6, 0x4

    div-long/2addr v4, v6

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual/range {v0 .. v6}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, p0, Lcom/qualcomm/ar/pl/RenderManager;->renderRequestWatcherTask:Ljava/util/concurrent/ScheduledFuture;

    .line 158
    return-void
.end method

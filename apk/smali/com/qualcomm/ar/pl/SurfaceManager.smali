.class public Lcom/qualcomm/ar/pl/SurfaceManager;
.super Ljava/lang/Object;
.source "SurfaceManager.java"


# static fields
.field private static final MODULENAME:Ljava/lang/String; = "SurfaceManager"


# instance fields
.field addSurfaceLock:Ljava/util/concurrent/locks/Lock;

.field cameraSurfaceParentView:Landroid/view/View;

.field cciForSurface:Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

.field glSurfaceView:Landroid/opengl/GLSurfaceView;

.field glSurfaceViewChildPosition:I

.field renderWhenDirtyEnabled:Z

.field viewLock:Ljava/util/concurrent/locks/Lock;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-boolean v0, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->renderWhenDirtyEnabled:Z

    .line 52
    iput-object v1, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    .line 53
    iput v0, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceViewChildPosition:I

    .line 54
    iput-object v1, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->cameraSurfaceParentView:Landroid/view/View;

    .line 56
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->viewLock:Ljava/util/concurrent/locks/Lock;

    .line 57
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->addSurfaceLock:Ljava/util/concurrent/locks/Lock;

    .line 58
    return-void
.end method

.method static synthetic access$000(Lcom/qualcomm/ar/pl/SurfaceManager;Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;)V
    .locals 0
    .param p0, "x0"    # Lcom/qualcomm/ar/pl/SurfaceManager;
    .param p1, "x1"    # Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    .prologue
    .line 23
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/SurfaceManager;->setupCameraSurface(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;)V

    return-void
.end method

.method private applyRenderWhenDirty()Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 111
    iget-object v2, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    if-eqz v2, :cond_1

    .line 114
    iget-object v2, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    iget-boolean v3, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->renderWhenDirtyEnabled:Z

    if-eqz v3, :cond_0

    :goto_0
    invoke-virtual {v2, v0}, Landroid/opengl/GLSurfaceView;->setRenderMode(I)V

    .line 118
    :goto_1
    return v1

    :cond_0
    move v0, v1

    .line 114
    goto :goto_0

    :cond_1
    move v1, v0

    .line 118
    goto :goto_1
.end method

.method private searchForGLSurfaceView(Landroid/view/View;)Landroid/opengl/GLSurfaceView;
    .locals 8
    .param p1, "rootView"    # Landroid/view/View;

    .prologue
    .line 70
    const/4 v5, 0x0

    .line 71
    .local v5, "result":Landroid/opengl/GLSurfaceView;
    const/4 v7, 0x0

    iput v7, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceViewChildPosition:I

    .line 75
    :try_start_0
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    move-object v6, v0

    .line 77
    .local v6, "rootViewGroup":Landroid/view/ViewGroup;
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    .line 78
    .local v4, "numChildren":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v4, :cond_0

    .line 80
    invoke-virtual {v6, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 82
    .local v1, "childView":Landroid/view/View;
    instance-of v7, v1, Landroid/opengl/GLSurfaceView;

    if-eqz v7, :cond_1

    .line 84
    move-object v0, v1

    check-cast v0, Landroid/opengl/GLSurfaceView;

    move-object v5, v0

    .line 85
    iput v3, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceViewChildPosition:I

    .end local v1    # "childView":Landroid/view/View;
    :cond_0
    move-object v7, v5

    .line 103
    .end local v3    # "i":I
    .end local v4    # "numChildren":I
    .end local v6    # "rootViewGroup":Landroid/view/ViewGroup;
    :goto_1
    return-object v7

    .line 88
    .restart local v1    # "childView":Landroid/view/View;
    .restart local v3    # "i":I
    .restart local v4    # "numChildren":I
    .restart local v6    # "rootViewGroup":Landroid/view/ViewGroup;
    :cond_1
    instance-of v7, v1, Landroid/view/ViewGroup;

    if-eqz v7, :cond_2

    .line 90
    invoke-direct {p0, v1}, Lcom/qualcomm/ar/pl/SurfaceManager;->searchForGLSurfaceView(Landroid/view/View;)Landroid/opengl/GLSurfaceView;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v5

    .line 91
    if-nez v5, :cond_0

    .line 78
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 98
    .end local v1    # "childView":Landroid/view/View;
    .end local v3    # "i":I
    .end local v4    # "numChildren":I
    .end local v6    # "rootViewGroup":Landroid/view/ViewGroup;
    :catch_0
    move-exception v2

    .line 100
    .local v2, "e":Ljava/lang/Exception;
    const/4 v7, 0x0

    goto :goto_1
.end method

.method private setupCameraSurface(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;)V
    .locals 4
    .param p1, "cci"    # Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    .prologue
    .line 126
    iget-object v2, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surface:Lcom/qualcomm/ar/pl/CameraSurface;

    if-nez v2, :cond_1

    .line 129
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    .line 130
    .local v0, "a":Landroid/app/Activity;
    new-instance v2, Lcom/qualcomm/ar/pl/CameraSurface;

    invoke-direct {v2, v0}, Lcom/qualcomm/ar/pl/CameraSurface;-><init>(Landroid/content/Context;)V

    iput-object v2, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surface:Lcom/qualcomm/ar/pl/CameraSurface;

    .line 149
    .end local v0    # "a":Landroid/app/Activity;
    :cond_0
    :goto_0
    iget-object v2, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surface:Lcom/qualcomm/ar/pl/CameraSurface;

    iget-object v3, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-virtual {v2, v3}, Lcom/qualcomm/ar/pl/CameraSurface;->setCamera(Landroid/hardware/Camera;)V

    .line 151
    return-void

    .line 137
    :cond_1
    iget-object v2, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surface:Lcom/qualcomm/ar/pl/CameraSurface;

    invoke-virtual {v2}, Lcom/qualcomm/ar/pl/CameraSurface;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_0

    const-class v2, Landroid/view/ViewGroup;

    iget-object v3, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surface:Lcom/qualcomm/ar/pl/CameraSurface;

    invoke-virtual {v3}, Lcom/qualcomm/ar/pl/CameraSurface;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 140
    iget-object v2, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surface:Lcom/qualcomm/ar/pl/CameraSurface;

    invoke-virtual {v2}, Lcom/qualcomm/ar/pl/CameraSurface;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 141
    .local v1, "vg":Landroid/view/ViewGroup;
    iget-object v2, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surface:Lcom/qualcomm/ar/pl/CameraSurface;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_0
.end method


# virtual methods
.method public addCameraSurface(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;)Z
    .locals 5
    .param p1, "cci"    # Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    .prologue
    const/4 v3, 0x0

    .line 242
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    .line 245
    .local v0, "activity":Landroid/app/Activity;
    if-nez v0, :cond_1

    .line 319
    :cond_0
    :goto_0
    return v3

    .line 252
    :cond_1
    iput-object p1, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->cciForSurface:Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    .line 255
    const/4 v1, 0x0

    .line 259
    .local v1, "didExceptionHappen":Z
    iget-object v4, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->viewLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 266
    :try_start_0
    new-instance v4, Lcom/qualcomm/ar/pl/SurfaceManager$1;

    invoke-direct {v4, p0}, Lcom/qualcomm/ar/pl/SurfaceManager$1;-><init>(Lcom/qualcomm/ar/pl/SurfaceManager;)V

    invoke-virtual {v0, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 315
    iget-object v4, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->viewLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 319
    :goto_1
    if-nez v1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    .line 307
    :catch_0
    move-exception v2

    .line 310
    .local v2, "exception":Ljava/lang/Exception;
    const/4 v1, 0x1

    .line 315
    iget-object v4, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->viewLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_1

    .end local v2    # "exception":Ljava/lang/Exception;
    :catchall_0
    move-exception v3

    iget-object v4, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->viewLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v3
.end method

.method public requestRender()V
    .locals 3

    .prologue
    .line 217
    iget-object v2, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    if-nez v2, :cond_0

    .line 220
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    .line 221
    .local v0, "activity":Landroid/app/Activity;
    if-eqz v0, :cond_0

    .line 225
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 226
    .local v1, "decorView":Landroid/view/View;
    invoke-direct {p0, v1}, Lcom/qualcomm/ar/pl/SurfaceManager;->searchForGLSurfaceView(Landroid/view/View;)Landroid/opengl/GLSurfaceView;

    move-result-object v2

    iput-object v2, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    .line 230
    .end local v0    # "activity":Landroid/app/Activity;
    .end local v1    # "decorView":Landroid/view/View;
    :cond_0
    iget-object v2, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    if-eqz v2, :cond_1

    .line 232
    iget-object v2, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v2}, Landroid/opengl/GLSurfaceView;->requestRender()V

    .line 234
    :cond_1
    return-void
.end method

.method public retrieveGLSurfaceView()Z
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 166
    :try_start_0
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    .line 167
    .local v0, "activity":Landroid/app/Activity;
    if-nez v0, :cond_0

    .line 198
    .end local v0    # "activity":Landroid/app/Activity;
    :goto_0
    return v4

    .line 175
    .restart local v0    # "activity":Landroid/app/Activity;
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 176
    .local v1, "decorView":Landroid/view/View;
    invoke-direct {p0, v1}, Lcom/qualcomm/ar/pl/SurfaceManager;->searchForGLSurfaceView(Landroid/view/View;)Landroid/opengl/GLSurfaceView;

    move-result-object v3

    iput-object v3, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    .line 179
    iget-object v3, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    if-nez v3, :cond_1

    .line 182
    iput-object v1, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->cameraSurfaceParentView:Landroid/view/View;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 198
    :goto_1
    iget-object v3, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    :goto_2
    move v4, v3

    goto :goto_0

    .line 187
    :cond_1
    :try_start_1
    iget-object v3, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->glSurfaceView:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v3}, Landroid/opengl/GLSurfaceView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    iput-object v3, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->cameraSurfaceParentView:Landroid/view/View;

    .line 188
    invoke-direct {p0}, Lcom/qualcomm/ar/pl/SurfaceManager;->applyRenderWhenDirty()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 191
    .end local v0    # "activity":Landroid/app/Activity;
    .end local v1    # "decorView":Landroid/view/View;
    :catch_0
    move-exception v2

    .line 194
    .local v2, "e":Ljava/lang/Exception;
    goto :goto_0

    .end local v2    # "e":Ljava/lang/Exception;
    .restart local v0    # "activity":Landroid/app/Activity;
    .restart local v1    # "decorView":Landroid/view/View;
    :cond_2
    move v3, v4

    .line 198
    goto :goto_2
.end method

.method public setEnableRenderWhenDirty(Z)Z
    .locals 1
    .param p1, "enabled"    # Z

    .prologue
    .line 206
    iput-boolean p1, p0, Lcom/qualcomm/ar/pl/SurfaceManager;->renderWhenDirtyEnabled:Z

    .line 207
    invoke-direct {p0}, Lcom/qualcomm/ar/pl/SurfaceManager;->applyRenderWhenDirty()Z

    move-result v0

    .line 209
    .local v0, "result":Z
    return v0
.end method

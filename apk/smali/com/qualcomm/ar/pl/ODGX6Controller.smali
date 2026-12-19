.class public Lcom/qualcomm/ar/pl/ODGX6Controller;
.super Ljava/lang/Object;
.source "ODGX6Controller.java"


# static fields
.field private static final MODULENAME:Ljava/lang/String; = "ODGX6Controller"


# instance fields
.field private stereoEnabled:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/ar/pl/ODGX6Controller;->stereoEnabled:Z

    .line 29
    return-void
.end method

.method private findSurfaceView(Landroid/view/ViewGroup;)Landroid/view/SurfaceView;
    .locals 5
    .param p1, "vg"    # Landroid/view/ViewGroup;

    .prologue
    .line 74
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 75
    .local v1, "numChildren":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, v1, :cond_2

    .line 77
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 80
    .local v3, "v":Landroid/view/View;
    instance-of v4, v3, Landroid/view/SurfaceView;

    if-eqz v4, :cond_0

    move-object v2, v3

    .line 83
    check-cast v2, Landroid/view/SurfaceView;

    .line 84
    .local v2, "sv":Landroid/view/SurfaceView;
    invoke-virtual {v2}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Surface;->isValid()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 100
    .end local v2    # "sv":Landroid/view/SurfaceView;
    .end local v3    # "v":Landroid/view/View;
    :goto_1
    return-object v2

    .line 94
    .restart local v3    # "v":Landroid/view/View;
    :cond_0
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_1

    .line 97
    check-cast v3, Landroid/view/ViewGroup;

    .end local v3    # "v":Landroid/view/View;
    invoke-direct {p0, v3}, Lcom/qualcomm/ar/pl/ODGX6Controller;->findSurfaceView(Landroid/view/ViewGroup;)Landroid/view/SurfaceView;

    move-result-object v2

    goto :goto_1

    .line 75
    .restart local v3    # "v":Landroid/view/View;
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 100
    .end local v3    # "v":Landroid/view/View;
    :cond_2
    const/4 v2, 0x0

    goto :goto_1
.end method

.method private getSurfaceView()Landroid/view/SurfaceView;
    .locals 3

    .prologue
    .line 67
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    .line 68
    .local v0, "activity":Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    move-object v1, v2

    check-cast v1, Landroid/view/ViewGroup;

    .line 69
    .local v1, "vg":Landroid/view/ViewGroup;
    invoke-direct {p0, v1}, Lcom/qualcomm/ar/pl/ODGX6Controller;->findSurfaceView(Landroid/view/ViewGroup;)Landroid/view/SurfaceView;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method public getStereo()Z
    .locals 1

    .prologue
    .line 61
    iget-boolean v0, p0, Lcom/qualcomm/ar/pl/ODGX6Controller;->stereoEnabled:Z

    return v0
.end method

.method public setStereo(Z)Z
    .locals 4
    .param p1, "enable"    # Z

    .prologue
    .line 35
    invoke-direct {p0}, Lcom/qualcomm/ar/pl/ODGX6Controller;->getSurfaceView()Landroid/view/SurfaceView;

    move-result-object v1

    .line 36
    .local v1, "sv":Landroid/view/SurfaceView;
    if-nez v1, :cond_0

    .line 39
    const/4 v2, 0x0

    .line 55
    :goto_0
    return v2

    .line 43
    :cond_0
    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    .line 45
    .local v0, "sh":Landroid/view/SurfaceHolder;
    if-eqz p1, :cond_1

    .line 47
    sget-object v2, Lcom/ti/s3d/S3DView$Layout;->SIDE_BY_SIDE_LR:Lcom/ti/s3d/S3DView$Layout;

    sget-object v3, Lcom/ti/s3d/S3DView$RenderMode;->STEREO:Lcom/ti/s3d/S3DView$RenderMode;

    invoke-static {v0, v2, v3}, Lcom/ti/s3d/S3DView;->configureSurface(Landroid/view/SurfaceHolder;Lcom/ti/s3d/S3DView$Layout;Lcom/ti/s3d/S3DView$RenderMode;)V

    .line 53
    :goto_1
    iput-boolean p1, p0, Lcom/qualcomm/ar/pl/ODGX6Controller;->stereoEnabled:Z

    .line 55
    const/4 v2, 0x1

    goto :goto_0

    .line 51
    :cond_1
    sget-object v2, Lcom/ti/s3d/S3DView$Layout;->MONO:Lcom/ti/s3d/S3DView$Layout;

    sget-object v3, Lcom/ti/s3d/S3DView$RenderMode;->MONO_LEFT:Lcom/ti/s3d/S3DView$RenderMode;

    invoke-static {v0, v2, v3}, Lcom/ti/s3d/S3DView;->configureSurface(Landroid/view/SurfaceHolder;Lcom/ti/s3d/S3DView$Layout;Lcom/ti/s3d/S3DView$RenderMode;)V

    goto :goto_1
.end method

.class public Lcom/qualcomm/ar/pl/DrawOverlayView;
.super Landroid/view/View;
.source "DrawOverlayView.java"


# static fields
.field private static final MODULENAME:Ljava/lang/String; = "DrawOverlayView"


# instance fields
.field private drawable:Landroid/graphics/drawable/Drawable;

.field private mLeft:D

.field private mScale:[F

.field private mSize:[I

.field private mTop:D

.field private metrics:Landroid/util/DisplayMetrics;

.field private overlayBitmap:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 42
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 36
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->drawable:Landroid/graphics/drawable/Drawable;

    .line 43
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[BII[F[I)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "byteArray"    # [B
    .param p3, "left"    # I
    .param p4, "top"    # I
    .param p5, "scale"    # [F
    .param p6, "size"    # [I

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 46
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 36
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->drawable:Landroid/graphics/drawable/Drawable;

    .line 48
    int-to-double v4, p3

    iput-wide v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mLeft:D

    .line 49
    int-to-double v4, p4

    iput-wide v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mTop:D

    .line 50
    iput-object p5, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mScale:[F

    .line 51
    iput-object p6, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mSize:[I

    .line 55
    array-length v3, p2

    mul-int/lit8 v3, v3, 0x4

    new-array v1, v3, [B

    .line 56
    .local v1, "byteArrayRGBA":[B
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v3, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mSize:[I

    aget v3, v3, v6

    iget-object v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mSize:[I

    aget v4, v4, v7

    mul-int/2addr v3, v4

    if-ge v2, v3, :cond_0

    .line 58
    mul-int/lit8 v3, v2, 0x4

    aget-byte v4, p2, v2

    aput-byte v4, v1, v3

    .line 59
    mul-int/lit8 v3, v2, 0x4

    add-int/lit8 v3, v3, 0x1

    aget-byte v4, p2, v2

    aput-byte v4, v1, v3

    .line 60
    mul-int/lit8 v3, v2, 0x4

    add-int/lit8 v3, v3, 0x2

    aget-byte v4, p2, v2

    aput-byte v4, v1, v3

    .line 61
    mul-int/lit8 v3, v2, 0x4

    add-int/lit8 v3, v3, 0x3

    const/4 v4, -0x1

    aput-byte v4, v1, v3

    .line 56
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 65
    :cond_0
    iget-object v3, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mSize:[I

    aget v3, v3, v6

    iget-object v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mSize:[I

    aget v4, v4, v7

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->overlayBitmap:Landroid/graphics/Bitmap;

    .line 66
    iget-object v3, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->overlayBitmap:Landroid/graphics/Bitmap;

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 70
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->overlayBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v3, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v3, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->drawable:Landroid/graphics/drawable/Drawable;

    .line 72
    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    iput-object v3, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->metrics:Landroid/util/DisplayMetrics;

    .line 73
    invoke-virtual {p0}, Lcom/qualcomm/ar/pl/DrawOverlayView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 74
    .local v0, "activity":Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    iget-object v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->metrics:Landroid/util/DisplayMetrics;

    invoke-virtual {v3, v4}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 79
    return-void
.end method


# virtual methods
.method public addOverlay(Landroid/app/Activity;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 112
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 113
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/qualcomm/ar/pl/DrawOverlayView;->setVisibility(I)V

    .line 114
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/4 v9, 0x1

    .line 84
    iget-object v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->overlayBitmap:Landroid/graphics/Bitmap;

    if-nez v4, :cond_0

    .line 85
    invoke-super {p0, p1}, Landroid/view/View;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 109
    :goto_0
    return-void

    .line 90
    :cond_0
    iget-object v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->metrics:Landroid/util/DisplayMetrics;

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v4, v4

    iget-object v6, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->drawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mScale:[F

    aget v7, v7, v9

    mul-float/2addr v6, v7

    float-to-double v6, v6

    sub-double v2, v4, v6

    .line 91
    .local v2, "maxTop":D
    iget-wide v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mTop:D

    cmpg-double v4, v2, v4

    if-gez v4, :cond_1

    .line 92
    iput-wide v2, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mTop:D

    .line 94
    :cond_1
    iget-wide v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mLeft:D

    iget-object v6, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->drawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->metrics:Landroid/util/DisplayMetrics;

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v6, v7

    iget-object v7, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mScale:[F

    const/4 v8, 0x0

    aget v7, v7, v8

    mul-float/2addr v6, v7

    float-to-double v6, v6

    add-double/2addr v4, v6

    double-to-int v1, v4

    .line 95
    .local v1, "right":I
    iget-wide v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mTop:D

    iget-object v6, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->drawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v6

    int-to-float v6, v6

    iget-object v7, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->metrics:Landroid/util/DisplayMetrics;

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v6, v7

    iget-object v7, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mScale:[F

    aget v7, v7, v9

    mul-float/2addr v6, v7

    float-to-double v6, v6

    add-double/2addr v4, v6

    double-to-int v0, v4

    .line 97
    .local v0, "bottom":I
    iget-object v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->drawable:Landroid/graphics/drawable/Drawable;

    iget-wide v6, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mLeft:D

    double-to-int v5, v6

    iget-wide v6, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->mTop:D

    double-to-int v6, v6

    invoke-virtual {v4, v5, v6, v1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 104
    iget-object v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->drawable:Landroid/graphics/drawable/Drawable;

    const/16 v5, 0x64

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 105
    iget-object v4, p0, Lcom/qualcomm/ar/pl/DrawOverlayView;->drawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 107
    invoke-super {p0, p1}, Landroid/view/View;->dispatchDraw(Landroid/graphics/Canvas;)V

    goto :goto_0
.end method

.method public removeOverlay(Landroid/app/Activity;Landroid/view/View;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "childView"    # Landroid/view/View;

    .prologue
    .line 120
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    :goto_0
    return-void

    .line 122
    :catch_0
    move-exception v0

    goto :goto_0
.end method

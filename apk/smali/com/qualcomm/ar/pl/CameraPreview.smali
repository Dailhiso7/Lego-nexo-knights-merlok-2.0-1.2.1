.class public Lcom/qualcomm/ar/pl/CameraPreview;
.super Ljava/lang/Object;
.source "CameraPreview.java"

# interfaces
.implements Landroid/hardware/Camera$PreviewCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    }
.end annotation


# static fields
.field private static final AR_CAMERA_DIRECTION_BACK:I = 0x10002011

.field private static final AR_CAMERA_DIRECTION_FRONT:I = 0x10002012

.field private static final AR_CAMERA_DIRECTION_UNKNOWN:I = 0x10002010

.field private static final AR_CAMERA_EXPOSUREMODE_AUTO:I = 0x30002000

.field private static final AR_CAMERA_EXPOSUREMODE_CONTINUOUSAUTO:I = 0x30004000

.field private static final AR_CAMERA_EXPOSUREMODE_LOCKED:I = 0x30001000

.field private static final AR_CAMERA_FOCUSMODE_AUTO:I = 0x30000020

.field private static final AR_CAMERA_FOCUSMODE_CONTINUOUSAUTO:I = 0x30000040

.field private static final AR_CAMERA_FOCUSMODE_FIXED:I = 0x30000200

.field private static final AR_CAMERA_FOCUSMODE_INFINITY:I = 0x30000100

.field private static final AR_CAMERA_FOCUSMODE_MACRO:I = 0x30000080

.field private static final AR_CAMERA_FOCUSMODE_NORMAL:I = 0x30000010

.field private static final AR_CAMERA_IMAGE_FORMAT_ARGB32:I = 0x10001105

.field private static final AR_CAMERA_IMAGE_FORMAT_ARGB8888:I = 0x10001105

.field private static final AR_CAMERA_IMAGE_FORMAT_BGR24:I = 0x1000110e

.field private static final AR_CAMERA_IMAGE_FORMAT_BGR888:I = 0x1000110e

.field private static final AR_CAMERA_IMAGE_FORMAT_BGRA32:I = 0x10001106

.field private static final AR_CAMERA_IMAGE_FORMAT_BGRA8888:I = 0x10001106

.field private static final AR_CAMERA_IMAGE_FORMAT_LUM:I = 0x10001101

.field private static final AR_CAMERA_IMAGE_FORMAT_NV12:I = 0x10001107

.field private static final AR_CAMERA_IMAGE_FORMAT_NV16:I = 0x10001108

.field private static final AR_CAMERA_IMAGE_FORMAT_NV21:I = 0x10001109

.field private static final AR_CAMERA_IMAGE_FORMAT_RGB24:I = 0x10001103

.field private static final AR_CAMERA_IMAGE_FORMAT_RGB565:I = 0x10001102

.field private static final AR_CAMERA_IMAGE_FORMAT_RGB888:I = 0x10001103

.field private static final AR_CAMERA_IMAGE_FORMAT_RGBA32:I = 0x10001104

.field private static final AR_CAMERA_IMAGE_FORMAT_RGBA4444:I = 0x1000110d

.field private static final AR_CAMERA_IMAGE_FORMAT_RGBA5551:I = 0x1000110c

.field private static final AR_CAMERA_IMAGE_FORMAT_RGBA8888:I = 0x10001104

.field private static final AR_CAMERA_IMAGE_FORMAT_UNKNOWN:I = 0x10001100

.field private static final AR_CAMERA_IMAGE_FORMAT_YV12:I = 0x1000110a

.field private static final AR_CAMERA_IMAGE_FORMAT_YV16:I = 0x1000110b

.field private static final AR_CAMERA_PARAMTYPE_BASE:I = 0x20000000

.field private static final AR_CAMERA_PARAMTYPE_BRIGHTNESSRANGE:I = 0x20010000

.field private static final AR_CAMERA_PARAMTYPE_BRIGHTNESSVALUE:I = 0x20008000

.field private static final AR_CAMERA_PARAMTYPE_CONTRASTRANGE:I = 0x20040000

.field private static final AR_CAMERA_PARAMTYPE_CONTRASTVALUE:I = 0x20020000

.field private static final AR_CAMERA_PARAMTYPE_EXPOSURECOMPENSATIONRANGE:I = 0x20000200

.field private static final AR_CAMERA_PARAMTYPE_EXPOSURECOMPENSATIONVALUE:I = 0x20000100

.field private static final AR_CAMERA_PARAMTYPE_EXPOSUREMODE:I = 0x20000020

.field private static final AR_CAMERA_PARAMTYPE_EXPOSURERANGE:I = 0x20000080

.field private static final AR_CAMERA_PARAMTYPE_EXPOSUREVALUE:I = 0x20000040

.field private static final AR_CAMERA_PARAMTYPE_FOCUSMODE:I = 0x20000002

.field private static final AR_CAMERA_PARAMTYPE_FOCUSRANGE:I = 0x20000008

.field private static final AR_CAMERA_PARAMTYPE_FOCUSREGION:I = 0x20000010

.field private static final AR_CAMERA_PARAMTYPE_FOCUSVALUE:I = 0x20000004

.field private static final AR_CAMERA_PARAMTYPE_ISO:I = 0x20100000

.field private static final AR_CAMERA_PARAMTYPE_RECORDING_HINT:I = 0x20200000

.field private static final AR_CAMERA_PARAMTYPE_ROTATION:I = 0x20080000

.field private static final AR_CAMERA_PARAMTYPE_TORCHMODE:I = 0x20000001

.field private static final AR_CAMERA_PARAMTYPE_VIDEO_STABILIZATION:I = 0x20800000

.field private static final AR_CAMERA_PARAMTYPE_WHITEBALANCEMODE:I = 0x20000400

.field private static final AR_CAMERA_PARAMTYPE_WHITEBALANCERANGE:I = 0x20001000

.field private static final AR_CAMERA_PARAMTYPE_WHITEBALANCEVALUE:I = 0x20000800

.field private static final AR_CAMERA_PARAMTYPE_ZOOMRANGE:I = 0x20004000

.field private static final AR_CAMERA_PARAMTYPE_ZOOMVALUE:I = 0x20002000

.field private static final AR_CAMERA_PARAMVALUE_BASE:I = 0x30000000

.field private static final AR_CAMERA_STATUS_CAPTURE_RUNNING:I = 0x10002003

.field private static final AR_CAMERA_STATUS_OPENED:I = 0x10002002

.field private static final AR_CAMERA_STATUS_UNINITIALIZED:I = 0x10002001

.field private static final AR_CAMERA_STATUS_UNKNOWN:I = 0x10002000

.field private static final AR_CAMERA_TORCHMODE_AUTO:I = 0x30000004

.field private static final AR_CAMERA_TORCHMODE_CONTINUOUSAUTO:I = 0x30000008

.field private static final AR_CAMERA_TORCHMODE_OFF:I = 0x30000001

.field private static final AR_CAMERA_TORCHMODE_ON:I = 0x30000002

.field private static final AR_CAMERA_TYPE_MONO:I = 0x10003011

.field private static final AR_CAMERA_TYPE_STEREO:I = 0x10003012

.field private static final AR_CAMERA_TYPE_UNKNOWN:I = 0x10003010

.field private static final AR_CAMERA_WHITEBALANCEMODE_AUTO:I = 0x30020000

.field private static final AR_CAMERA_WHITEBALANCEMODE_CONTINUOUSAUTO:I = 0x30040000

.field private static final AR_CAMERA_WHITEBALANCEMODE_LOCKED:I = 0x30010000

.field private static final CAMERA_CAPSINFO_VALUE_NUM_SUPPORTED_FRAMERATES:I = 0x4

.field private static final CAMERA_CAPSINFO_VALUE_NUM_SUPPORTED_IMAGEFORMATS:I = 0x5

.field private static final CAMERA_CAPSINFO_VALUE_NUM_SUPPORTED_IMAGESIZES:I = 0x3

.field private static final CAMERA_CAPSINFO_VALUE_SUPPORTED_PARAMVALUES:I = 0x2

.field private static final CAMERA_CAPSINFO_VALUE_SUPPORTED_QUERYABLE_PARAMS:I = 0x0

.field private static final CAMERA_CAPSINFO_VALUE_SUPPORTED_SETTABLE_PARAMS:I = 0x1

.field private static final CAMERA_CAPTUREINFO_VALUE_FORMAT:I = 0x2

.field private static final CAMERA_CAPTUREINFO_VALUE_FRAMERATE:I = 0x3

.field private static final CAMERA_CAPTUREINFO_VALUE_HEIGHT:I = 0x1

.field private static final CAMERA_CAPTUREINFO_VALUE_PREVIEWSURFACEENABLED:I = 0x4

.field private static final CAMERA_CAPTUREINFO_VALUE_WIDTH:I = 0x0

.field private static final CAMERA_IMAGE_FORMAT_CONVERSIONTABLE:[I

.field private static CONVERT_FORMAT_TO_ANDROID:Z = false

.field private static CONVERT_FORMAT_TO_PL:Z = false

.field private static final FOCUS_MODE_NORMAL:Ljava/lang/String; = "normal"

.field private static final MODULENAME:Ljava/lang/String; = "CameraPreview"

.field private static final NUM_CAPTURE_BUFFERS:I = 0x2

.field private static final NUM_CAPTURE_BUFFERS_TO_ADD:I = 0x2

.field private static final NUM_MAX_CAMERAOPEN_RETRY:I = 0xa

.field private static final TIME_CAMERAOPEN_RETRY_DELAY_MS:I = 0xfa

.field private static final _NUM_CAMERA_CAPSINFO_VALUE_:I = 0x6

.field private static final _NUM_CAMERA_CAPTUREINFO_VALUE_:I = 0x5


# instance fields
.field private cameraCacheInfo:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;",
            ">;"
        }
    .end annotation
.end field

.field private cameraCacheInfoIndexCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Landroid/hardware/Camera;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 188
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/qualcomm/ar/pl/CameraPreview;->CAMERA_IMAGE_FORMAT_CONVERSIONTABLE:[I

    .line 198
    const/4 v0, 0x1

    sput-boolean v0, Lcom/qualcomm/ar/pl/CameraPreview;->CONVERT_FORMAT_TO_PL:Z

    .line 199
    const/4 v0, 0x0

    sput-boolean v0, Lcom/qualcomm/ar/pl/CameraPreview;->CONVERT_FORMAT_TO_ANDROID:Z

    return-void

    .line 188
    :array_0
    .array-data 4
        0x10
        0x10001108
        0x11
        0x10001109
        0x4
        0x10001102
        0x32315659
        0x1000110a
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 222
    iput-object v0, p0, Lcom/qualcomm/ar/pl/CameraPreview;->surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;

    .line 223
    iput-object v0, p0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfo:Ljava/util/Vector;

    .line 224
    iput-object v0, p0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfoIndexCache:Ljava/util/HashMap;

    .line 225
    return-void
.end method

.method static synthetic access$000(Lcom/qualcomm/ar/pl/CameraPreview;)Ljava/util/HashMap;
    .locals 1
    .param p0, "x0"    # Lcom/qualcomm/ar/pl/CameraPreview;

    .prologue
    .line 35
    iget-object v0, p0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfoIndexCache:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$100(Lcom/qualcomm/ar/pl/CameraPreview;I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    .locals 1
    .param p0, "x0"    # Lcom/qualcomm/ar/pl/CameraPreview;
    .param p1, "x1"    # I

    .prologue
    .line 35
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v0

    return-object v0
.end method

.method private checkPermission()Z
    .locals 5

    .prologue
    .line 239
    :try_start_0
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    .line 240
    .local v0, "activity":Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 242
    .local v2, "pm":Landroid/content/pm/PackageManager;
    const-string v3, "android.permission.CAMERA"

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    .line 243
    .local v1, "isPermissionGranted":I
    if-nez v1, :cond_0

    .line 246
    const/4 v3, 0x1

    .line 258
    .end local v0    # "activity":Landroid/app/Activity;
    .end local v1    # "isPermissionGranted":I
    .end local v2    # "pm":Landroid/content/pm/PackageManager;
    :goto_0
    return v3

    .line 253
    :catch_0
    move-exception v3

    .line 258
    :cond_0
    const/4 v3, 0x0

    goto :goto_0
.end method

.method private getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    .locals 1
    .param p1, "cameraCacheInfoIndex"    # I

    .prologue
    .line 378
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfo:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    .line 381
    :cond_0
    const/4 v0, 0x0

    .line 385
    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfo:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    goto :goto_0
.end method

.method private getCameraDeviceIndex(III)I
    .locals 8
    .param p1, "camIndex"    # I
    .param p2, "type"    # I
    .param p3, "direction"    # I

    .prologue
    const/4 v7, 0x2

    const/4 v5, -0x1

    .line 265
    const v6, 0x10003010

    if-eq p2, v6, :cond_0

    .line 273
    :cond_0
    const/16 v6, 0x9

    invoke-static {v6}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 276
    const/4 v0, -0x1

    .line 279
    .local v0, "camInfoDirection":I
    packed-switch p3, :pswitch_data_0

    .line 295
    invoke-static {v7}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    move v3, v5

    .line 353
    .end local v0    # "camInfoDirection":I
    :cond_1
    :goto_0
    return v3

    .line 286
    .restart local v0    # "camInfoDirection":I
    :pswitch_0
    const/4 v0, 0x0

    .line 301
    :goto_1
    :pswitch_1
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v4

    .line 304
    .local v4, "num":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2
    if-ge v3, v4, :cond_4

    .line 306
    new-instance v1, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v1}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 309
    .local v1, "cameraInfo":Landroid/hardware/Camera$CameraInfo;
    :try_start_0
    invoke-static {v3, v1}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 318
    if-ltz v0, :cond_2

    iget v6, v1, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne v0, v6, :cond_3

    .line 322
    :cond_2
    if-ltz p1, :cond_1

    if-eq p1, v3, :cond_1

    .line 304
    :cond_3
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 290
    .end local v1    # "cameraInfo":Landroid/hardware/Camera$CameraInfo;
    .end local v3    # "i":I
    .end local v4    # "num":I
    :pswitch_2
    const/4 v0, 0x1

    .line 291
    goto :goto_1

    .line 311
    .restart local v1    # "cameraInfo":Landroid/hardware/Camera$CameraInfo;
    .restart local v3    # "i":I
    .restart local v4    # "num":I
    :catch_0
    move-exception v2

    .line 314
    .local v2, "e":Ljava/lang/Exception;
    goto :goto_3

    .line 331
    .end local v1    # "cameraInfo":Landroid/hardware/Camera$CameraInfo;
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_4
    const/4 v6, 0x6

    invoke-static {v6}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    move v3, v5

    .line 333
    goto :goto_0

    .line 337
    .end local v0    # "camInfoDirection":I
    .end local v3    # "i":I
    .end local v4    # "num":I
    :cond_5
    const v6, 0x10002012

    if-ne p3, v6, :cond_6

    .line 339
    invoke-static {v7}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    move v3, v5

    .line 341
    goto :goto_0

    .line 346
    :cond_6
    const/4 v6, 0x1

    if-lt p1, v6, :cond_7

    .line 348
    invoke-static {v7}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    move v3, v5

    .line 350
    goto :goto_0

    .line 353
    :cond_7
    const/4 v3, 0x0

    goto :goto_0

    .line 279
    nop

    :pswitch_data_0
    .packed-switch 0x10002010
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method private getCameraParameters(Landroid/hardware/Camera;)Landroid/hardware/Camera$Parameters;
    .locals 2
    .param p1, "camera"    # Landroid/hardware/Camera;

    .prologue
    .line 360
    const/4 v0, 0x0

    .line 365
    .local v0, "params":Landroid/hardware/Camera$Parameters;
    :try_start_0
    invoke-virtual {p1}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 372
    :goto_0
    return-object v0

    .line 367
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private native newFrameAvailable(IIII[BJ)V
.end method

.method private setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V
    .locals 7
    .param p1, "cci"    # Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    .param p2, "capsIndex"    # I
    .param p3, "paramType"    # I
    .param p4, "value"    # Z

    .prologue
    const/4 v6, 0x1

    .line 741
    const/4 v0, 0x0

    .line 742
    .local v0, "baseValue":I
    packed-switch p2, :pswitch_data_0

    .line 770
    :goto_0
    return-void

    .line 745
    :pswitch_0
    const/high16 v0, 0x30000000

    .line 758
    :goto_1
    xor-int/lit8 v2, v0, -0x1

    and-int/2addr v2, p3

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    div-double/2addr v2, v4

    double-to-int v1, v2

    .line 762
    .local v1, "index":I
    if-eqz p4, :cond_0

    .line 764
    iget-object v2, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    aget v3, v2, p2

    shl-int v4, v6, v1

    or-int/2addr v3, v4

    aput v3, v2, p2

    goto :goto_0

    .line 750
    .end local v1    # "index":I
    :pswitch_1
    const/high16 v0, 0x20000000

    .line 751
    goto :goto_1

    .line 768
    .restart local v1    # "index":I
    :cond_0
    iget-object v2, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    aget v3, v2, p2

    shl-int v4, v6, v1

    xor-int/lit8 v4, v4, -0x1

    and-int/2addr v3, v4

    aput v3, v2, p2

    goto :goto_0

    .line 742
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private setCameraCaptureParams(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;Landroid/hardware/Camera$Parameters;[I[I)Z
    .locals 10
    .param p1, "camCacheInfo"    # Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    .param p2, "camParams"    # Landroid/hardware/Camera$Parameters;
    .param p3, "captureInfo"    # [I
    .param p4, "overrideCaptureInfo"    # [I

    .prologue
    const/4 v9, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 510
    if-nez p3, :cond_0

    if-eqz p4, :cond_1

    .line 512
    :cond_0
    if-eqz p4, :cond_2

    aget v5, p4, v7

    :goto_0
    iput v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideWidth:I

    .line 513
    if-eqz p4, :cond_3

    aget v5, p4, v6

    :goto_1
    iput v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideHeight:I

    .line 514
    if-eqz p4, :cond_4

    aget v5, p4, v9

    :goto_2
    sget-boolean v8, Lcom/qualcomm/ar/pl/CameraPreview;->CONVERT_FORMAT_TO_ANDROID:Z

    invoke-direct {p0, v5, v8}, Lcom/qualcomm/ar/pl/CameraPreview;->translateImageFormat(IZ)I

    move-result v5

    iput v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideFormatAndroid:I

    .line 521
    :cond_1
    if-nez p3, :cond_5

    move v5, v6

    .line 633
    :goto_3
    return v5

    .line 512
    :cond_2
    aget v5, p3, v7

    goto :goto_0

    .line 513
    :cond_3
    aget v5, p3, v6

    goto :goto_1

    .line 514
    :cond_4
    aget v5, p3, v9

    goto :goto_2

    .line 528
    :cond_5
    aget v5, p3, v7

    iput v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestWidth:I

    .line 529
    aget v5, p3, v6

    iput v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestHeight:I

    .line 530
    aget v5, p3, v9

    sget-boolean v8, Lcom/qualcomm/ar/pl/CameraPreview;->CONVERT_FORMAT_TO_ANDROID:Z

    invoke-direct {p0, v5, v8}, Lcom/qualcomm/ar/pl/CameraPreview;->translateImageFormat(IZ)I

    move-result v5

    iput v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestFormatAndroid:I

    .line 531
    const/4 v5, 0x3

    aget v1, p3, v5

    .line 541
    .local v1, "framerate":I
    :try_start_0
    iget v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestWidth:I

    if-lez v5, :cond_6

    iget v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestHeight:I

    if-lez v5, :cond_6

    .line 544
    iget v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestWidth:I

    iget v8, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestHeight:I

    invoke-virtual {p2, v5, v8}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    .line 548
    :cond_6
    if-lez v1, :cond_7

    .line 550
    const/16 v5, 0x8

    invoke-static {v5}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 552
    invoke-direct {p0, v1, p2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraPreviewFps(ILandroid/hardware/Camera$Parameters;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 557
    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setPreviewFrameRate(I)V

    .line 567
    :cond_7
    :goto_4
    iget v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestFormatAndroid:I

    if-eqz v5, :cond_8

    .line 569
    iget v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestFormatAndroid:I

    invoke-virtual {p2, v5}, Landroid/hardware/Camera$Parameters;->setPreviewFormat(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 579
    :cond_8
    const/4 v5, 0x4

    aget v5, p3, v5

    if-lez v5, :cond_b

    move v2, v6

    .line 582
    .local v2, "previewSurfaceEnabled":Z
    :goto_5
    if-eqz v2, :cond_9

    .line 584
    const/16 v5, 0xb

    invoke-static {v5}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 588
    const/4 v4, -0x1

    .line 592
    .local v4, "textureID":I
    :try_start_1
    new-instance v5, Landroid/graphics/SurfaceTexture;

    invoke-direct {v5, v4}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surfaceTexture:Landroid/graphics/SurfaceTexture;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 602
    :try_start_2
    iget-object v5, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    iget-object v7, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v5, v7}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .end local v4    # "textureID":I
    :cond_9
    :goto_6
    move v5, v6

    .line 633
    goto :goto_3

    .line 562
    .end local v2    # "previewSurfaceEnabled":Z
    :cond_a
    :try_start_3
    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setPreviewFrameRate(I)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_4

    .line 572
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    move v5, v7

    .line 575
    goto :goto_3

    .end local v0    # "e":Ljava/lang/Exception;
    :cond_b
    move v2, v7

    .line 579
    goto :goto_5

    .line 594
    .restart local v2    # "previewSurfaceEnabled":Z
    .restart local v4    # "textureID":I
    :catch_1
    move-exception v0

    .restart local v0    # "e":Ljava/lang/Exception;
    move v5, v7

    .line 597
    goto :goto_3

    .line 612
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v4    # "textureID":I
    :cond_c
    iget-object v5, p0, Lcom/qualcomm/ar/pl/CameraPreview;->surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;

    if-eqz v5, :cond_d

    .line 615
    iget-object v5, p0, Lcom/qualcomm/ar/pl/CameraPreview;->surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;

    invoke-virtual {v5, p1}, Lcom/qualcomm/ar/pl/SurfaceManager;->addCameraSurface(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;)Z

    move-result v3

    .line 616
    .local v3, "result":Z
    if-nez v3, :cond_9

    move v5, v7

    .line 619
    goto/16 :goto_3

    .end local v3    # "result":Z
    :cond_d
    move v5, v7

    .line 627
    goto/16 :goto_3

    .line 604
    .restart local v4    # "textureID":I
    :catch_2
    move-exception v5

    goto :goto_6
.end method

.method private setCameraPreviewFps(ILandroid/hardware/Camera$Parameters;)Z
    .locals 9
    .param p1, "fps"    # I
    .param p2, "params"    # Landroid/hardware/Camera$Parameters;

    .prologue
    .line 446
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFpsRange()Ljava/util/List;

    move-result-object v6

    .line 448
    .local v6, "supportedFpsRanges":Ljava/util/List;, "Ljava/util/List<[I>;"
    mul-int/lit16 v3, p1, 0x3e8

    .line 449
    .local v3, "min_fps":I
    const v0, 0x7fffffff

    .line 450
    .local v0, "best_range":I
    const/4 v5, 0x0

    .line 452
    .local v5, "selected_range":[I
    const/16 v7, 0x3c

    if-eq p1, v7, :cond_0

    const/16 v7, 0x78

    if-ne p1, v7, :cond_3

    :cond_0
    const-string v7, "true"

    const-string v8, "vrmode-supported"

    invoke-virtual {p2, v8}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 459
    const/4 v7, 0x2

    new-array v5, v7, [I

    .line 460
    const-string v7, "vrmode"

    const/4 v8, 0x1

    invoke-virtual {p2, v7, v8}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    .line 461
    const/4 v7, 0x1

    invoke-virtual {p2, v7}, Landroid/hardware/Camera$Parameters;->setRecordingHint(Z)V

    .line 462
    const-string v7, "focus-mode"

    const-string v8, "continuous-video"

    invoke-virtual {p2, v7, v8}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 463
    const/4 v7, 0x1

    invoke-virtual {p2, v7}, Landroid/hardware/Camera$Parameters;->setAutoExposureLock(Z)V

    .line 465
    const/16 v7, 0x3c

    if-ne p1, v7, :cond_1

    .line 467
    const-string v7, "fast-fps-mode"

    const/4 v8, 0x1

    invoke-virtual {p2, v7, v8}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    .line 468
    const/4 v7, 0x0

    const v8, 0xea60

    aput v8, v5, v7

    .line 469
    const/4 v7, 0x1

    const v8, 0xea60

    aput v8, v5, v7

    .line 471
    :cond_1
    const/16 v7, 0x78

    if-ne p1, v7, :cond_2

    .line 473
    const-string v7, "fast-fps-mode"

    const/4 v8, 0x2

    invoke-virtual {p2, v7, v8}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    .line 474
    const/4 v7, 0x0

    const v8, 0x1d4c0

    aput v8, v5, v7

    .line 475
    const/4 v7, 0x1

    const v8, 0x1d4c0

    aput v8, v5, v7

    .line 494
    :cond_2
    if-eqz v5, :cond_5

    .line 498
    const/4 v7, 0x0

    aget v7, v5, v7

    const/4 v8, 0x1

    aget v8, v5, v8

    invoke-virtual {p2, v7, v8}, Landroid/hardware/Camera$Parameters;->setPreviewFpsRange(II)V

    .line 500
    const/4 v7, 0x1

    .line 502
    :goto_0
    return v7

    .line 480
    :cond_3
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "i$":Ljava/util/Iterator;
    :cond_4
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 484
    .local v4, "range":[I
    const/4 v7, 0x0

    aget v7, v4, v7

    if-ne v7, v3, :cond_4

    .line 486
    const/4 v7, 0x1

    aget v7, v4, v7

    const/4 v8, 0x0

    aget v8, v4, v8

    sub-int v1, v7, v8

    .line 487
    .local v1, "delta":I
    if-ge v1, v0, :cond_4

    .line 489
    move-object v5, v4

    goto :goto_1

    .line 502
    .end local v1    # "delta":I
    .end local v2    # "i$":Ljava/util/Iterator;
    .end local v4    # "range":[I
    :cond_5
    const/4 v7, 0x0

    goto :goto_0
.end method

.method private setCustomCameraParams(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)Z
    .locals 9
    .param p1, "cameraParams"    # Landroid/hardware/Camera$Parameters;
    .param p2, "customData"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x0

    .line 394
    const/4 v2, 0x0

    .line 397
    .local v2, "jsonObj":Lorg/json/JSONObject;
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 406
    .end local v2    # "jsonObj":Lorg/json/JSONObject;
    .local v3, "jsonObj":Lorg/json/JSONObject;
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 407
    .local v1, "elements":Ljava/util/Iterator;, "Ljava/util/Iterator<*>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 409
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 413
    .local v4, "key":Ljava/lang/String;
    :try_start_1
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v5

    .line 422
    .local v5, "value":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-class v8, Ljava/lang/String;

    if-ne v7, v8, :cond_0

    .line 425
    check-cast v5, Ljava/lang/String;

    .end local v5    # "value":Ljava/lang/Object;
    invoke-virtual {p1, v4, v5}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 399
    .end local v1    # "elements":Ljava/util/Iterator;, "Ljava/util/Iterator<*>;"
    .end local v3    # "jsonObj":Lorg/json/JSONObject;
    .end local v4    # "key":Ljava/lang/String;
    .restart local v2    # "jsonObj":Lorg/json/JSONObject;
    :catch_0
    move-exception v0

    .line 440
    :goto_1
    return v6

    .line 415
    .end local v2    # "jsonObj":Lorg/json/JSONObject;
    .restart local v1    # "elements":Ljava/util/Iterator;, "Ljava/util/Iterator<*>;"
    .restart local v3    # "jsonObj":Lorg/json/JSONObject;
    .restart local v4    # "key":Ljava/lang/String;
    :catch_1
    move-exception v0

    .local v0, "e":Lorg/json/JSONException;
    move-object v2, v3

    .line 419
    .end local v3    # "jsonObj":Lorg/json/JSONObject;
    .restart local v2    # "jsonObj":Lorg/json/JSONObject;
    goto :goto_1

    .line 427
    .end local v0    # "e":Lorg/json/JSONException;
    .end local v2    # "jsonObj":Lorg/json/JSONObject;
    .restart local v3    # "jsonObj":Lorg/json/JSONObject;
    .restart local v5    # "value":Ljava/lang/Object;
    :cond_0
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-class v8, Ljava/lang/Integer;

    if-ne v7, v8, :cond_1

    .line 430
    check-cast v5, Ljava/lang/Integer;

    .end local v5    # "value":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {p1, v4, v7}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    goto :goto_0

    .restart local v5    # "value":Ljava/lang/Object;
    :cond_1
    move-object v2, v3

    .line 435
    .end local v3    # "jsonObj":Lorg/json/JSONObject;
    .restart local v2    # "jsonObj":Lorg/json/JSONObject;
    goto :goto_1

    .line 440
    .end local v2    # "jsonObj":Lorg/json/JSONObject;
    .end local v4    # "key":Ljava/lang/String;
    .end local v5    # "value":Ljava/lang/Object;
    .restart local v3    # "jsonObj":Lorg/json/JSONObject;
    :cond_2
    const/4 v6, 0x1

    move-object v2, v3

    .end local v3    # "jsonObj":Lorg/json/JSONObject;
    .restart local v2    # "jsonObj":Lorg/json/JSONObject;
    goto :goto_1
.end method

.method private setupPreviewBuffer(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;)Z
    .locals 12
    .param p1, "cci"    # Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    .prologue
    const/4 v8, 0x1

    const/4 v11, 0x2

    const/4 v7, 0x0

    .line 640
    iget-object v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-direct {p0, v9}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraParameters(Landroid/hardware/Camera;)Landroid/hardware/Camera$Parameters;

    move-result-object v3

    .line 643
    .local v3, "cameraParams":Landroid/hardware/Camera$Parameters;
    if-nez v3, :cond_0

    .line 735
    :goto_0
    return v7

    .line 649
    :cond_0
    const/4 v1, 0x0

    .line 656
    .local v1, "bufferFormatAndroid":I
    :try_start_0
    iget v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestWidth:I

    iget v10, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideWidth:I

    if-ne v9, v10, :cond_2

    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object v9

    iget v9, v9, Landroid/hardware/Camera$Size;->width:I

    :goto_1
    iput v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferWidth:I

    .line 657
    iget v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestHeight:I

    iget v10, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideHeight:I

    if-ne v9, v10, :cond_3

    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object v9

    iget v9, v9, Landroid/hardware/Camera$Size;->height:I

    :goto_2
    iput v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferHeight:I

    .line 659
    iget v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestFormatAndroid:I

    iget v10, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideFormatAndroid:I

    if-ne v9, v10, :cond_4

    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->getPreviewFormat()I

    move-result v1

    .line 660
    :goto_3
    sget-boolean v9, Lcom/qualcomm/ar/pl/CameraPreview;->CONVERT_FORMAT_TO_PL:Z

    invoke-direct {p0, v1, v9}, Lcom/qualcomm/ar/pl/CameraPreview;->translateImageFormat(IZ)I

    move-result v9

    iput v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferFormatPL:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 670
    const/4 v0, 0x0

    .line 674
    .local v0, "bitsPerPixel":I
    :try_start_1
    new-instance v6, Landroid/graphics/PixelFormat;

    invoke-direct {v6}, Landroid/graphics/PixelFormat;-><init>()V

    .line 676
    .local v6, "pixelFormatInfo":Landroid/graphics/PixelFormat;
    invoke-static {v1, v6}, Landroid/graphics/PixelFormat;->getPixelFormatInfo(ILandroid/graphics/PixelFormat;)V

    .line 677
    iget v0, v6, Landroid/graphics/PixelFormat;->bitsPerPixel:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 697
    .end local v6    # "pixelFormatInfo":Landroid/graphics/PixelFormat;
    :cond_1
    iget v7, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferWidth:I

    iget v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferHeight:I

    mul-int/2addr v7, v9

    mul-int/2addr v7, v0

    div-int/lit8 v7, v7, 0x8

    add-int/lit16 v2, v7, 0x1000

    .line 703
    .local v2, "bufferSize":I
    iget v7, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferSize:I

    if-gt v2, v7, :cond_5

    .line 708
    iget-object v7, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-virtual {v7, p0}, Landroid/hardware/Camera;->setPreviewCallbackWithBuffer(Landroid/hardware/Camera$PreviewCallback;)V

    move v7, v8

    .line 709
    goto :goto_0

    .line 656
    .end local v0    # "bitsPerPixel":I
    .end local v2    # "bufferSize":I
    :cond_2
    :try_start_2
    iget v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideWidth:I

    goto :goto_1

    .line 657
    :cond_3
    iget v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideHeight:I

    goto :goto_2

    .line 659
    :cond_4
    iget v1, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideFormatAndroid:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    .line 662
    :catch_0
    move-exception v4

    .line 666
    .local v4, "e":Ljava/lang/Exception;
    goto :goto_0

    .line 679
    .end local v4    # "e":Ljava/lang/Exception;
    .restart local v0    # "bitsPerPixel":I
    :catch_1
    move-exception v4

    .line 683
    .restart local v4    # "e":Ljava/lang/Exception;
    invoke-virtual {p0, v1}, Lcom/qualcomm/ar/pl/CameraPreview;->getBitsPerPixel(I)I

    move-result v0

    .line 684
    if-nez v0, :cond_1

    goto :goto_0

    .line 715
    .end local v4    # "e":Ljava/lang/Exception;
    .restart local v2    # "bufferSize":I
    :cond_5
    new-array v7, v11, [[B

    iput-object v7, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->buffer:[[B

    .line 716
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_4
    if-ge v5, v11, :cond_7

    .line 718
    iget-object v7, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->buffer:[[B

    new-array v9, v2, [B

    aput-object v9, v7, v5

    .line 721
    if-ge v5, v11, :cond_6

    .line 723
    iget-object v7, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    iget-object v9, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->buffer:[[B

    aget-object v9, v9, v5

    invoke-virtual {v7, v9}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 716
    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 726
    :cond_7
    iput v2, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferSize:I

    .line 729
    iget-object v7, p1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-virtual {v7, p0}, Landroid/hardware/Camera;->setPreviewCallbackWithBuffer(Landroid/hardware/Camera$PreviewCallback;)V

    .line 732
    invoke-static {}, Ljava/lang/System;->gc()V

    move v7, v8

    .line 735
    goto/16 :goto_0
.end method

.method private translateImageFormat(IZ)I
    .locals 4
    .param p1, "fromValue"    # I
    .param p2, "conversionMode"    # Z

    .prologue
    .line 775
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    sget-object v2, Lcom/qualcomm/ar/pl/CameraPreview;->CAMERA_IMAGE_FORMAT_CONVERSIONTABLE:[I

    array-length v2, v2

    div-int/lit8 v2, v2, 0x2

    if-ge v1, v2, :cond_3

    .line 777
    sget-boolean v2, Lcom/qualcomm/ar/pl/CameraPreview;->CONVERT_FORMAT_TO_PL:Z

    if-ne p2, v2, :cond_0

    sget-object v2, Lcom/qualcomm/ar/pl/CameraPreview;->CAMERA_IMAGE_FORMAT_CONVERSIONTABLE:[I

    mul-int/lit8 v3, v1, 0x2

    aget v0, v2, v3

    .line 781
    .local v0, "compareValue":I
    :goto_1
    if-ne p1, v0, :cond_2

    .line 783
    sget-boolean v2, Lcom/qualcomm/ar/pl/CameraPreview;->CONVERT_FORMAT_TO_PL:Z

    if-ne p2, v2, :cond_1

    sget-object v2, Lcom/qualcomm/ar/pl/CameraPreview;->CAMERA_IMAGE_FORMAT_CONVERSIONTABLE:[I

    mul-int/lit8 v3, v1, 0x2

    add-int/lit8 v3, v3, 0x1

    aget v2, v2, v3

    .line 789
    .end local v0    # "compareValue":I
    :goto_2
    return v2

    .line 777
    :cond_0
    sget-object v2, Lcom/qualcomm/ar/pl/CameraPreview;->CAMERA_IMAGE_FORMAT_CONVERSIONTABLE:[I

    mul-int/lit8 v3, v1, 0x2

    add-int/lit8 v3, v3, 0x1

    aget v0, v2, v3

    goto :goto_1

    .line 783
    .restart local v0    # "compareValue":I
    :cond_1
    sget-object v2, Lcom/qualcomm/ar/pl/CameraPreview;->CAMERA_IMAGE_FORMAT_CONVERSIONTABLE:[I

    mul-int/lit8 v3, v1, 0x2

    aget v2, v2, v3

    goto :goto_2

    .line 775
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 789
    .end local v0    # "compareValue":I
    :cond_3
    sget-boolean v2, Lcom/qualcomm/ar/pl/CameraPreview;->CONVERT_FORMAT_TO_PL:Z

    if-ne p2, v2, :cond_4

    const v2, 0x10001100

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    goto :goto_2
.end method


# virtual methods
.method public close(I)Z
    .locals 5
    .param p1, "cameraCacheInfoIndex"    # I

    .prologue
    const/4 v2, 0x0

    .line 1251
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v0

    .line 1254
    .local v0, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-nez v0, :cond_0

    .line 1256
    const/4 v2, 0x4

    invoke-static {v2}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1258
    const/4 v1, 0x0

    .line 1287
    :goto_0
    return v1

    .line 1262
    :cond_0
    iget-object v3, p0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfoIndexCache:Ljava/util/HashMap;

    iget-object v4, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1265
    const/4 v1, 0x0

    .line 1268
    .local v1, "result":Z
    :try_start_0
    iget-object v3, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-virtual {v3}, Landroid/hardware/Camera;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1269
    const/4 v1, 0x1

    .line 1277
    :goto_1
    iput-object v2, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    .line 1278
    check-cast v2, [[B

    iput-object v2, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->buffer:[[B

    .line 1281
    const v2, 0x10002001

    iput v2, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->status:I

    .line 1284
    invoke-static {}, Ljava/lang/System;->gc()V

    goto :goto_0

    .line 1271
    :catch_0
    move-exception v3

    goto :goto_1
.end method

.method getBitsPerPixel(I)I
    .locals 2
    .param p1, "imgFormat"    # I

    .prologue
    const/16 v0, 0x10

    const/16 v1, 0xc

    .line 795
    sparse-switch p1, :sswitch_data_0

    .line 801
    const/4 v0, 0x0

    :goto_0
    :sswitch_0
    return v0

    :sswitch_1
    move v0, v1

    .line 799
    goto :goto_0

    :sswitch_2
    move v0, v1

    .line 800
    goto :goto_0

    .line 795
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_0
        0x10 -> :sswitch_0
        0x11 -> :sswitch_1
        0x32315659 -> :sswitch_2
    .end sparse-switch
.end method

.method public getCameraCapabilities(I)[I
    .locals 25
    .param p1, "cameraCacheInfoIndex"    # I

    .prologue
    .line 1296
    invoke-direct/range {p0 .. p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v6

    .line 1299
    .local v6, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-nez v6, :cond_0

    .line 1301
    const/16 v22, 0x4

    invoke-static/range {v22 .. v22}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1303
    const/16 v22, 0x0

    .line 1435
    :goto_0
    return-object v22

    .line 1309
    :cond_0
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    if-eqz v22, :cond_1

    .line 1311
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    goto :goto_0

    .line 1315
    :cond_1
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v22, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    invoke-direct {v0, v1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraParameters(Landroid/hardware/Camera;)Landroid/hardware/Camera$Parameters;

    move-result-object v3

    .line 1318
    .local v3, "cameraParams":Landroid/hardware/Camera$Parameters;
    if-nez v3, :cond_2

    .line 1320
    const/16 v22, 0x6

    invoke-static/range {v22 .. v22}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1322
    const/16 v22, 0x0

    goto :goto_0

    .line 1327
    :cond_2
    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object v21

    .line 1328
    .local v21, "supportedImageSizes":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Camera$Size;>;"
    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFrameRates()Ljava/util/List;

    move-result-object v19

    .line 1329
    .local v19, "supportedFrameRates":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewFormats()Ljava/util/List;

    move-result-object v20

    .line 1330
    .local v20, "supportedImageFormats":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->getSupportedFlashModes()Ljava/util/List;

    move-result-object v17

    .line 1331
    .local v17, "supportedFlashModes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v18

    .line 1333
    .local v18, "supportedFocusModes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v21, :cond_8

    invoke-interface/range {v21 .. v21}, Ljava/util/List;->size()I

    move-result v15

    .line 1334
    .local v15, "numSupportedImageSizes":I
    :goto_1
    if-eqz v19, :cond_9

    invoke-interface/range {v19 .. v19}, Ljava/util/List;->size()I

    move-result v13

    .line 1335
    .local v13, "numSupportedFrameRates":I
    :goto_2
    if-eqz v20, :cond_a

    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v14

    .line 1338
    .local v14, "numSupportedImageFormats":I
    :goto_3
    mul-int/lit8 v22, v15, 0x2

    add-int/lit8 v22, v22, 0x6

    add-int v22, v22, v13

    add-int v4, v22, v14

    .line 1343
    .local v4, "capsArraySize":I
    new-array v0, v4, [I

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    iput-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    .line 1348
    const/4 v5, 0x0

    .line 1349
    .local v5, "capsIndex":I
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    const/high16 v23, 0x20000000

    aput v23, v22, v5

    .line 1350
    const v23, 0x20000001

    if-eqz v17, :cond_c

    const-string v22, "torch"

    move-object/from16 v0, v17

    move-object/from16 v1, v22

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v22

    if-nez v22, :cond_3

    const-string v22, "on"

    move-object/from16 v0, v17

    move-object/from16 v1, v22

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_b

    :cond_3
    const/16 v22, 0x1

    :goto_4
    move-object/from16 v0, p0

    move/from16 v1, v23

    move/from16 v2, v22

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1351
    const v22, 0x20000002

    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1352
    const v22, 0x20000004

    const/16 v23, 0x8

    invoke-static/range {v23 .. v23}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1353
    const v22, 0x20000010

    const/16 v23, 0xe

    invoke-static/range {v23 .. v23}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1354
    const v22, 0x20000100

    const/16 v23, 0x8

    invoke-static/range {v23 .. v23}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1355
    const v22, 0x20000200

    const/16 v23, 0x8

    invoke-static/range {v23 .. v23}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1356
    const v23, 0x20002000

    const/16 v22, 0x8

    invoke-static/range {v22 .. v22}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v22

    if-eqz v22, :cond_d

    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->isZoomSupported()Z

    move-result v22

    if-eqz v22, :cond_d

    const/16 v22, 0x1

    :goto_5
    move-object/from16 v0, p0

    move/from16 v1, v23

    move/from16 v2, v22

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1357
    const v23, 0x20004000

    const/16 v22, 0x8

    invoke-static/range {v22 .. v22}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v22

    if-eqz v22, :cond_e

    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->isZoomSupported()Z

    move-result v22

    if-eqz v22, :cond_e

    const/16 v22, 0x1

    :goto_6
    move-object/from16 v0, p0

    move/from16 v1, v23

    move/from16 v2, v22

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1358
    const/high16 v22, 0x20800000

    const/16 v23, 0xf

    invoke-static/range {v23 .. v23}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1361
    const/4 v5, 0x1

    .line 1362
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    const/high16 v23, 0x20000000

    aput v23, v22, v5

    .line 1363
    const v23, 0x20000001

    if-eqz v17, :cond_10

    const-string v22, "torch"

    move-object/from16 v0, v17

    move-object/from16 v1, v22

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v22

    if-nez v22, :cond_4

    const-string v22, "on"

    move-object/from16 v0, v17

    move-object/from16 v1, v22

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_f

    :cond_4
    const/16 v22, 0x1

    :goto_7
    move-object/from16 v0, p0

    move/from16 v1, v23

    move/from16 v2, v22

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1364
    const v22, 0x20000002

    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1365
    const v22, 0x20000010

    const/16 v23, 0xe

    invoke-static/range {v23 .. v23}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1366
    const v22, 0x20000100

    const/16 v23, 0x8

    invoke-static/range {v23 .. v23}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1367
    const v23, 0x20002000

    const/16 v22, 0x8

    invoke-static/range {v22 .. v22}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v22

    if-eqz v22, :cond_11

    invoke-virtual {v3}, Landroid/hardware/Camera$Parameters;->isZoomSupported()Z

    move-result v22

    if-eqz v22, :cond_11

    const/16 v22, 0x1

    :goto_8
    move-object/from16 v0, p0

    move/from16 v1, v23

    move/from16 v2, v22

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1368
    const/high16 v22, 0x20800000

    const/16 v23, 0xf

    invoke-static/range {v23 .. v23}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1371
    const/4 v5, 0x2

    .line 1372
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    const/high16 v23, 0x30000000

    aput v23, v22, v5

    .line 1373
    if-eqz v17, :cond_6

    const-string v22, "torch"

    move-object/from16 v0, v17

    move-object/from16 v1, v22

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v22

    if-nez v22, :cond_5

    const-string v22, "on"

    move-object/from16 v0, v17

    move-object/from16 v1, v22

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_6

    .line 1375
    :cond_5
    const v22, 0x30000001

    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1376
    const v22, 0x30000002

    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1378
    :cond_6
    if-eqz v18, :cond_7

    .line 1380
    const v22, 0x30000010

    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1381
    const v22, 0x30000020

    const-string v23, "auto"

    move-object/from16 v0, v18

    move-object/from16 v1, v23

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1382
    const v22, 0x30000040

    const-string v23, "continuous-video"

    move-object/from16 v0, v18

    move-object/from16 v1, v23

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1383
    const v22, 0x30000080

    const-string v23, "macro"

    move-object/from16 v0, v18

    move-object/from16 v1, v23

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1384
    const v22, 0x30000100

    const-string v23, "infinity"

    move-object/from16 v0, v18

    move-object/from16 v1, v23

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1385
    const v22, 0x30000200

    const-string v23, "fixed"

    move-object/from16 v0, v18

    move-object/from16 v1, v23

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v23

    move-object/from16 v0, p0

    move/from16 v1, v22

    move/from16 v2, v23

    invoke-direct {v0, v6, v5, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCapsBit(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;IIZ)V

    .line 1389
    :cond_7
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    const/16 v23, 0x3

    aput v15, v22, v23

    .line 1390
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    const/16 v23, 0x4

    aput v13, v22, v23

    .line 1391
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    const/16 v23, 0x5

    aput v14, v22, v23

    .line 1394
    const/4 v9, 0x6

    .line 1397
    .local v9, "indexOffset":I
    if-lez v15, :cond_12

    .line 1399
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v12

    .line 1400
    .local v12, "iterSizes":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Landroid/hardware/Camera$Size;>;"
    :goto_9
    invoke-interface {v12}, Ljava/util/ListIterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_12

    .line 1402
    invoke-interface {v12}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroid/hardware/Camera$Size;

    .line 1403
    .local v16, "size":Landroid/hardware/Camera$Size;
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    move-object/from16 v0, v16

    iget v0, v0, Landroid/hardware/Camera$Size;->width:I

    move/from16 v23, v0

    aput v23, v22, v9

    .line 1404
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    add-int/lit8 v23, v9, 0x1

    move-object/from16 v0, v16

    iget v0, v0, Landroid/hardware/Camera$Size;->height:I

    move/from16 v24, v0

    aput v24, v22, v23

    .line 1405
    add-int/lit8 v9, v9, 0x2

    .line 1406
    goto :goto_9

    .line 1333
    .end local v4    # "capsArraySize":I
    .end local v5    # "capsIndex":I
    .end local v9    # "indexOffset":I
    .end local v12    # "iterSizes":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Landroid/hardware/Camera$Size;>;"
    .end local v13    # "numSupportedFrameRates":I
    .end local v14    # "numSupportedImageFormats":I
    .end local v15    # "numSupportedImageSizes":I
    .end local v16    # "size":Landroid/hardware/Camera$Size;
    :cond_8
    const/4 v15, 0x0

    goto/16 :goto_1

    .line 1334
    .restart local v15    # "numSupportedImageSizes":I
    :cond_9
    const/4 v13, 0x0

    goto/16 :goto_2

    .line 1335
    .restart local v13    # "numSupportedFrameRates":I
    :cond_a
    const/4 v14, 0x0

    goto/16 :goto_3

    .line 1350
    .restart local v4    # "capsArraySize":I
    .restart local v5    # "capsIndex":I
    .restart local v14    # "numSupportedImageFormats":I
    :cond_b
    const/16 v22, 0x0

    goto/16 :goto_4

    :cond_c
    const/16 v22, 0x0

    goto/16 :goto_4

    .line 1356
    :cond_d
    const/16 v22, 0x0

    goto/16 :goto_5

    .line 1357
    :cond_e
    const/16 v22, 0x0

    goto/16 :goto_6

    .line 1363
    :cond_f
    const/16 v22, 0x0

    goto/16 :goto_7

    :cond_10
    const/16 v22, 0x0

    goto/16 :goto_7

    .line 1367
    :cond_11
    const/16 v22, 0x0

    goto/16 :goto_8

    .line 1410
    .restart local v9    # "indexOffset":I
    :cond_12
    if-lez v13, :cond_13

    .line 1412
    invoke-interface/range {v19 .. v19}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v11

    .line 1413
    .local v11, "iterFramerates":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Ljava/lang/Integer;>;"
    :goto_a
    invoke-interface {v11}, Ljava/util/ListIterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_13

    .line 1415
    invoke-interface {v11}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Integer;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 1416
    .local v8, "framerate":I
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    aput v8, v22, v9

    .line 1417
    add-int/lit8 v9, v9, 0x1

    .line 1418
    goto :goto_a

    .line 1422
    .end local v8    # "framerate":I
    .end local v11    # "iterFramerates":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Ljava/lang/Integer;>;"
    :cond_13
    if-lez v14, :cond_14

    .line 1424
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v10

    .line 1425
    .local v10, "iterFormats":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Ljava/lang/Integer;>;"
    :goto_b
    invoke-interface {v10}, Ljava/util/ListIterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_14

    .line 1427
    invoke-interface {v10}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Integer;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 1428
    .local v7, "format":I
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    const/16 v23, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v23

    invoke-direct {v0, v7, v1}, Lcom/qualcomm/ar/pl/CameraPreview;->translateImageFormat(IZ)I

    move-result v23

    aput v23, v22, v9

    .line 1429
    add-int/lit8 v9, v9, 0x1

    .line 1430
    goto :goto_b

    .line 1435
    .end local v7    # "format":I
    .end local v10    # "iterFormats":Ljava/util/ListIterator;, "Ljava/util/ListIterator<Ljava/lang/Integer;>;"
    :cond_14
    iget-object v0, v6, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    move-object/from16 v22, v0

    goto/16 :goto_0
.end method

.method public getCaptureInfo(I)[I
    .locals 11
    .param p1, "cameraCacheInfoIndex"    # I

    .prologue
    const/4 v10, 0x6

    const/4 v7, 0x4

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 1501
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v2

    .line 1504
    .local v2, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-nez v2, :cond_0

    .line 1506
    invoke-static {v7}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    move-object v1, v4

    .line 1541
    :goto_0
    return-object v1

    .line 1512
    :cond_0
    iget-object v7, v2, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-direct {p0, v7}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraParameters(Landroid/hardware/Camera;)Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 1515
    .local v0, "cameraParams":Landroid/hardware/Camera$Parameters;
    if-nez v0, :cond_1

    .line 1517
    invoke-static {v10}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    move-object v1, v4

    .line 1519
    goto :goto_0

    .line 1523
    :cond_1
    const/4 v1, 0x0

    .line 1526
    .local v1, "captureInfo":[I
    const/4 v7, 0x5

    :try_start_0
    new-array v1, v7, [I

    .line 1527
    const/4 v7, 0x0

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object v8

    iget v8, v8, Landroid/hardware/Camera$Size;->width:I

    aput v8, v1, v7

    .line 1528
    const/4 v7, 0x1

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getPreviewSize()Landroid/hardware/Camera$Size;

    move-result-object v8

    iget v8, v8, Landroid/hardware/Camera$Size;->height:I

    aput v8, v1, v7

    .line 1529
    const/4 v7, 0x2

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getPreviewFormat()I

    move-result v8

    sget-boolean v9, Lcom/qualcomm/ar/pl/CameraPreview;->CONVERT_FORMAT_TO_PL:Z

    invoke-direct {p0, v8, v9}, Lcom/qualcomm/ar/pl/CameraPreview;->translateImageFormat(IZ)I

    move-result v8

    aput v8, v1, v7

    .line 1530
    const/4 v7, 0x3

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getPreviewFrameRate()I

    move-result v8

    aput v8, v1, v7

    .line 1531
    const/4 v7, 0x4

    iget-object v8, v2, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surface:Lcom/qualcomm/ar/pl/CameraSurface;

    if-nez v8, :cond_2

    iget-object v8, v2, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v8, :cond_3

    :cond_2
    move v5, v6

    :cond_3
    aput v5, v1, v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1533
    :catch_0
    move-exception v3

    .line 1535
    .local v3, "e":Ljava/lang/Exception;
    invoke-static {v10}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    move-object v1, v4

    .line 1537
    goto :goto_0
.end method

.method public getDeviceID(I)I
    .locals 2
    .param p1, "cameraCacheInfoIndex"    # I

    .prologue
    .line 1015
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v0

    .line 1018
    .local v0, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-nez v0, :cond_0

    .line 1020
    const/4 v1, 0x4

    invoke-static {v1}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1022
    const/4 v1, -0x1

    .line 1026
    :goto_0
    return v1

    :cond_0
    iget v1, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->deviceID:I

    goto :goto_0
.end method

.method public getDirection(I)I
    .locals 6
    .param p1, "cameraID"    # I

    .prologue
    const v3, 0x10002011

    const/4 v5, 0x6

    const/4 v2, -0x1

    .line 965
    invoke-direct {p0}, Lcom/qualcomm/ar/pl/CameraPreview;->checkPermission()Z

    move-result v4

    if-nez v4, :cond_0

    .line 967
    invoke-static {v5}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1005
    :goto_0
    return v2

    .line 972
    :cond_0
    const/16 v4, 0x9

    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 974
    new-instance v0, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v0}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 977
    .local v0, "cameraInfo":Landroid/hardware/Camera$CameraInfo;
    :try_start_0
    invoke-static {p1, v0}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 987
    iget v2, v0, Landroid/hardware/Camera$CameraInfo;->facing:I

    packed-switch v2, :pswitch_data_0

    .line 996
    const v2, 0x10002010

    goto :goto_0

    .line 979
    :catch_0
    move-exception v1

    .line 982
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {v5}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .end local v1    # "e":Ljava/lang/Exception;
    :pswitch_0
    move v2, v3

    .line 990
    goto :goto_0

    .line 993
    :pswitch_1
    const v2, 0x10002012

    goto :goto_0

    .end local v0    # "cameraInfo":Landroid/hardware/Camera$CameraInfo;
    :cond_1
    move v2, v3

    .line 1005
    goto :goto_0

    .line 987
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getNumberOfCameras()I
    .locals 6

    .prologue
    const/4 v5, 0x6

    const/4 v2, -0x1

    .line 877
    invoke-direct {p0}, Lcom/qualcomm/ar/pl/CameraPreview;->checkPermission()Z

    move-result v4

    if-nez v4, :cond_0

    .line 879
    invoke-static {v5}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 917
    :goto_0
    return v2

    .line 884
    :cond_0
    const/16 v4, 0x9

    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 888
    :try_start_0
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 889
    .local v2, "num":I
    goto :goto_0

    .line 891
    .end local v2    # "num":I
    :catch_0
    move-exception v1

    .line 893
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {v5}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 904
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_1
    const/4 v0, 0x0

    .line 907
    .local v0, "deviceHasCamera":Z
    :try_start_1
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 908
    .local v3, "pm":Landroid/content/pm/PackageManager;
    const-string v4, "android.hardware.camera"

    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-result v0

    .line 917
    if-eqz v0, :cond_2

    const/4 v4, 0x1

    :goto_1
    move v2, v4

    goto :goto_0

    .line 910
    .end local v3    # "pm":Landroid/content/pm/PackageManager;
    :catch_1
    move-exception v1

    .line 912
    .restart local v1    # "e":Ljava/lang/Exception;
    invoke-static {v5}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 917
    .end local v1    # "e":Ljava/lang/Exception;
    .restart local v3    # "pm":Landroid/content/pm/PackageManager;
    :cond_2
    const/4 v4, 0x0

    goto :goto_1
.end method

.method public getOrientation(I)I
    .locals 5
    .param p1, "cameraID"    # I

    .prologue
    const/4 v4, 0x6

    const/4 v2, -0x1

    .line 926
    invoke-direct {p0}, Lcom/qualcomm/ar/pl/CameraPreview;->checkPermission()Z

    move-result v3

    if-nez v3, :cond_0

    .line 928
    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 956
    :goto_0
    return v2

    .line 933
    :cond_0
    const/16 v3, 0x9

    invoke-static {v3}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 935
    new-instance v0, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v0}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 938
    .local v0, "cameraInfo":Landroid/hardware/Camera$CameraInfo;
    :try_start_0
    invoke-static {p1, v0}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 949
    iget v2, v0, Landroid/hardware/Camera$CameraInfo;->orientation:I

    goto :goto_0

    .line 940
    :catch_0
    move-exception v1

    .line 943
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 955
    .end local v0    # "cameraInfo":Landroid/hardware/Camera$CameraInfo;
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_1
    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0
.end method

.method getStatus(I)I
    .locals 2
    .param p1, "cameraCacheInfoIndex"    # I

    .prologue
    .line 2447
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v0

    .line 2450
    .local v0, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-nez v0, :cond_0

    .line 2452
    const/4 v1, 0x4

    invoke-static {v1}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2454
    const v1, 0x10002000

    .line 2457
    :goto_0
    return v1

    :cond_0
    iget v1, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->status:I

    goto :goto_0
.end method

.method getTypedCameraParameter(II)Ljava/lang/Object;
    .locals 14
    .param p1, "cameraCacheInfoIndex"    # I
    .param p2, "type"    # I

    .prologue
    .line 2172
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v1

    .line 2175
    .local v1, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-eqz v1, :cond_0

    iget-object v12, v1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    if-nez v12, :cond_1

    .line 2177
    :cond_0
    const/4 v12, 0x4

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2179
    const/4 v10, 0x0

    .line 2437
    :goto_0
    return-object v10

    .line 2183
    :cond_1
    iget-object v12, v1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-direct {p0, v12}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraParameters(Landroid/hardware/Camera;)Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 2186
    .local v0, "cameraParams":Landroid/hardware/Camera$Parameters;
    if-nez v0, :cond_2

    .line 2188
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2190
    const/4 v10, 0x0

    goto :goto_0

    .line 2195
    :cond_2
    sparse-switch p2, :sswitch_data_0

    .line 2430
    const/4 v10, 0x0

    goto :goto_0

    .line 2198
    :sswitch_0
    :try_start_0
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getFlashMode()Ljava/lang/String;

    move-result-object v4

    .line 2199
    .local v4, "flashMode":Ljava/lang/String;
    const-string v12, "torch"

    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3

    const-string v12, "on"

    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 2201
    :cond_3
    const v12, 0x30000002

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_0

    .line 2203
    :cond_4
    const-string v12, "off"

    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 2205
    const v12, 0x30000001

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_0

    .line 2208
    :cond_5
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2210
    const/4 v10, 0x0

    goto :goto_0

    .line 2213
    .end local v4    # "flashMode":Ljava/lang/String;
    :sswitch_1
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getFocusMode()Ljava/lang/String;

    move-result-object v8

    .line 2214
    .local v8, "focusMode":Ljava/lang/String;
    const-string v12, "auto"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    .line 2216
    iget-boolean v12, v1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->isAutoFocusing:Z

    if-eqz v12, :cond_6

    const v12, 0x30000020

    :goto_1
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_0

    :cond_6
    const v12, 0x30000010

    goto :goto_1

    .line 2218
    :cond_7
    const-string v12, "continuous-video"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8

    .line 2220
    const v12, 0x30000040

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_0

    .line 2222
    :cond_8
    const-string v12, "infinity"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_9

    .line 2224
    const v12, 0x30000100

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto/16 :goto_0

    .line 2226
    :cond_9
    const-string v12, "macro"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 2228
    const v12, 0x30000080

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto/16 :goto_0

    .line 2230
    :cond_a
    const-string v12, "fixed"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_b

    .line 2232
    const v12, 0x30000200

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto/16 :goto_0

    .line 2235
    :cond_b
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2237
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2240
    .end local v8    # "focusMode":Ljava/lang/String;
    :sswitch_2
    const/16 v12, 0x8

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v12

    if-eqz v12, :cond_c

    .line 2243
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getFocalLength()F

    move-result v12

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    goto/16 :goto_0

    .line 2247
    :cond_c
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2249
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2253
    :sswitch_3
    const/16 v12, 0x9

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v12

    if-eqz v12, :cond_d

    .line 2257
    const/4 v12, 0x3

    new-array v7, v12, [F

    .line 2258
    .local v7, "focusDistances":[F
    invoke-virtual {v0, v7}, Landroid/hardware/Camera$Parameters;->getFocusDistances([F)V

    .line 2261
    const/4 v12, 0x2

    new-array v10, v12, [F

    .line 2262
    .local v10, "focusValueRange":[F
    const/4 v12, 0x0

    const/4 v13, 0x0

    aget v13, v7, v13

    aput v13, v10, v12

    .line 2263
    const/4 v12, 0x1

    const/4 v13, 0x2

    aget v13, v7, v13

    aput v13, v10, v12
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 2433
    .end local v7    # "focusDistances":[F
    .end local v10    # "focusValueRange":[F
    :catch_0
    move-exception v2

    .line 2435
    .local v2, "e":Ljava/lang/Exception;
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2437
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2269
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_d
    const/4 v12, 0x6

    :try_start_1
    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2271
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2275
    :sswitch_4
    const/16 v12, 0xe

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v12

    if-eqz v12, :cond_e

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getMaxNumFocusAreas()I

    move-result v12

    if-lez v12, :cond_e

    .line 2278
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getFocusAreas()Ljava/util/List;

    move-result-object v6

    .line 2279
    .local v6, "focusAreas":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Camera$Area;>;"
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v12

    if-lez v12, :cond_e

    .line 2282
    const/4 v12, 0x0

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/Camera$Area;

    .line 2284
    .local v5, "focusArea":Landroid/hardware/Camera$Area;
    const/4 v12, 0x5

    new-array v9, v12, [F

    .line 2285
    .local v9, "focusRegion":[F
    const/4 v12, 0x0

    iget-object v13, v5, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    iget v13, v13, Landroid/graphics/Rect;->left:I

    int-to-float v13, v13

    aput v13, v9, v12

    .line 2286
    const/4 v12, 0x1

    iget-object v13, v5, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    iget v13, v13, Landroid/graphics/Rect;->top:I

    int-to-float v13, v13

    aput v13, v9, v12

    .line 2287
    const/4 v12, 0x2

    iget-object v13, v5, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    iget v13, v13, Landroid/graphics/Rect;->right:I

    int-to-float v13, v13

    aput v13, v9, v12

    .line 2288
    const/4 v12, 0x3

    iget-object v13, v5, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    iget v13, v13, Landroid/graphics/Rect;->bottom:I

    int-to-float v13, v13

    aput v13, v9, v12

    .line 2289
    const/4 v12, 0x4

    iget v13, v5, Landroid/hardware/Camera$Area;->weight:I

    int-to-float v13, v13

    aput v13, v9, v12

    move-object v10, v9

    .line 2291
    goto/16 :goto_0

    .line 2294
    .end local v5    # "focusArea":Landroid/hardware/Camera$Area;
    .end local v6    # "focusAreas":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Camera$Area;>;"
    .end local v9    # "focusRegion":[F
    :cond_e
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2296
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2299
    :sswitch_5
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2301
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2304
    :sswitch_6
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2306
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2309
    :sswitch_7
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2311
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2314
    :sswitch_8
    const/16 v12, 0x8

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v12

    if-eqz v12, :cond_f

    .line 2316
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getExposureCompensation()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto/16 :goto_0

    .line 2320
    :cond_f
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2322
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2326
    :sswitch_9
    const/16 v12, 0x8

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v12

    if-eqz v12, :cond_10

    .line 2329
    const/4 v12, 0x2

    new-array v3, v12, [I

    .line 2330
    .local v3, "exposureCompRange":[I
    const/4 v12, 0x0

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getMinExposureCompensation()I

    move-result v13

    aput v13, v3, v12

    .line 2331
    const/4 v12, 0x1

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getMaxExposureCompensation()I

    move-result v13

    aput v13, v3, v12

    move-object v10, v3

    .line 2333
    goto/16 :goto_0

    .line 2337
    .end local v3    # "exposureCompRange":[I
    :cond_10
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2339
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2343
    :sswitch_a
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2345
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2348
    :sswitch_b
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2350
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2353
    :sswitch_c
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2355
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2358
    :sswitch_d
    const/16 v12, 0x8

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v12

    if-eqz v12, :cond_11

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->isZoomSupported()Z

    move-result v12

    if-eqz v12, :cond_11

    .line 2362
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getZoom()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto/16 :goto_0

    .line 2366
    :cond_11
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2368
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2372
    :sswitch_e
    const/16 v12, 0x8

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v12

    if-eqz v12, :cond_12

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->isZoomSupported()Z

    move-result v12

    if-eqz v12, :cond_12

    .line 2375
    const/4 v12, 0x2

    new-array v11, v12, [I

    .line 2378
    .local v11, "zoomRange":[I
    const/4 v12, 0x0

    const/4 v13, 0x0

    aput v13, v11, v12

    .line 2381
    const/4 v12, 0x1

    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getMaxZoom()I

    move-result v13

    aput v13, v11, v12

    move-object v10, v11

    .line 2383
    goto/16 :goto_0

    .line 2387
    .end local v11    # "zoomRange":[I
    :cond_12
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2389
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2393
    :sswitch_f
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2395
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2398
    :sswitch_10
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2400
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2403
    :sswitch_11
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2405
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2408
    :sswitch_12
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2410
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2413
    :sswitch_13
    const/4 v12, 0x6

    invoke-static {v12}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2415
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 2422
    :sswitch_14
    invoke-virtual {v0}, Landroid/hardware/Camera$Parameters;->getVideoStabilization()Z

    move-result v12

    if-eqz v12, :cond_13

    .line 2423
    const/4 v12, 0x1

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    goto/16 :goto_0

    .line 2425
    :cond_13
    const/4 v12, 0x0

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v10

    goto/16 :goto_0

    .line 2195
    :sswitch_data_0
    .sparse-switch
        0x20000001 -> :sswitch_0
        0x20000002 -> :sswitch_1
        0x20000004 -> :sswitch_2
        0x20000008 -> :sswitch_3
        0x20000010 -> :sswitch_4
        0x20000020 -> :sswitch_5
        0x20000040 -> :sswitch_6
        0x20000080 -> :sswitch_7
        0x20000100 -> :sswitch_8
        0x20000200 -> :sswitch_9
        0x20000400 -> :sswitch_a
        0x20000800 -> :sswitch_b
        0x20001000 -> :sswitch_c
        0x20002000 -> :sswitch_d
        0x20004000 -> :sswitch_e
        0x20008000 -> :sswitch_f
        0x20010000 -> :sswitch_10
        0x20020000 -> :sswitch_11
        0x20040000 -> :sswitch_12
        0x20080000 -> :sswitch_13
        0x20800000 -> :sswitch_14
    .end sparse-switch
.end method

.method public init()Z
    .locals 1

    .prologue
    .line 855
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfo:Ljava/util/Vector;

    .line 858
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfoIndexCache:Ljava/util/HashMap;

    .line 860
    const/4 v0, 0x1

    return v0
.end method

.method public onPreviewFrame([BLandroid/hardware/Camera;)V
    .locals 10
    .param p1, "capturedBuffer"    # [B
    .param p2, "camera"    # Landroid/hardware/Camera;

    .prologue
    .line 808
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    .line 813
    .local v6, "frameTimeStamp":J
    iget-object v0, p0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfoIndexCache:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    .line 814
    .local v9, "intObj":Ljava/lang/Object;
    if-nez v9, :cond_1

    .line 839
    .end local v9    # "intObj":Ljava/lang/Object;
    :cond_0
    :goto_0
    return-void

    .line 820
    .restart local v9    # "intObj":Ljava/lang/Object;
    :cond_1
    check-cast v9, Ljava/lang/Integer;

    .end local v9    # "intObj":Ljava/lang/Object;
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 823
    .local v1, "cameraCacheInfoIndex":I
    invoke-direct {p0, v1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v8

    .line 826
    .local v8, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-eqz v8, :cond_0

    .line 835
    iget v2, v8, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferWidth:I

    iget v3, v8, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferHeight:I

    iget v4, v8, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferFormatPL:I

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v7}, Lcom/qualcomm/ar/pl/CameraPreview;->newFrameAvailable(IIII[BJ)V

    .line 838
    invoke-virtual {p2, p1}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    goto :goto_0
.end method

.method public open(IIILjava/lang/String;[I[I)I
    .locals 20
    .param p1, "camIndex"    # I
    .param p2, "type"    # I
    .param p3, "direction"    # I
    .param p4, "customData"    # Ljava/lang/String;
    .param p5, "captureInfo"    # [I
    .param p6, "overrideCaptureInfo"    # [I

    .prologue
    .line 1035
    invoke-direct/range {p0 .. p0}, Lcom/qualcomm/ar/pl/CameraPreview;->checkPermission()Z

    move-result v17

    if-nez v17, :cond_0

    .line 1037
    const/16 v17, 0x6

    invoke-static/range {v17 .. v17}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1039
    const/4 v4, -0x1

    .line 1242
    :goto_0
    return v4

    .line 1045
    :cond_0
    invoke-direct/range {p0 .. p3}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraDeviceIndex(III)I

    move-result v6

    .line 1046
    .local v6, "cameraDeviceIndex":I
    if-gez v6, :cond_1

    .line 1049
    const/4 v4, -0x1

    goto :goto_0

    .line 1053
    :cond_1
    const/4 v4, -0x1

    .line 1054
    .local v4, "cameraCacheInfoIndex":I
    const/4 v10, 0x0

    .line 1056
    .local v10, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfo:Ljava/util/Vector;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Ljava/util/Vector;->size()I

    move-result v5

    .line 1057
    .local v5, "cameraCacheInfoSize":I
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_1
    if-ge v12, v5, :cond_2

    .line 1059
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfo:Ljava/util/Vector;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v12}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v10

    .end local v10    # "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    check-cast v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    .line 1060
    .restart local v10    # "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    iget v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->deviceID:I

    move/from16 v17, v0

    move/from16 v0, v17

    if-ne v0, v6, :cond_6

    .line 1062
    move v4, v12

    .line 1068
    :cond_2
    if-gez v4, :cond_3

    .line 1070
    new-instance v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    .end local v10    # "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;-><init>(Lcom/qualcomm/ar/pl/CameraPreview;)V

    .line 1071
    .restart local v10    # "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    iput v6, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->deviceID:I

    .line 1072
    const/16 v17, 0x0

    move-object/from16 v0, v17

    iput-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    .line 1073
    const/16 v17, 0x0

    move-object/from16 v0, v17

    iput-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->surface:Lcom/qualcomm/ar/pl/CameraSurface;

    .line 1074
    const/16 v17, 0x0

    check-cast v17, [[B

    move-object/from16 v0, v17

    iput-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->buffer:[[B

    .line 1075
    const/16 v17, 0x0

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideWidth:I

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestWidth:I

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferWidth:I

    .line 1076
    const/16 v17, 0x0

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideHeight:I

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestHeight:I

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferHeight:I

    .line 1077
    const v17, 0x10001100

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferFormatPL:I

    .line 1078
    const/16 v17, 0x0

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->overrideFormatAndroid:I

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->requestFormatAndroid:I

    .line 1079
    const/16 v17, 0x0

    move-object/from16 v0, v17

    iput-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->caps:[I

    .line 1080
    const v17, 0x10002001

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->status:I

    .line 1081
    const/16 v17, 0x0

    move/from16 v0, v17

    iput-boolean v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->isAutoFocusing:Z

    .line 1088
    :cond_3
    const/16 v17, 0x0

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->bufferSize:I

    .line 1090
    const/4 v14, 0x0

    .line 1091
    .local v14, "resultCameraOpened":Z
    const/16 v7, 0xa

    .local v7, "cameraOpenRetryCount":I
    move v8, v7

    .line 1100
    .end local v7    # "cameraOpenRetryCount":I
    .local v8, "cameraOpenRetryCount":I
    :goto_2
    const/16 v17, 0x9

    :try_start_0
    invoke-static/range {v17 .. v17}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v17

    if-eqz v17, :cond_7

    .line 1102
    iget v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->deviceID:I

    move/from16 v17, v0

    invoke-static/range {v17 .. v17}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v17

    move-object/from16 v0, v17

    iput-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    .line 1118
    :cond_4
    :goto_3
    iget-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v17, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v17, :cond_8

    const/4 v14, 0x1

    .line 1126
    :goto_4
    if-nez v14, :cond_5

    .line 1132
    if-lez v8, :cond_5

    .line 1134
    :try_start_1
    monitor-enter p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1136
    const-wide/16 v18, 0xfa

    :try_start_2
    move-object/from16 v0, p0

    move-wide/from16 v1, v18

    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V

    .line 1137
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1146
    :cond_5
    :goto_5
    if-nez v14, :cond_16

    add-int/lit8 v7, v8, -0x1

    .end local v8    # "cameraOpenRetryCount":I
    .restart local v7    # "cameraOpenRetryCount":I
    if-gtz v8, :cond_15

    .line 1149
    :goto_6
    iget-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v17, v0

    if-nez v17, :cond_9

    .line 1152
    const/16 v17, 0x6

    invoke-static/range {v17 .. v17}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1154
    const/4 v4, -0x1

    goto/16 :goto_0

    .line 1057
    .end local v7    # "cameraOpenRetryCount":I
    .end local v14    # "resultCameraOpened":Z
    :cond_6
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_1

    .line 1106
    .restart local v8    # "cameraOpenRetryCount":I
    .restart local v14    # "resultCameraOpened":Z
    :cond_7
    :try_start_3
    iget v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->deviceID:I

    move/from16 v17, v0

    if-nez v17, :cond_4

    .line 1109
    invoke-static {}, Landroid/hardware/Camera;->open()Landroid/hardware/Camera;

    move-result-object v17

    move-object/from16 v0, v17

    iput-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_3

    .line 1120
    :catch_0
    move-exception v17

    goto :goto_4

    .line 1118
    :cond_8
    const/4 v14, 0x0

    goto :goto_4

    .line 1137
    :catchall_0
    move-exception v17

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v17
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 1140
    :catch_1
    move-exception v17

    goto :goto_5

    .line 1158
    .end local v8    # "cameraOpenRetryCount":I
    .restart local v7    # "cameraOpenRetryCount":I
    :cond_9
    if-eqz p5, :cond_a

    move-object/from16 v0, p5

    array-length v0, v0

    move/from16 v17, v0

    if-gtz v17, :cond_b

    :cond_a
    if-eqz p6, :cond_d

    move-object/from16 v0, p6

    array-length v0, v0

    move/from16 v17, v0

    if-lez v17, :cond_d

    :cond_b
    const/4 v15, 0x1

    .line 1159
    .local v15, "setCaptureInfo":Z
    :goto_7
    if-eqz p4, :cond_e

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v17

    if-lez v17, :cond_e

    const/16 v16, 0x1

    .line 1162
    .local v16, "setCustomData":Z
    :goto_8
    if-nez v15, :cond_c

    if-eqz v16, :cond_13

    .line 1165
    :cond_c
    iget-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-direct {v0, v1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraParameters(Landroid/hardware/Camera;)Landroid/hardware/Camera$Parameters;

    move-result-object v9

    .line 1168
    .local v9, "cameraParams":Landroid/hardware/Camera$Parameters;
    if-nez v9, :cond_f

    .line 1170
    const/16 v17, 0x6

    invoke-static/range {v17 .. v17}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1172
    const/4 v4, -0x1

    goto/16 :goto_0

    .line 1158
    .end local v9    # "cameraParams":Landroid/hardware/Camera$Parameters;
    .end local v15    # "setCaptureInfo":Z
    .end local v16    # "setCustomData":Z
    :cond_d
    const/4 v15, 0x0

    goto :goto_7

    .line 1159
    .restart local v15    # "setCaptureInfo":Z
    :cond_e
    const/16 v16, 0x0

    goto :goto_8

    .line 1176
    .restart local v9    # "cameraParams":Landroid/hardware/Camera$Parameters;
    .restart local v16    # "setCustomData":Z
    :cond_f
    if-eqz v15, :cond_11

    .line 1178
    if-eqz p5, :cond_10

    move-object/from16 v0, p5

    array-length v0, v0

    move/from16 v17, v0

    const/16 v18, 0x5

    move/from16 v0, v17

    move/from16 v1, v18

    if-eq v0, v1, :cond_10

    .line 1180
    const/16 v17, 0x2

    invoke-static/range {v17 .. v17}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1182
    const/4 v4, -0x1

    goto/16 :goto_0

    .line 1186
    :cond_10
    move-object/from16 v0, p0

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    invoke-direct {v0, v10, v9, v1, v2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCaptureParams(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;Landroid/hardware/Camera$Parameters;[I[I)Z

    move-result v13

    .line 1187
    .local v13, "result":Z
    if-nez v13, :cond_11

    .line 1189
    const/16 v17, 0x6

    invoke-static/range {v17 .. v17}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1191
    const/4 v4, -0x1

    goto/16 :goto_0

    .line 1196
    .end local v13    # "result":Z
    :cond_11
    if-eqz v16, :cond_12

    .line 1199
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-direct {v0, v9, v1}, Lcom/qualcomm/ar/pl/CameraPreview;->setCustomCameraParams(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)Z

    move-result v13

    .line 1200
    .restart local v13    # "result":Z
    if-nez v13, :cond_12

    .line 1202
    const/16 v17, 0x2

    invoke-static/range {v17 .. v17}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1204
    const/4 v4, -0x1

    goto/16 :goto_0

    .line 1211
    .end local v13    # "result":Z
    :cond_12
    :try_start_6
    iget-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v9}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    .line 1222
    .end local v9    # "cameraParams":Landroid/hardware/Camera$Parameters;
    :cond_13
    const v17, 0x10002002

    move/from16 v0, v17

    iput v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->status:I

    .line 1224
    if-gez v4, :cond_14

    .line 1230
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfo:Ljava/util/Vector;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v10}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1233
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfo:Ljava/util/Vector;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Ljava/util/Vector;->size()I

    move-result v17

    add-int/lit8 v4, v17, -0x1

    .line 1239
    :cond_14
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/qualcomm/ar/pl/CameraPreview;->cameraCacheInfoIndexCache:Ljava/util/HashMap;

    move-object/from16 v17, v0

    iget-object v0, v10, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v18, v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-virtual/range {v17 .. v19}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 1213
    .restart local v9    # "cameraParams":Landroid/hardware/Camera$Parameters;
    :catch_2
    move-exception v11

    .line 1215
    .local v11, "e":Ljava/lang/Exception;
    const/16 v17, 0x6

    invoke-static/range {v17 .. v17}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1217
    const/4 v4, -0x1

    goto/16 :goto_0

    .end local v9    # "cameraParams":Landroid/hardware/Camera$Parameters;
    .end local v11    # "e":Ljava/lang/Exception;
    .end local v15    # "setCaptureInfo":Z
    .end local v16    # "setCustomData":Z
    :cond_15
    move v8, v7

    .end local v7    # "cameraOpenRetryCount":I
    .restart local v8    # "cameraOpenRetryCount":I
    goto/16 :goto_2

    :cond_16
    move v7, v8

    .end local v8    # "cameraOpenRetryCount":I
    .restart local v7    # "cameraOpenRetryCount":I
    goto/16 :goto_6
.end method

.method public setBatchParameters(ILjava/lang/String;)Z
    .locals 4
    .param p1, "cameraCacheInfoIndex"    # I
    .param p2, "customData"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 1628
    if-nez p2, :cond_1

    .line 1662
    :cond_0
    :goto_0
    return v2

    .line 1635
    :cond_1
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v1

    .line 1638
    .local v1, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-eqz v1, :cond_2

    iget-object v3, v1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    if-nez v3, :cond_3

    .line 1640
    :cond_2
    const/4 v3, 0x4

    invoke-static {v3}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 1646
    :cond_3
    iget-object v3, v1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-direct {p0, v3}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraParameters(Landroid/hardware/Camera;)Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 1649
    .local v0, "cameraParams":Landroid/hardware/Camera$Parameters;
    if-nez v0, :cond_4

    .line 1651
    const/4 v3, 0x6

    invoke-static {v3}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 1656
    :cond_4
    invoke-direct {p0, v0, p2}, Lcom/qualcomm/ar/pl/CameraPreview;->setCustomCameraParams(Landroid/hardware/Camera$Parameters;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1661
    iget-object v2, v1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-virtual {v2, v0}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 1662
    const/4 v2, 0x1

    goto :goto_0
.end method

.method public setCaptureInfo(I[I[I)Z
    .locals 8
    .param p1, "cameraCacheInfoIndex"    # I
    .param p2, "captureInfo"    # [I
    .param p3, "overrideCaptureInfo"    # [I

    .prologue
    const/4 v7, 0x6

    const/4 v4, 0x0

    .line 1442
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v1

    .line 1445
    .local v1, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-nez v1, :cond_0

    .line 1447
    const/4 v5, 0x4

    invoke-static {v5}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1492
    :goto_0
    return v4

    .line 1452
    :cond_0
    array-length v5, p2

    const/4 v6, 0x5

    if-eq v5, v6, :cond_1

    .line 1454
    const/4 v5, 0x2

    invoke-static {v5}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 1460
    :cond_1
    iget-object v5, v1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-direct {p0, v5}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraParameters(Landroid/hardware/Camera;)Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 1463
    .local v0, "cameraParams":Landroid/hardware/Camera$Parameters;
    if-nez v0, :cond_2

    .line 1465
    invoke-static {v7}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 1471
    :cond_2
    invoke-direct {p0, v1, v0, p2, p3}, Lcom/qualcomm/ar/pl/CameraPreview;->setCameraCaptureParams(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;Landroid/hardware/Camera$Parameters;[I[I)Z

    move-result v3

    .line 1472
    .local v3, "result":Z
    if-nez v3, :cond_3

    .line 1474
    invoke-static {v7}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 1482
    :cond_3
    :try_start_0
    iget-object v5, v1, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-virtual {v5, v0}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1492
    const/4 v4, 0x1

    goto :goto_0

    .line 1484
    :catch_0
    move-exception v2

    .line 1486
    .local v2, "e":Ljava/lang/Exception;
    invoke-static {v7}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0
.end method

.method public setSurfaceManager(Lcom/qualcomm/ar/pl/SurfaceManager;)V
    .locals 0
    .param p1, "sm"    # Lcom/qualcomm/ar/pl/SurfaceManager;

    .prologue
    .line 868
    iput-object p1, p0, Lcom/qualcomm/ar/pl/CameraPreview;->surfaceManager:Lcom/qualcomm/ar/pl/SurfaceManager;

    .line 869
    return-void
.end method

.method setTypedCameraParameter(IILjava/lang/Object;)Z
    .locals 32
    .param p1, "cameraCacheInfoIndex"    # I
    .param p2, "type"    # I
    .param p3, "value"    # Ljava/lang/Object;

    .prologue
    .line 1670
    invoke-direct/range {p0 .. p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v5

    .line 1673
    .local v5, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-eqz v5, :cond_0

    iget-object v0, v5, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v24, v0

    if-nez v24, :cond_1

    .line 1675
    :cond_0
    const/16 v24, 0x4

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1677
    const/16 v24, 0x0

    .line 2163
    .end local p3    # "value":Ljava/lang/Object;
    :goto_0
    return v24

    .line 1681
    .restart local p3    # "value":Ljava/lang/Object;
    :cond_1
    iget-object v0, v5, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v24, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    invoke-direct {v0, v1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraParameters(Landroid/hardware/Camera;)Landroid/hardware/Camera$Parameters;

    move-result-object v4

    .line 1684
    .local v4, "cameraParams":Landroid/hardware/Camera$Parameters;
    if-nez v4, :cond_2

    .line 1686
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1688
    const/16 v24, 0x0

    goto :goto_0

    .line 1692
    :cond_2
    const/4 v6, 0x0

    .line 1696
    .local v6, "doPostSetAction":Z
    sparse-switch p2, :sswitch_data_0

    .line 2082
    const/16 v24, 0x0

    goto :goto_0

    .line 1699
    :sswitch_0
    :try_start_0
    check-cast p3, Ljava/lang/Number;

    .end local p3    # "value":Ljava/lang/Object;
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Number;->intValue()I

    move-result v24

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v15

    .line 1700
    .local v15, "isoValStr":Ljava/lang/String;
    const-string v24, "iso-values"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 1701
    .local v16, "supportedIsoValues":Ljava/lang/String;
    if-eqz v16, :cond_3

    .line 1703
    const-string v24, ","

    move-object/from16 v0, v16

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v17

    .line 1704
    .local v17, "supportedIsoValuesParts":[Ljava/lang/String;
    const/16 v22, 0x0

    .local v22, "x":I
    :goto_1
    move-object/from16 v0, v17

    array-length v0, v0

    move/from16 v24, v0

    move/from16 v0, v22

    move/from16 v1, v24

    if-ge v0, v1, :cond_3

    .line 1706
    aget-object v24, v17, v22

    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v24

    invoke-virtual {v15}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v25

    invoke-virtual/range {v24 .. v25}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v24

    if-eqz v24, :cond_6

    .line 1708
    aget-object v15, v17, v22

    .line 1713
    .end local v17    # "supportedIsoValuesParts":[Ljava/lang/String;
    .end local v22    # "x":I
    :cond_3
    const-string v24, "iso"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0, v15}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2095
    .end local v15    # "isoValStr":Ljava/lang/String;
    .end local v16    # "supportedIsoValues":Ljava/lang/String;
    :cond_4
    :goto_2
    :try_start_1
    iget-object v0, v5, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    invoke-virtual {v0, v4}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 2105
    if-eqz v6, :cond_5

    .line 2109
    packed-switch p2, :pswitch_data_0

    .line 2163
    :cond_5
    :goto_3
    const/16 v24, 0x1

    goto :goto_0

    .line 1704
    .restart local v15    # "isoValStr":Ljava/lang/String;
    .restart local v16    # "supportedIsoValues":Ljava/lang/String;
    .restart local v17    # "supportedIsoValuesParts":[Ljava/lang/String;
    .restart local v22    # "x":I
    :cond_6
    add-int/lit8 v22, v22, 0x1

    goto :goto_1

    .line 1717
    .end local v15    # "isoValStr":Ljava/lang/String;
    .end local v16    # "supportedIsoValues":Ljava/lang/String;
    .end local v17    # "supportedIsoValuesParts":[Ljava/lang/String;
    .end local v22    # "x":I
    .restart local p3    # "value":Ljava/lang/Object;
    :sswitch_1
    :try_start_2
    check-cast p3, Ljava/lang/Number;

    .end local p3    # "value":Ljava/lang/Object;
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Number;->intValue()I

    move-result v19

    .line 1719
    .local v19, "val":I
    const/16 v24, 0xe

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v24

    if-eqz v24, :cond_8

    .line 1722
    if-eqz v19, :cond_7

    const/16 v24, 0x1

    :goto_4
    move/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setRecordingHint(Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 2085
    .end local v19    # "val":I
    :catch_0
    move-exception v7

    .line 2087
    .local v7, "e":Ljava/lang/Exception;
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2089
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1722
    .end local v7    # "e":Ljava/lang/Exception;
    .restart local v19    # "val":I
    :cond_7
    const/16 v24, 0x0

    goto :goto_4

    .line 1726
    :cond_8
    :try_start_3
    const-string v25, "recording-hint"

    if-eqz v19, :cond_9

    const-string v24, "true"

    :goto_5
    move-object/from16 v0, v25

    move-object/from16 v1, v24

    invoke-virtual {v4, v0, v1}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_9
    const-string v24, "false"

    goto :goto_5

    .line 1733
    .end local v19    # "val":I
    .restart local p3    # "value":Ljava/lang/Object;
    :sswitch_2
    check-cast p3, Ljava/lang/Number;

    .end local p3    # "value":Ljava/lang/Object;
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Number;->intValue()I

    move-result v18

    .line 1735
    .local v18, "torchMode":I
    packed-switch v18, :pswitch_data_1

    .line 1761
    :pswitch_0
    const/16 v24, 0x3

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1763
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1739
    :pswitch_1
    invoke-virtual {v4}, Landroid/hardware/Camera$Parameters;->getSupportedFlashModes()Ljava/util/List;

    move-result-object v24

    const-string v25, "torch"

    invoke-interface/range {v24 .. v25}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_a

    .line 1741
    const-string v24, "torch"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    goto :goto_2

    .line 1746
    :cond_a
    const-string v24, "on"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    goto :goto_2

    .line 1752
    :pswitch_2
    const-string v24, "off"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    goto :goto_2

    .line 1756
    :pswitch_3
    const/16 v24, 0x3

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1758
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1772
    .end local v18    # "torchMode":I
    .restart local p3    # "value":Ljava/lang/Object;
    :sswitch_3
    iget-object v0, v5, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v24, v0

    invoke-virtual/range {v24 .. v24}, Landroid/hardware/Camera;->cancelAutoFocus()V

    .line 1774
    check-cast p3, Ljava/lang/Number;

    .end local p3    # "value":Ljava/lang/Object;
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 1775
    .local v12, "focusMode":I
    sparse-switch v12, :sswitch_data_1

    .line 1843
    const/16 v24, 0x3

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1845
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1778
    :sswitch_4
    invoke-virtual {v4}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v24

    const-string v25, "normal"

    invoke-interface/range {v24 .. v25}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_b

    .line 1780
    const-string v24, "normal"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1788
    :cond_b
    const-string v24, "auto"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    .line 1792
    const/4 v6, 0x1

    .line 1794
    goto/16 :goto_2

    .line 1797
    :sswitch_5
    const-string v24, "auto"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    .line 1801
    const/4 v6, 0x1

    .line 1802
    goto/16 :goto_2

    .line 1805
    :sswitch_6
    invoke-virtual {v4}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v24

    const-string v25, "continuous-video"

    invoke-interface/range {v24 .. v25}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_c

    .line 1807
    const-string v24, "continuous-video"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1812
    :cond_c
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1814
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1820
    :sswitch_7
    const-string v24, "macro"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1830
    :sswitch_8
    const-string v24, "infinity"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1839
    :sswitch_9
    const-string v24, "fixed"

    move-object/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1850
    .end local v12    # "focusMode":I
    .restart local p3    # "value":Ljava/lang/Object;
    :sswitch_a
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1852
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1856
    :sswitch_b
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1858
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1861
    :sswitch_c
    const/16 v24, 0xe

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v24

    if-eqz v24, :cond_10

    .line 1864
    check-cast p3, [F

    .end local p3    # "value":Ljava/lang/Object;
    move-object/from16 v0, p3

    check-cast v0, [F

    move-object v14, v0

    .line 1866
    .local v14, "focusRegion":[F
    array-length v0, v14

    move/from16 v24, v0

    const/16 v25, 0x5

    move/from16 v0, v24

    move/from16 v1, v25

    if-eq v0, v1, :cond_d

    .line 1868
    const/16 v24, 0x2

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1870
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1873
    :cond_d
    const/16 v24, 0x0

    aget v24, v14, v24

    const/16 v25, 0x0

    cmpg-float v24, v24, v25

    if-ltz v24, :cond_e

    const/16 v24, 0x0

    aget v24, v14, v24

    const/high16 v25, 0x3f800000    # 1.0f

    cmpl-float v24, v24, v25

    if-gtz v24, :cond_e

    const/16 v24, 0x1

    aget v24, v14, v24

    const/16 v25, 0x0

    cmpg-float v24, v24, v25

    if-ltz v24, :cond_e

    const/16 v24, 0x1

    aget v24, v14, v24

    const/high16 v25, 0x3f800000    # 1.0f

    cmpl-float v24, v24, v25

    if-gtz v24, :cond_e

    const/16 v24, 0x2

    aget v24, v14, v24

    const/16 v25, 0x0

    cmpg-float v24, v24, v25

    if-ltz v24, :cond_e

    const/16 v24, 0x2

    aget v24, v14, v24

    const/high16 v25, 0x3f800000    # 1.0f

    cmpl-float v24, v24, v25

    if-gtz v24, :cond_e

    const/16 v24, 0x3

    aget v24, v14, v24

    const/16 v25, 0x0

    cmpg-float v24, v24, v25

    if-ltz v24, :cond_e

    const/16 v24, 0x3

    aget v24, v14, v24

    const/high16 v25, 0x3f800000    # 1.0f

    cmpl-float v24, v24, v25

    if-gtz v24, :cond_e

    const/16 v24, 0x4

    aget v24, v14, v24

    const/16 v25, 0x0

    cmpg-float v24, v24, v25

    if-ltz v24, :cond_e

    const/16 v24, 0x4

    aget v24, v14, v24

    const/high16 v25, 0x3f800000    # 1.0f

    cmpl-float v24, v24, v25

    if-lez v24, :cond_f

    .line 1879
    :cond_e
    const/16 v24, 0x2

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1881
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1884
    :cond_f
    new-instance v13, Landroid/graphics/Rect;

    const/16 v24, 0x0

    aget v24, v14, v24

    move/from16 v0, v24

    float-to-double v0, v0

    move-wide/from16 v24, v0

    const-wide v26, 0x409f400000000000L    # 2000.0

    mul-double v24, v24, v26

    move-wide/from16 v0, v24

    double-to-int v0, v0

    move/from16 v24, v0

    move/from16 v0, v24

    add-int/lit16 v0, v0, -0x3e8

    move/from16 v24, v0

    const/16 v25, 0x1

    aget v25, v14, v25

    move/from16 v0, v25

    float-to-double v0, v0

    move-wide/from16 v26, v0

    const-wide v28, 0x409f400000000000L    # 2000.0

    mul-double v26, v26, v28

    move-wide/from16 v0, v26

    double-to-int v0, v0

    move/from16 v25, v0

    move/from16 v0, v25

    add-int/lit16 v0, v0, -0x3e8

    move/from16 v25, v0

    const/16 v26, 0x2

    aget v26, v14, v26

    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v26, v0

    const-wide v28, 0x409f400000000000L    # 2000.0

    mul-double v26, v26, v28

    move-wide/from16 v0, v26

    double-to-int v0, v0

    move/from16 v26, v0

    move/from16 v0, v26

    add-int/lit16 v0, v0, -0x3e8

    move/from16 v26, v0

    const/16 v27, 0x3

    aget v27, v14, v27

    move/from16 v0, v27

    float-to-double v0, v0

    move-wide/from16 v28, v0

    const-wide v30, 0x409f400000000000L    # 2000.0

    mul-double v28, v28, v30

    move-wide/from16 v0, v28

    double-to-int v0, v0

    move/from16 v27, v0

    move/from16 v0, v27

    add-int/lit16 v0, v0, -0x3e8

    move/from16 v27, v0

    move/from16 v0, v24

    move/from16 v1, v25

    move/from16 v2, v26

    move/from16 v3, v27

    invoke-direct {v13, v0, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1892
    .local v13, "focusRect":Landroid/graphics/Rect;
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 1893
    .local v11, "focusAreaList":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Camera$Area;>;"
    new-instance v10, Landroid/hardware/Camera$Area;

    const/16 v24, 0x4

    aget v24, v14, v24

    move/from16 v0, v24

    float-to-double v0, v0

    move-wide/from16 v24, v0

    const-wide v26, 0x408f400000000000L    # 1000.0

    mul-double v24, v24, v26

    move-wide/from16 v0, v24

    double-to-int v0, v0

    move/from16 v24, v0

    move/from16 v0, v24

    invoke-direct {v10, v13, v0}, Landroid/hardware/Camera$Area;-><init>(Landroid/graphics/Rect;I)V

    .line 1894
    .local v10, "focusArea":Landroid/hardware/Camera$Area;
    invoke-interface {v11, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1896
    invoke-virtual {v4}, Landroid/hardware/Camera$Parameters;->getMaxNumFocusAreas()I

    move-result v24

    if-lez v24, :cond_4

    .line 1898
    invoke-virtual {v4, v11}, Landroid/hardware/Camera$Parameters;->setFocusAreas(Ljava/util/List;)V

    goto/16 :goto_2

    .line 1904
    .end local v10    # "focusArea":Landroid/hardware/Camera$Area;
    .end local v11    # "focusAreaList":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Camera$Area;>;"
    .end local v13    # "focusRect":Landroid/graphics/Rect;
    .end local v14    # "focusRegion":[F
    .restart local p3    # "value":Ljava/lang/Object;
    :cond_10
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1906
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1911
    :sswitch_d
    check-cast p3, Ljava/lang/Number;

    .end local p3    # "value":Ljava/lang/Object;
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 1912
    .local v9, "exposureMode":I
    sparse-switch v9, :sswitch_data_2

    .line 1930
    const/16 v24, 0x3

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1932
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1916
    :sswitch_e
    invoke-virtual {v4}, Landroid/hardware/Camera$Parameters;->isAutoExposureLockSupported()Z

    move-result v24

    if-eqz v24, :cond_4

    .line 1918
    const/16 v24, 0x1

    move/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setAutoExposureLock(Z)V

    goto/16 :goto_2

    .line 1924
    :sswitch_f
    invoke-virtual {v4}, Landroid/hardware/Camera$Parameters;->isAutoExposureLockSupported()Z

    move-result v24

    if-eqz v24, :cond_4

    .line 1926
    const/16 v24, 0x0

    move/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setAutoExposureLock(Z)V

    goto/16 :goto_2

    .line 1937
    .end local v9    # "exposureMode":I
    .restart local p3    # "value":Ljava/lang/Object;
    :sswitch_10
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1939
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1943
    :sswitch_11
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1945
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1948
    :sswitch_12
    const/16 v24, 0x8

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v24

    if-eqz v24, :cond_11

    .line 1951
    check-cast p3, Ljava/lang/Number;

    .end local p3    # "value":Ljava/lang/Object;
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Number;->intValue()I

    move-result v8

    .line 1954
    .local v8, "expCompValue":I
    invoke-virtual {v4, v8}, Landroid/hardware/Camera$Parameters;->setExposureCompensation(I)V

    goto/16 :goto_2

    .line 1958
    .end local v8    # "expCompValue":I
    .restart local p3    # "value":Ljava/lang/Object;
    :cond_11
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1960
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1966
    :sswitch_13
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1968
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1971
    :sswitch_14
    check-cast p3, Ljava/lang/Number;

    .end local p3    # "value":Ljava/lang/Object;
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Number;->intValue()I

    move-result v21

    .line 1972
    .local v21, "whiteBalanceMode":I
    sparse-switch v21, :sswitch_data_3

    .line 1990
    const/16 v24, 0x3

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1991
    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "Cannot set unknown white balance mode ("

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, v24

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v24

    const-string v25, ")"

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->logSystemError(Ljava/lang/String;)V

    .line 1992
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1976
    :sswitch_15
    invoke-virtual {v4}, Landroid/hardware/Camera$Parameters;->isAutoWhiteBalanceLockSupported()Z

    move-result v24

    if-eqz v24, :cond_4

    .line 1978
    const/16 v24, 0x1

    move/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setAutoWhiteBalanceLock(Z)V

    goto/16 :goto_2

    .line 1984
    :sswitch_16
    invoke-virtual {v4}, Landroid/hardware/Camera$Parameters;->isAutoWhiteBalanceLockSupported()Z

    move-result v24

    if-eqz v24, :cond_4

    .line 1986
    const/16 v24, 0x0

    move/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setAutoWhiteBalanceLock(Z)V

    goto/16 :goto_2

    .line 1997
    .end local v21    # "whiteBalanceMode":I
    .restart local p3    # "value":Ljava/lang/Object;
    :sswitch_17
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1999
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 2002
    :sswitch_18
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2004
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 2007
    :sswitch_19
    const/16 v24, 0x8

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->checkMinimumApiLevel(I)Z

    move-result v24

    if-eqz v24, :cond_12

    invoke-virtual {v4}, Landroid/hardware/Camera$Parameters;->isZoomSupported()Z

    move-result v24

    if-eqz v24, :cond_12

    .line 2011
    check-cast p3, Ljava/lang/Number;

    .end local p3    # "value":Ljava/lang/Object;
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Number;->intValue()I

    move-result v23

    .line 2014
    .local v23, "zoomValue":I
    move/from16 v0, v23

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setZoom(I)V

    goto/16 :goto_2

    .line 2018
    .end local v23    # "zoomValue":I
    .restart local p3    # "value":Ljava/lang/Object;
    :cond_12
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2020
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 2025
    :sswitch_1a
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2027
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 2030
    :sswitch_1b
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2032
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 2035
    :sswitch_1c
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2037
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 2040
    :sswitch_1d
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2042
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 2045
    :sswitch_1e
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2046
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 2052
    :sswitch_1f
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2054
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 2057
    :sswitch_20
    check-cast p3, Ljava/lang/Boolean;

    .end local p3    # "value":Ljava/lang/Object;
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v20

    .line 2058
    .local v20, "videoStabilizationMode":Z
    if-eqz v20, :cond_13

    .line 2065
    const/16 v24, 0x1

    move/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setVideoStabilization(Z)V

    goto/16 :goto_2

    .line 2075
    :cond_13
    const/16 v24, 0x0

    move/from16 v0, v24

    invoke-virtual {v4, v0}, Landroid/hardware/Camera$Parameters;->setVideoStabilization(Z)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_2

    .line 2097
    .end local v20    # "videoStabilizationMode":Z
    :catch_1
    move-exception v7

    .line 2099
    .restart local v7    # "e":Ljava/lang/Exception;
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2101
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 2113
    .end local v7    # "e":Ljava/lang/Exception;
    :pswitch_4
    const/16 v24, 0x1

    :try_start_4
    move/from16 v0, v24

    iput-boolean v0, v5, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->isAutoFocusing:Z

    .line 2116
    iget-object v0, v5, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    move-object/from16 v24, v0

    new-instance v25, Lcom/qualcomm/ar/pl/CameraPreview$1;

    move-object/from16 v0, v25

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/qualcomm/ar/pl/CameraPreview$1;-><init>(Lcom/qualcomm/ar/pl/CameraPreview;)V

    invoke-virtual/range {v24 .. v25}, Landroid/hardware/Camera;->autoFocus(Landroid/hardware/Camera$AutoFocusCallback;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto/16 :goto_3

    .line 2154
    :catch_2
    move-exception v7

    .line 2156
    .restart local v7    # "e":Ljava/lang/Exception;
    const/16 v24, 0x6

    invoke-static/range {v24 .. v24}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 2158
    const/16 v24, 0x0

    goto/16 :goto_0

    .line 1696
    nop

    :sswitch_data_0
    .sparse-switch
        0x20000001 -> :sswitch_2
        0x20000002 -> :sswitch_3
        0x20000004 -> :sswitch_a
        0x20000008 -> :sswitch_b
        0x20000010 -> :sswitch_c
        0x20000020 -> :sswitch_d
        0x20000040 -> :sswitch_10
        0x20000080 -> :sswitch_11
        0x20000100 -> :sswitch_12
        0x20000200 -> :sswitch_13
        0x20000400 -> :sswitch_14
        0x20000800 -> :sswitch_17
        0x20001000 -> :sswitch_18
        0x20002000 -> :sswitch_19
        0x20004000 -> :sswitch_1a
        0x20008000 -> :sswitch_1b
        0x20010000 -> :sswitch_1c
        0x20020000 -> :sswitch_1d
        0x20040000 -> :sswitch_1e
        0x20080000 -> :sswitch_1f
        0x20100000 -> :sswitch_0
        0x20200000 -> :sswitch_1
        0x20800000 -> :sswitch_20
    .end sparse-switch

    .line 2109
    :pswitch_data_0
    .packed-switch 0x20000002
        :pswitch_4
    .end packed-switch

    .line 1735
    :pswitch_data_1
    .packed-switch 0x30000001
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch

    .line 1775
    :sswitch_data_1
    .sparse-switch
        0x30000010 -> :sswitch_4
        0x30000020 -> :sswitch_5
        0x30000040 -> :sswitch_6
        0x30000080 -> :sswitch_7
        0x30000100 -> :sswitch_8
        0x30000200 -> :sswitch_9
    .end sparse-switch

    .line 1912
    :sswitch_data_2
    .sparse-switch
        0x30001000 -> :sswitch_e
        0x30002000 -> :sswitch_f
        0x30004000 -> :sswitch_f
    .end sparse-switch

    .line 1972
    :sswitch_data_3
    .sparse-switch
        0x30010000 -> :sswitch_15
        0x30020000 -> :sswitch_16
        0x30040000 -> :sswitch_16
    .end sparse-switch
.end method

.method public start(I)Z
    .locals 5
    .param p1, "cameraCacheInfoIndex"    # I

    .prologue
    const/4 v4, 0x6

    const/4 v2, 0x0

    .line 1550
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v0

    .line 1553
    .local v0, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-nez v0, :cond_0

    .line 1555
    const/4 v3, 0x4

    invoke-static {v3}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1586
    :goto_0
    return v2

    .line 1561
    :cond_0
    invoke-direct {p0, v0}, Lcom/qualcomm/ar/pl/CameraPreview;->setupPreviewBuffer(Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1563
    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 1571
    :cond_1
    :try_start_0
    iget-object v3, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-virtual {v3}, Landroid/hardware/Camera;->startPreview()V

    .line 1575
    const v3, 0x10002003

    iput v3, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->status:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1578
    const/4 v2, 0x1

    goto :goto_0

    .line 1580
    :catch_0
    move-exception v1

    .line 1582
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0
.end method

.method public stop(I)Z
    .locals 4
    .param p1, "cameraCacheInfoIndex"    # I

    .prologue
    const/4 v2, 0x0

    .line 1595
    invoke-direct {p0, p1}, Lcom/qualcomm/ar/pl/CameraPreview;->getCameraCacheInfo(I)Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;

    move-result-object v0

    .line 1598
    .local v0, "cci":Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;
    if-nez v0, :cond_0

    .line 1600
    const/4 v3, 0x4

    invoke-static {v3}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 1622
    :goto_0
    return v2

    .line 1608
    :cond_0
    :try_start_0
    iget-object v3, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->camera:Landroid/hardware/Camera;

    invoke-virtual {v3}, Landroid/hardware/Camera;->stopPreview()V

    .line 1612
    const v3, 0x10002002

    iput v3, v0, Lcom/qualcomm/ar/pl/CameraPreview$CameraCacheInfo;->status:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1614
    const/4 v2, 0x1

    goto :goto_0

    .line 1616
    :catch_0
    move-exception v1

    .line 1618
    .local v1, "e":Ljava/lang/Exception;
    const/4 v3, 0x6

    invoke-static {v3}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0
.end method

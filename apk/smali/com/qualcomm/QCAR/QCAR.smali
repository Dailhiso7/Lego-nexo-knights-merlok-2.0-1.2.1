.class public Lcom/qualcomm/QCAR/QCAR;
.super Ljava/lang/Object;
.source "QCAR.java"


# static fields
.field public static final GL_11:I = 0x1

.field public static final GL_20:I = 0x2

.field public static final INIT_DEVICE_NOT_SUPPORTED:I = -0x2

.field public static final INIT_ERROR:I = -0x1

.field public static final INIT_EXTERNAL_DEVICE_NOT_DETECTED:I = -0xa

.field public static final INIT_LICENSE_ERROR_CANCELED_KEY:I = -0x8

.field public static final INIT_LICENSE_ERROR_INVALID_KEY:I = -0x5

.field public static final INIT_LICENSE_ERROR_MISSING_KEY:I = -0x4

.field public static final INIT_LICENSE_ERROR_NO_NETWORK_PERMANENT:I = -0x6

.field public static final INIT_LICENSE_ERROR_NO_NETWORK_TRANSIENT:I = -0x7

.field public static final INIT_LICENSE_ERROR_PRODUCT_TYPE_MISMATCH:I = -0x9

.field public static final INIT_NO_CAMERA_ACCESS:I = -0x3


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native deinit()V
.end method

.method public static init()I
    .locals 1

    .prologue
    .line 34
    invoke-static {}, Lcom/qualcomm/QCAR/QCAR;->progressiveInit()I

    move-result v0

    return v0
.end method

.method public static native isInitialized()Z
.end method

.method public static native onPause()V
.end method

.method public static native onResume()V
.end method

.method public static native onSurfaceChanged(II)V
.end method

.method public static native onSurfaceCreated()V
.end method

.method private static native privateInit()V
.end method

.method private static native privateSetInitParameters(Landroid/app/Activity;ILjava/lang/String;)V
.end method

.method private static native progressiveInit()I
.end method

.method public static native requiresAlpha()Z
.end method

.method public static setInitParameters(Landroid/app/Activity;ILjava/lang/String;)V
    .locals 0
    .param p0, "nActivity"    # Landroid/app/Activity;
    .param p1, "nFlags"    # I
    .param p2, "nLicenseKey"    # Ljava/lang/String;

    .prologue
    .line 39
    invoke-static {p0, p1, p2}, Lcom/qualcomm/QCAR/QCAR;->privateSetInitParameters(Landroid/app/Activity;ILjava/lang/String;)V

    .line 40
    invoke-static {}, Lcom/qualcomm/QCAR/QCAR;->privateInit()V

    .line 41
    return-void
.end method

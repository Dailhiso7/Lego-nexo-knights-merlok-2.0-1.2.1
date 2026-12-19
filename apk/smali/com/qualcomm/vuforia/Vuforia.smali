.class public Lcom/qualcomm/vuforia/Vuforia;
.super Lcom/qualcomm/QCAR/QCAR;
.source "Vuforia.java"

# interfaces
.implements Lcom/qualcomm/vuforia/VuforiaConstants;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;
    }
.end annotation


# static fields
.field private static initializedJava:Z

.field private static sUpdateCallback:Lcom/qualcomm/vuforia/UpdateCallback;

.field private static sUpdateCallbackInterface:Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;

.field protected static sUserDataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 18
    const/4 v0, 0x0

    sput-boolean v0, Lcom/qualcomm/vuforia/Vuforia;->initializedJava:Z

    .line 55
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v1, 0x10

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x4

    invoke-direct {v0, v1, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(IFI)V

    sput-object v0, Lcom/qualcomm/vuforia/Vuforia;->sUserDataMap:Ljava/util/Map;

    .line 89
    sput-object v4, Lcom/qualcomm/vuforia/Vuforia;->sUpdateCallback:Lcom/qualcomm/vuforia/UpdateCallback;

    .line 90
    sput-object v4, Lcom/qualcomm/vuforia/Vuforia;->sUpdateCallbackInterface:Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Lcom/qualcomm/QCAR/QCAR;-><init>()V

    .line 81
    return-void
.end method

.method static synthetic access$000()Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;
    .locals 1

    .prologue
    .line 16
    sget-object v0, Lcom/qualcomm/vuforia/Vuforia;->sUpdateCallbackInterface:Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;

    return-object v0
.end method

.method protected static convertStringToShortArray(Ljava/lang/String;)[S
    .locals 8
    .param p0, "str"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    .line 38
    if-nez p0, :cond_0

    const/4 v1, 0x0

    .line 51
    :goto_0
    return-object v1

    .line 39
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {p0, v7, v6}, Ljava/lang/String;->codePointCount(II)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    new-array v1, v6, [S

    .line 40
    .local v1, "codes":[S
    const/4 v2, 0x0

    .line 41
    .local v2, "idx":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    .line 42
    .local v4, "length":I
    const/4 v5, 0x0

    .local v5, "offset":I
    move v3, v2

    .end local v2    # "idx":I
    .local v3, "idx":I
    :goto_1
    if-ge v5, v4, :cond_1

    .line 44
    invoke-virtual {p0, v5}, Ljava/lang/String;->codePointAt(I)I

    move-result v0

    .line 45
    .local v0, "codePoint":I
    const v6, 0xffff

    if-le v0, v6, :cond_2

    .line 46
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "idx":I
    .restart local v2    # "idx":I
    shr-int/lit8 v6, v0, 0x10

    int-to-short v6, v6

    aput-short v6, v1, v3

    .line 47
    :goto_2
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "idx":I
    .restart local v3    # "idx":I
    int-to-short v6, v0

    aput-short v6, v1, v2

    .line 48
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v6

    add-int/2addr v5, v6

    .line 49
    goto :goto_1

    .line 50
    .end local v0    # "codePoint":I
    :cond_1
    array-length v6, v1

    add-int/lit8 v6, v6, -0x1

    aput-short v7, v1, v6

    goto :goto_0

    .restart local v0    # "codePoint":I
    :cond_2
    move v2, v3

    .end local v3    # "idx":I
    .restart local v2    # "idx":I
    goto :goto_2
.end method

.method public static deinit()V
    .locals 0

    .prologue
    .line 124
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->deinit()V

    .line 125
    return-void
.end method

.method public static getBitsPerPixel(I)I
    .locals 1
    .param p0, "format"    # I

    .prologue
    .line 140
    invoke-static {p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->getBitsPerPixel(I)I

    move-result v0

    return v0
.end method

.method public static getBufferSize(III)I
    .locals 1
    .param p0, "width"    # I
    .param p1, "height"    # I
    .param p2, "format"    # I

    .prologue
    .line 148
    invoke-static {p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->getBufferSize(III)I

    move-result v0

    return v0
.end method

.method public static onPause()V
    .locals 0

    .prologue
    .line 156
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->onPause()V

    .line 157
    return-void
.end method

.method public static onResume()V
    .locals 0

    .prologue
    .line 152
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->onResume()V

    .line 153
    return-void
.end method

.method public static onSurfaceChanged(II)V
    .locals 0
    .param p0, "width"    # I
    .param p1, "height"    # I

    .prologue
    .line 164
    invoke-static {p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->onSurfaceChanged(II)V

    .line 165
    return-void
.end method

.method public static onSurfaceCreated()V
    .locals 0

    .prologue
    .line 160
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->onSurfaceCreated()V

    .line 161
    return-void
.end method

.method public static registerCallback(Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;)V
    .locals 3
    .param p0, "object"    # Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;

    .prologue
    .line 132
    invoke-static {p0}, Lcom/qualcomm/vuforia/Vuforia;->registerLocalReference(Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;)Lcom/qualcomm/vuforia/UpdateCallback;

    move-result-object v0

    invoke-static {v0}, Lcom/qualcomm/vuforia/UpdateCallback;->getCPtr(Lcom/qualcomm/vuforia/UpdateCallback;)J

    move-result-wide v0

    sget-object v2, Lcom/qualcomm/vuforia/Vuforia;->sUpdateCallback:Lcom/qualcomm/vuforia/UpdateCallback;

    invoke-static {v0, v1, v2}, Lcom/qualcomm/vuforia/VuforiaJNI;->registerCallback(JLcom/qualcomm/vuforia/UpdateCallback;)V

    .line 133
    return-void
.end method

.method protected static registerLocalReference(Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;)Lcom/qualcomm/vuforia/UpdateCallback;
    .locals 1
    .param p0, "cbi"    # Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;

    .prologue
    const/4 v0, 0x0

    .line 93
    if-nez p0, :cond_0

    .line 95
    sput-object v0, Lcom/qualcomm/vuforia/Vuforia;->sUpdateCallback:Lcom/qualcomm/vuforia/UpdateCallback;

    .line 96
    sput-object v0, Lcom/qualcomm/vuforia/Vuforia;->sUpdateCallbackInterface:Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;

    .line 120
    :goto_0
    return-object v0

    .line 100
    :cond_0
    sput-object p0, Lcom/qualcomm/vuforia/Vuforia;->sUpdateCallbackInterface:Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;

    .line 101
    new-instance v0, Lcom/qualcomm/vuforia/Vuforia$1;

    invoke-direct {v0}, Lcom/qualcomm/vuforia/Vuforia$1;-><init>()V

    sput-object v0, Lcom/qualcomm/vuforia/Vuforia;->sUpdateCallback:Lcom/qualcomm/vuforia/UpdateCallback;

    .line 120
    sget-object v0, Lcom/qualcomm/vuforia/Vuforia;->sUpdateCallback:Lcom/qualcomm/vuforia/UpdateCallback;

    goto :goto_0
.end method

.method public static requiresAlpha()Z
    .locals 1

    .prologue
    .line 144
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->requiresAlpha()Z

    move-result v0

    return v0
.end method

.method protected static retreiveFromUserDataMap(Ljava/lang/Integer;)Ljava/lang/Object;
    .locals 1
    .param p0, "trackableId"    # Ljava/lang/Integer;

    .prologue
    .line 71
    sget-object v0, Lcom/qualcomm/vuforia/Vuforia;->sUserDataMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 72
    const/4 v0, 0x0

    .line 74
    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/qualcomm/vuforia/Vuforia;->sUserDataMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method

.method public static setFrameFormat(IZ)Z
    .locals 1
    .param p0, "format"    # I
    .param p1, "enabled"    # Z

    .prologue
    .line 136
    invoke-static {p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->setFrameFormat(IZ)Z

    move-result v0

    return v0
.end method

.method protected static setHint()V
    .locals 3

    .prologue
    .line 23
    const-wide/32 v0, -0x33334000

    const v2, 0x2aaaaa

    invoke-static {v0, v1, v2}, Lcom/qualcomm/vuforia/Vuforia;->setHint(JI)Z

    .line 24
    return-void
.end method

.method public static setHint(JI)Z
    .locals 2
    .param p0, "hint"    # J
    .param p2, "value"    # I

    .prologue
    .line 128
    invoke-static {p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->setHint(JI)Z

    move-result v0

    return v0
.end method

.method public static setInitParameters(Landroid/app/Activity;ILjava/lang/String;)V
    .locals 1
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "flags"    # I
    .param p2, "licenseKey"    # Ljava/lang/String;

    .prologue
    .line 27
    sget-boolean v0, Lcom/qualcomm/vuforia/Vuforia;->initializedJava:Z

    if-nez v0, :cond_0

    .line 28
    invoke-static {}, Lcom/qualcomm/vuforia/Vuforia;->setHint()V

    .line 29
    const/4 v0, 0x1

    sput-boolean v0, Lcom/qualcomm/vuforia/Vuforia;->initializedJava:Z

    .line 31
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/qualcomm/QCAR/QCAR;->setInitParameters(Landroid/app/Activity;ILjava/lang/String;)V

    .line 32
    return-void
.end method

.method protected static updateUserDataMap(Ljava/lang/Integer;Ljava/lang/Object;)Z
    .locals 1
    .param p0, "trackableId"    # Ljava/lang/Integer;
    .param p1, "userData"    # Ljava/lang/Object;

    .prologue
    .line 58
    if-nez p0, :cond_0

    .line 59
    const/4 v0, 0x0

    .line 66
    :goto_0
    return v0

    .line 61
    :cond_0
    if-nez p1, :cond_1

    .line 62
    sget-object v0, Lcom/qualcomm/vuforia/Vuforia;->sUserDataMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    :goto_1
    const/4 v0, 0x1

    goto :goto_0

    .line 64
    :cond_1
    sget-object v0, Lcom/qualcomm/vuforia/Vuforia;->sUserDataMap:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1
.end method

.method protected static wasInitializedJava()Z
    .locals 1

    .prologue
    .line 20
    sget-boolean v0, Lcom/qualcomm/vuforia/Vuforia;->initializedJava:Z

    return v0
.end method

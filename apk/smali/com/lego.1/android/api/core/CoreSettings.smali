.class public Lcom/lego/android/api/core/CoreSettings;
.super Ljava/lang/Object;
.source "CoreSettings.java"


# static fields
.field public static EXPERIENCE:Ljava/lang/String;

.field public static LEGODOMAIN:Ljava/lang/String;

.field public static TIME_OUT_CONNECTION:I

.field public static TIME_OUT_SOCKET:I

.field private static _instance:Lcom/lego/android/api/core/CoreSettings;


# instance fields
.field private _isEndpointReady:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const v0, 0xea60

    .line 5
    sput v0, Lcom/lego/android/api/core/CoreSettings;->TIME_OUT_CONNECTION:I

    .line 6
    sput v0, Lcom/lego/android/api/core/CoreSettings;->TIME_OUT_SOCKET:I

    .line 7
    const-string v0, "LEGO_ANDROID_API"

    sput-object v0, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 8
    const-string v0, "http://www.lego.com/"

    sput-object v0, Lcom/lego/android/api/core/CoreSettings;->LEGODOMAIN:Ljava/lang/String;

    .line 11
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/lego/android/api/core/CoreSettings;
    .locals 1

    .prologue
    .line 15
    sget-object v0, Lcom/lego/android/api/core/CoreSettings;->_instance:Lcom/lego/android/api/core/CoreSettings;

    if-nez v0, :cond_0

    .line 17
    new-instance v0, Lcom/lego/android/api/core/CoreSettings;

    invoke-direct {v0}, Lcom/lego/android/api/core/CoreSettings;-><init>()V

    sput-object v0, Lcom/lego/android/api/core/CoreSettings;->_instance:Lcom/lego/android/api/core/CoreSettings;

    .line 20
    :cond_0
    sget-object v0, Lcom/lego/android/api/core/CoreSettings;->_instance:Lcom/lego/android/api/core/CoreSettings;

    return-object v0
.end method


# virtual methods
.method public isEndpointReady()Z
    .locals 1

    .prologue
    .line 30
    iget-boolean v0, p0, Lcom/lego/android/api/core/CoreSettings;->_isEndpointReady:Z

    return v0
.end method

.method public setEndpointIsReady()V
    .locals 1

    .prologue
    .line 25
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/lego/android/api/core/CoreSettings;->_isEndpointReady:Z

    .line 26
    return-void
.end method

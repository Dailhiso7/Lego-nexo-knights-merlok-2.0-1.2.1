.class public Lcom/lego/android/sdk/core/CoreSettings;
.super Ljava/lang/Object;
.source "CoreSettings.java"


# static fields
.field public static EXPERIENCE:Ljava/lang/String;

.field public static LEGODOMAIN:Ljava/lang/String;

.field public static TIME_OUT_CONNECTION:I

.field public static TIME_OUT_SOCKET:I

.field private static _instance:Lcom/lego/android/sdk/core/CoreSettings;


# instance fields
.field private _isEndpointReady:Z

.field private legalLanguages:Lcom/lego/android/sdk/legal/Language;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const v0, 0xea60

    .line 7
    sput v0, Lcom/lego/android/sdk/core/CoreSettings;->TIME_OUT_CONNECTION:I

    .line 8
    sput v0, Lcom/lego/android/sdk/core/CoreSettings;->TIME_OUT_SOCKET:I

    .line 9
    const-string v0, "LEGO_ANDROID_API"

    sput-object v0, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 10
    const-string v0, "http://www.lego.com/"

    sput-object v0, Lcom/lego/android/sdk/core/CoreSettings;->LEGODOMAIN:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/lego/android/sdk/core/CoreSettings;
    .locals 1

    .prologue
    .line 18
    sget-object v0, Lcom/lego/android/sdk/core/CoreSettings;->_instance:Lcom/lego/android/sdk/core/CoreSettings;

    if-nez v0, :cond_0

    .line 20
    new-instance v0, Lcom/lego/android/sdk/core/CoreSettings;

    invoke-direct {v0}, Lcom/lego/android/sdk/core/CoreSettings;-><init>()V

    sput-object v0, Lcom/lego/android/sdk/core/CoreSettings;->_instance:Lcom/lego/android/sdk/core/CoreSettings;

    .line 23
    :cond_0
    sget-object v0, Lcom/lego/android/sdk/core/CoreSettings;->_instance:Lcom/lego/android/sdk/core/CoreSettings;

    return-object v0
.end method


# virtual methods
.method public getLegalLanguagesForLegal()Lcom/lego/android/sdk/legal/Language;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/lego/android/sdk/core/CoreSettings;->legalLanguages:Lcom/lego/android/sdk/legal/Language;

    return-object v0
.end method

.method public isEndpointReady()Z
    .locals 1

    .prologue
    .line 36
    iget-boolean v0, p0, Lcom/lego/android/sdk/core/CoreSettings;->_isEndpointReady:Z

    return v0
.end method

.method public setEndpointIsReady()V
    .locals 1

    .prologue
    .line 31
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/lego/android/sdk/core/CoreSettings;->_isEndpointReady:Z

    .line 32
    return-void
.end method

.method public setLegalLanguagesForLegal(Lcom/lego/android/sdk/legal/Language;)V
    .locals 0
    .param p1, "legalLanguagesForLegal"    # Lcom/lego/android/sdk/legal/Language;

    .prologue
    .line 27
    iput-object p1, p0, Lcom/lego/android/sdk/core/CoreSettings;->legalLanguages:Lcom/lego/android/sdk/legal/Language;

    return-void
.end method

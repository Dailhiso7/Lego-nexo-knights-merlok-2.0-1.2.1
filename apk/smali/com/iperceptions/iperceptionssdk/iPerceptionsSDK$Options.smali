.class public final enum Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;
.super Ljava/lang/Enum;
.source "iPerceptionsSDK.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Options"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

.field public static final enum DEFAULT:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

.field public static final enum SKIP_SURVEY_ICON_DISPLAY:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 52
    new-instance v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    const-string v1, "SKIP_SURVEY_ICON_DISPLAY"

    invoke-direct {v0, v1, v2}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->SKIP_SURVEY_ICON_DISPLAY:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    .line 53
    new-instance v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    const-string v1, "DEFAULT"

    invoke-direct {v0, v1, v3}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->DEFAULT:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    .line 51
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    sget-object v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->SKIP_SURVEY_ICON_DISPLAY:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    aput-object v1, v0, v2

    sget-object v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->DEFAULT:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    aput-object v1, v0, v3

    sput-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->$VALUES:[Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 51
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 51
    const-class v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    return-object v0
.end method

.method public static values()[Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;
    .locals 1

    .prologue
    .line 51
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->$VALUES:[Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    invoke-virtual {v0}, [Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    return-object v0
.end method

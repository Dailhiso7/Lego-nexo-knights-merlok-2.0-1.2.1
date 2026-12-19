.class public final enum Lcom/lego/android/sdk/core/ContentType;
.super Ljava/lang/Enum;
.source "ContentType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/lego/android/sdk/core/ContentType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/lego/android/sdk/core/ContentType;

.field public static final enum JSON:Lcom/lego/android/sdk/core/ContentType;

.field public static final enum XML:Lcom/lego/android/sdk/core/ContentType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 4
    new-instance v0, Lcom/lego/android/sdk/core/ContentType;

    const-string v1, "JSON"

    invoke-direct {v0, v1, v2}, Lcom/lego/android/sdk/core/ContentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lego/android/sdk/core/ContentType;->JSON:Lcom/lego/android/sdk/core/ContentType;

    new-instance v0, Lcom/lego/android/sdk/core/ContentType;

    const-string v1, "XML"

    invoke-direct {v0, v1, v3}, Lcom/lego/android/sdk/core/ContentType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lego/android/sdk/core/ContentType;->XML:Lcom/lego/android/sdk/core/ContentType;

    .line 3
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/lego/android/sdk/core/ContentType;

    sget-object v1, Lcom/lego/android/sdk/core/ContentType;->JSON:Lcom/lego/android/sdk/core/ContentType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/lego/android/sdk/core/ContentType;->XML:Lcom/lego/android/sdk/core/ContentType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/lego/android/sdk/core/ContentType;->$VALUES:[Lcom/lego/android/sdk/core/ContentType;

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
    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lego/android/sdk/core/ContentType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 3
    const-class v0, Lcom/lego/android/sdk/core/ContentType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/lego/android/sdk/core/ContentType;

    return-object v0
.end method

.method public static values()[Lcom/lego/android/sdk/core/ContentType;
    .locals 1

    .prologue
    .line 3
    sget-object v0, Lcom/lego/android/sdk/core/ContentType;->$VALUES:[Lcom/lego/android/sdk/core/ContentType;

    invoke-virtual {v0}, [Lcom/lego/android/sdk/core/ContentType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lego/android/sdk/core/ContentType;

    return-object v0
.end method

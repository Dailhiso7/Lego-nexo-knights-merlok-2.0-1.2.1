.class public final enum Lcom/lego/android/sdk/core/ConnectionErrors;
.super Ljava/lang/Enum;
.source "ConnectionErrors.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/lego/android/sdk/core/ConnectionErrors;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/lego/android/sdk/core/ConnectionErrors;

.field public static final enum HttpConnectionTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

.field public static final enum ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

.field public static final enum SocketTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 4
    new-instance v0, Lcom/lego/android/sdk/core/ConnectionErrors;

    const-string v1, "HttpConnectionTimeout"

    invoke-direct {v0, v1, v2}, Lcom/lego/android/sdk/core/ConnectionErrors;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lego/android/sdk/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    new-instance v0, Lcom/lego/android/sdk/core/ConnectionErrors;

    const-string v1, "SocketTimeout"

    invoke-direct {v0, v1, v3}, Lcom/lego/android/sdk/core/ConnectionErrors;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lego/android/sdk/core/ConnectionErrors;->SocketTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    new-instance v0, Lcom/lego/android/sdk/core/ConnectionErrors;

    const-string v1, "ResponseError"

    invoke-direct {v0, v1, v4}, Lcom/lego/android/sdk/core/ConnectionErrors;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    .line 3
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/lego/android/sdk/core/ConnectionErrors;

    sget-object v1, Lcom/lego/android/sdk/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    aput-object v1, v0, v2

    sget-object v1, Lcom/lego/android/sdk/core/ConnectionErrors;->SocketTimeout:Lcom/lego/android/sdk/core/ConnectionErrors;

    aput-object v1, v0, v3

    sget-object v1, Lcom/lego/android/sdk/core/ConnectionErrors;->ResponseError:Lcom/lego/android/sdk/core/ConnectionErrors;

    aput-object v1, v0, v4

    sput-object v0, Lcom/lego/android/sdk/core/ConnectionErrors;->$VALUES:[Lcom/lego/android/sdk/core/ConnectionErrors;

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

.method public static valueOf(Ljava/lang/String;)Lcom/lego/android/sdk/core/ConnectionErrors;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 3
    const-class v0, Lcom/lego/android/sdk/core/ConnectionErrors;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/lego/android/sdk/core/ConnectionErrors;

    return-object v0
.end method

.method public static values()[Lcom/lego/android/sdk/core/ConnectionErrors;
    .locals 1

    .prologue
    .line 3
    sget-object v0, Lcom/lego/android/sdk/core/ConnectionErrors;->$VALUES:[Lcom/lego/android/sdk/core/ConnectionErrors;

    invoke-virtual {v0}, [Lcom/lego/android/sdk/core/ConnectionErrors;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lego/android/sdk/core/ConnectionErrors;

    return-object v0
.end method

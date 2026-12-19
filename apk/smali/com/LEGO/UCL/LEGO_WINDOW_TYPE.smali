.class public final enum Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;
.super Ljava/lang/Enum;
.source "LEGO_WINDOW_TYPE.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

.field public static final enum GENERIC:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

.field public static final enum LOG_IN:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

.field public static final enum REGISTER:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

.field public static final enum TYPES:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 4
    new-instance v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    const-string v1, "LOG_IN"

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->LOG_IN:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    .line 5
    new-instance v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    const-string v1, "REGISTER"

    invoke-direct {v0, v1, v3}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->REGISTER:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    .line 6
    new-instance v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    const-string v1, "GENERIC"

    invoke-direct {v0, v1, v4}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->GENERIC:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    .line 8
    new-instance v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    const-string v1, "TYPES"

    invoke-direct {v0, v1, v5}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->TYPES:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    .line 3
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    sget-object v1, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->LOG_IN:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    aput-object v1, v0, v2

    sget-object v1, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->REGISTER:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    aput-object v1, v0, v3

    sget-object v1, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->GENERIC:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    aput-object v1, v0, v4

    sget-object v1, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->TYPES:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    aput-object v1, v0, v5

    sput-object v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->ENUM$VALUES:[Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    return-object v0
.end method

.method public static values()[Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->ENUM$VALUES:[Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    array-length v1, v0

    new-array v2, v1, [Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

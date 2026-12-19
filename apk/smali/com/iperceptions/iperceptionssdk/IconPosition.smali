.class public final enum Lcom/iperceptions/iperceptionssdk/IconPosition;
.super Ljava/lang/Enum;
.source "IconPosition.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/iperceptions/iperceptionssdk/IconPosition;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/iperceptions/iperceptionssdk/IconPosition;

.field public static final enum BOTTOM_LEFT:Lcom/iperceptions/iperceptionssdk/IconPosition;

.field public static final enum BOTTOM_MIDDLE:Lcom/iperceptions/iperceptionssdk/IconPosition;

.field public static final enum BOTTOM_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;

.field public static final enum MIDDLE_LEFT:Lcom/iperceptions/iperceptionssdk/IconPosition;

.field public static final enum MIDDLE_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;

.field public static final enum TOP_LEFT:Lcom/iperceptions/iperceptionssdk/IconPosition;

.field public static final enum TOP_MIDDLE:Lcom/iperceptions/iperceptionssdk/IconPosition;

.field public static final enum TOP_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 4
    new-instance v0, Lcom/iperceptions/iperceptionssdk/IconPosition;

    const-string v1, "TOP_LEFT"

    invoke-direct {v0, v1, v3}, Lcom/iperceptions/iperceptionssdk/IconPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->TOP_LEFT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    .line 5
    new-instance v0, Lcom/iperceptions/iperceptionssdk/IconPosition;

    const-string v1, "TOP_MIDDLE"

    invoke-direct {v0, v1, v4}, Lcom/iperceptions/iperceptionssdk/IconPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->TOP_MIDDLE:Lcom/iperceptions/iperceptionssdk/IconPosition;

    .line 6
    new-instance v0, Lcom/iperceptions/iperceptionssdk/IconPosition;

    const-string v1, "TOP_RIGHT"

    invoke-direct {v0, v1, v5}, Lcom/iperceptions/iperceptionssdk/IconPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->TOP_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    .line 7
    new-instance v0, Lcom/iperceptions/iperceptionssdk/IconPosition;

    const-string v1, "MIDDLE_LEFT"

    invoke-direct {v0, v1, v6}, Lcom/iperceptions/iperceptionssdk/IconPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->MIDDLE_LEFT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    .line 8
    new-instance v0, Lcom/iperceptions/iperceptionssdk/IconPosition;

    const-string v1, "MIDDLE_RIGHT"

    invoke-direct {v0, v1, v7}, Lcom/iperceptions/iperceptionssdk/IconPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->MIDDLE_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    .line 9
    new-instance v0, Lcom/iperceptions/iperceptionssdk/IconPosition;

    const-string v1, "BOTTOM_LEFT"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/iperceptions/iperceptionssdk/IconPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->BOTTOM_LEFT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    .line 10
    new-instance v0, Lcom/iperceptions/iperceptionssdk/IconPosition;

    const-string v1, "BOTTOM_MIDDLE"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/iperceptions/iperceptionssdk/IconPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->BOTTOM_MIDDLE:Lcom/iperceptions/iperceptionssdk/IconPosition;

    .line 11
    new-instance v0, Lcom/iperceptions/iperceptionssdk/IconPosition;

    const-string v1, "BOTTOM_RIGHT"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/iperceptions/iperceptionssdk/IconPosition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->BOTTOM_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    .line 3
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/iperceptions/iperceptionssdk/IconPosition;

    sget-object v1, Lcom/iperceptions/iperceptionssdk/IconPosition;->TOP_LEFT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    aput-object v1, v0, v3

    sget-object v1, Lcom/iperceptions/iperceptionssdk/IconPosition;->TOP_MIDDLE:Lcom/iperceptions/iperceptionssdk/IconPosition;

    aput-object v1, v0, v4

    sget-object v1, Lcom/iperceptions/iperceptionssdk/IconPosition;->TOP_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    aput-object v1, v0, v5

    sget-object v1, Lcom/iperceptions/iperceptionssdk/IconPosition;->MIDDLE_LEFT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    aput-object v1, v0, v6

    sget-object v1, Lcom/iperceptions/iperceptionssdk/IconPosition;->MIDDLE_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/iperceptions/iperceptionssdk/IconPosition;->BOTTOM_LEFT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/iperceptions/iperceptionssdk/IconPosition;->BOTTOM_MIDDLE:Lcom/iperceptions/iperceptionssdk/IconPosition;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/iperceptions/iperceptionssdk/IconPosition;->BOTTOM_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    aput-object v2, v0, v1

    sput-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->$VALUES:[Lcom/iperceptions/iperceptionssdk/IconPosition;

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

.method public static valueOf(Ljava/lang/String;)Lcom/iperceptions/iperceptionssdk/IconPosition;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 3
    const-class v0, Lcom/iperceptions/iperceptionssdk/IconPosition;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/iperceptions/iperceptionssdk/IconPosition;

    return-object v0
.end method

.method public static values()[Lcom/iperceptions/iperceptionssdk/IconPosition;
    .locals 1

    .prologue
    .line 3
    sget-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->$VALUES:[Lcom/iperceptions/iperceptionssdk/IconPosition;

    invoke-virtual {v0}, [Lcom/iperceptions/iperceptionssdk/IconPosition;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/iperceptions/iperceptionssdk/IconPosition;

    return-object v0
.end method

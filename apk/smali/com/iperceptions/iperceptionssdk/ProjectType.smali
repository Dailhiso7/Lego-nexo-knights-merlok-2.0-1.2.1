.class public final enum Lcom/iperceptions/iperceptionssdk/ProjectType;
.super Ljava/lang/Enum;
.source "ProjectType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/iperceptions/iperceptionssdk/ProjectType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/iperceptions/iperceptionssdk/ProjectType;

.field public static final enum COMMENT_CARD:Lcom/iperceptions/iperceptionssdk/ProjectType;

.field public static final enum SURVEY:Lcom/iperceptions/iperceptionssdk/ProjectType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 4
    new-instance v0, Lcom/iperceptions/iperceptionssdk/ProjectType;

    const-string v1, "SURVEY"

    invoke-direct {v0, v1, v2}, Lcom/iperceptions/iperceptionssdk/ProjectType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/ProjectType;->SURVEY:Lcom/iperceptions/iperceptionssdk/ProjectType;

    new-instance v0, Lcom/iperceptions/iperceptionssdk/ProjectType;

    const-string v1, "COMMENT_CARD"

    invoke-direct {v0, v1, v3}, Lcom/iperceptions/iperceptionssdk/ProjectType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/ProjectType;->COMMENT_CARD:Lcom/iperceptions/iperceptionssdk/ProjectType;

    .line 3
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/iperceptions/iperceptionssdk/ProjectType;

    sget-object v1, Lcom/iperceptions/iperceptionssdk/ProjectType;->SURVEY:Lcom/iperceptions/iperceptionssdk/ProjectType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/iperceptions/iperceptionssdk/ProjectType;->COMMENT_CARD:Lcom/iperceptions/iperceptionssdk/ProjectType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/iperceptions/iperceptionssdk/ProjectType;->$VALUES:[Lcom/iperceptions/iperceptionssdk/ProjectType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/iperceptions/iperceptionssdk/ProjectType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 3
    const-class v0, Lcom/iperceptions/iperceptionssdk/ProjectType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/iperceptions/iperceptionssdk/ProjectType;

    return-object v0
.end method

.method public static values()[Lcom/iperceptions/iperceptionssdk/ProjectType;
    .locals 1

    .prologue
    .line 3
    sget-object v0, Lcom/iperceptions/iperceptionssdk/ProjectType;->$VALUES:[Lcom/iperceptions/iperceptionssdk/ProjectType;

    invoke-virtual {v0}, [Lcom/iperceptions/iperceptionssdk/ProjectType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/iperceptions/iperceptionssdk/ProjectType;

    return-object v0
.end method

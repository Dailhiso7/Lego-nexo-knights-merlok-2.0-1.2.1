.class public final enum Lcrittercism/android/dp$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/dp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation


# static fields
.field public static final enum a:Lcrittercism/android/dp$b;

.field public static final enum b:Lcrittercism/android/dp$b;

.field public static final enum c:Lcrittercism/android/dp$b;

.field public static final enum d:Lcrittercism/android/dp$b;

.field public static final enum e:Lcrittercism/android/dp$b;

.field public static final enum f:Lcrittercism/android/dp$b;

.field private static final synthetic h:[Lcrittercism/android/dp$b;


# instance fields
.field private g:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 26
    new-instance v0, Lcrittercism/android/dp$b;

    const-string v1, "Silent"

    invoke-direct {v0, v1, v4, v4}, Lcrittercism/android/dp$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcrittercism/android/dp$b;->a:Lcrittercism/android/dp$b;

    new-instance v0, Lcrittercism/android/dp$b;

    const-string v1, "Error"

    const/16 v2, 0x64

    invoke-direct {v0, v1, v5, v2}, Lcrittercism/android/dp$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcrittercism/android/dp$b;->b:Lcrittercism/android/dp$b;

    new-instance v0, Lcrittercism/android/dp$b;

    const-string v1, "Warning"

    const/16 v2, 0xc8

    invoke-direct {v0, v1, v6, v2}, Lcrittercism/android/dp$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcrittercism/android/dp$b;->c:Lcrittercism/android/dp$b;

    new-instance v0, Lcrittercism/android/dp$b;

    const-string v1, "Info"

    const/16 v2, 0x12c

    invoke-direct {v0, v1, v7, v2}, Lcrittercism/android/dp$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcrittercism/android/dp$b;->d:Lcrittercism/android/dp$b;

    .line 28
    new-instance v0, Lcrittercism/android/dp$b;

    const-string v1, "Debug"

    const/16 v2, 0x190

    invoke-direct {v0, v1, v8, v2}, Lcrittercism/android/dp$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcrittercism/android/dp$b;->e:Lcrittercism/android/dp$b;

    new-instance v0, Lcrittercism/android/dp$b;

    const-string v1, "Verbose"

    const/4 v2, 0x5

    const/16 v3, 0x1f4

    invoke-direct {v0, v1, v2, v3}, Lcrittercism/android/dp$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcrittercism/android/dp$b;->f:Lcrittercism/android/dp$b;

    .line 25
    const/4 v0, 0x6

    new-array v0, v0, [Lcrittercism/android/dp$b;

    sget-object v1, Lcrittercism/android/dp$b;->a:Lcrittercism/android/dp$b;

    aput-object v1, v0, v4

    sget-object v1, Lcrittercism/android/dp$b;->b:Lcrittercism/android/dp$b;

    aput-object v1, v0, v5

    sget-object v1, Lcrittercism/android/dp$b;->c:Lcrittercism/android/dp$b;

    aput-object v1, v0, v6

    sget-object v1, Lcrittercism/android/dp$b;->d:Lcrittercism/android/dp$b;

    aput-object v1, v0, v7

    sget-object v1, Lcrittercism/android/dp$b;->e:Lcrittercism/android/dp$b;

    aput-object v1, v0, v8

    const/4 v1, 0x5

    sget-object v2, Lcrittercism/android/dp$b;->f:Lcrittercism/android/dp$b;

    aput-object v2, v0, v1

    sput-object v0, Lcrittercism/android/dp$b;->h:[Lcrittercism/android/dp$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .prologue
    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 33
    iput p3, p0, Lcrittercism/android/dp$b;->g:I

    .line 34
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcrittercism/android/dp$b;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 25
    const-class v0, Lcrittercism/android/dp$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcrittercism/android/dp$b;

    return-object v0
.end method

.method public static values()[Lcrittercism/android/dp$b;
    .locals 1

    .prologue
    .line 25
    sget-object v0, Lcrittercism/android/dp$b;->h:[Lcrittercism/android/dp$b;

    invoke-virtual {v0}, [Lcrittercism/android/dp$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcrittercism/android/dp$b;

    return-object v0
.end method


# virtual methods
.method public final a(Lcrittercism/android/dp$b;)Z
    .locals 2

    .prologue
    .line 37
    iget v0, p0, Lcrittercism/android/dp$b;->g:I

    iget v1, p1, Lcrittercism/android/dp$b;->g:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

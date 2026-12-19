.class public final enum Lcrittercism/android/il;
.super Ljava/lang/Enum;

# interfaces
.implements Lcrittercism/android/lc;


# static fields
.field public static final enum a:Lcrittercism/android/il;

.field public static final enum b:Lcrittercism/android/il;

.field public static final enum c:Lcrittercism/android/il;

.field public static final enum d:Lcrittercism/android/il;

.field private static final synthetic f:[Lcrittercism/android/il;


# instance fields
.field private final e:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 25
    new-instance v0, Lcrittercism/android/il;

    const-string v1, "RUNTIME"

    const-string v2, "runtime"

    invoke-direct {v0, v1, v3, v2}, Lcrittercism/android/il;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcrittercism/android/il;->a:Lcrittercism/android/il;

    .line 26
    new-instance v0, Lcrittercism/android/il;

    const-string v1, "BUILD"

    const-string v2, "build"

    invoke-direct {v0, v1, v4, v2}, Lcrittercism/android/il;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcrittercism/android/il;->b:Lcrittercism/android/il;

    .line 27
    new-instance v0, Lcrittercism/android/il;

    const-string v1, "SYSTEM"

    const-string v2, "system"

    invoke-direct {v0, v1, v5, v2}, Lcrittercism/android/il;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcrittercism/android/il;->c:Lcrittercism/android/il;

    .line 28
    new-instance v0, Lcrittercism/android/il;

    const-string v1, "EMBEDDED"

    const-string v2, "embedded"

    invoke-direct {v0, v1, v6, v2}, Lcrittercism/android/il;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcrittercism/android/il;->d:Lcrittercism/android/il;

    .line 24
    const/4 v0, 0x4

    new-array v0, v0, [Lcrittercism/android/il;

    sget-object v1, Lcrittercism/android/il;->a:Lcrittercism/android/il;

    aput-object v1, v0, v3

    sget-object v1, Lcrittercism/android/il;->b:Lcrittercism/android/il;

    aput-object v1, v0, v4

    sget-object v1, Lcrittercism/android/il;->c:Lcrittercism/android/il;

    aput-object v1, v0, v5

    sget-object v1, Lcrittercism/android/il;->d:Lcrittercism/android/il;

    aput-object v1, v0, v6

    sput-object v0, Lcrittercism/android/il;->f:[Lcrittercism/android/il;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 39
    iput-object p3, p0, Lcrittercism/android/il;->e:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcrittercism/android/il;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 24
    const-class v0, Lcrittercism/android/il;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcrittercism/android/il;

    return-object v0
.end method

.method public static values()[Lcrittercism/android/il;
    .locals 1

    .prologue
    .line 24
    sget-object v0, Lcrittercism/android/il;->f:[Lcrittercism/android/il;

    invoke-virtual {v0}, [Lcrittercism/android/il;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcrittercism/android/il;

    return-object v0
.end method


# virtual methods
.method public final a_()Ljava/lang/String;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcrittercism/android/il;->e:Ljava/lang/String;

    return-object v0
.end method

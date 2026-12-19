.class final Lcrittercism/android/du$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcrittercism/android/dv;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/du;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcrittercism/android/du;


# direct methods
.method private constructor <init>(Lcrittercism/android/du;)V
    .locals 0

    .prologue
    .line 107
    iput-object p1, p0, Lcrittercism/android/du$a;->a:Lcrittercism/android/du;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcrittercism/android/du;B)V
    .locals 0

    .prologue
    .line 107
    invoke-direct {p0, p1}, Lcrittercism/android/du$a;-><init>(Lcrittercism/android/du;)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/Date;
    .locals 1

    .prologue
    .line 111
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    return-object v0
.end method

.class public final Lcrittercism/android/ec;
.super Ljava/lang/Object;


# instance fields
.field final a:Ljava/util/List;

.field b:Lcrittercism/android/dx;

.field public c:Z

.field d:Ljava/util/List;

.field e:Lcrittercism/android/ec;

.field f:Lcrittercism/android/ec;

.field g:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcrittercism/android/ec;->a:Ljava/util/List;

    .line 36
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcrittercism/android/ec;->c:Z

    .line 39
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/ec;->d:Ljava/util/List;

    .line 47
    const/4 v0, -0x1

    iput v0, p0, Lcrittercism/android/ec;->g:I

    .line 49
    return-void
.end method


# virtual methods
.method final a()Z
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcrittercism/android/ec;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

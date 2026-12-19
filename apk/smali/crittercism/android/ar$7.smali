.class public final Lcrittercism/android/ar$7;
.super Lcrittercism/android/db;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/ar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcrittercism/android/bx;

.field final synthetic b:Lcrittercism/android/ar;


# direct methods
.method public constructor <init>(Lcrittercism/android/ar;Lcrittercism/android/bx;)V
    .locals 0

    .prologue
    .line 861
    iput-object p1, p0, Lcrittercism/android/ar$7;->b:Lcrittercism/android/ar;

    iput-object p2, p0, Lcrittercism/android/ar$7;->a:Lcrittercism/android/bx;

    invoke-direct {p0}, Lcrittercism/android/db;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .prologue
    .line 864
    iget-object v0, p0, Lcrittercism/android/ar$7;->b:Lcrittercism/android/ar;

    .line 1095
    iget-object v0, v0, Lcrittercism/android/ar;->k:Lcrittercism/android/bk;

    .line 864
    iget-object v1, p0, Lcrittercism/android/ar$7;->a:Lcrittercism/android/bx;

    invoke-virtual {v0, v1}, Lcrittercism/android/bk;->a(Lcrittercism/android/bz;)Z

    .line 865
    return-void
.end method

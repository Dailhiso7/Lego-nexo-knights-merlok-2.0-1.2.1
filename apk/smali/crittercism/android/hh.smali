.class public abstract Lcrittercism/android/hh;
.super Lcrittercism/android/hi;


# instance fields
.field final a:Lcrittercism/android/ke;


# direct methods
.method public constructor <init>(Lcrittercism/android/ke;)V
    .locals 2

    .prologue
    .line 37
    invoke-direct {p0}, Lcrittercism/android/hi;-><init>()V

    .line 38
    if-nez p1, :cond_0

    .line 39
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "type == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 42
    :cond_0
    iput-object p1, p0, Lcrittercism/android/hh;->a:Lcrittercism/android/ke;

    .line 43
    return-void
.end method


# virtual methods
.method public a(Lcrittercism/android/gx;)V
    .locals 2

    .prologue
    .line 48
    .line 1355
    iget-object v0, p1, Lcrittercism/android/gx;->g:Lcrittercism/android/ib;

    .line 49
    iget-object v1, p0, Lcrittercism/android/hh;->a:Lcrittercism/android/ke;

    invoke-virtual {v0, v1}, Lcrittercism/android/ib;->a(Lcrittercism/android/ke;)Lcrittercism/android/ia;

    .line 50
    return-void
.end method

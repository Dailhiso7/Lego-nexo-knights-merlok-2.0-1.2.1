.class public final Lcrittercism/android/jd;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcrittercism/android/iq;

.field public final b:I

.field public c:[Lcrittercism/android/kv;

.field public d:Lcrittercism/android/kv;


# direct methods
.method public constructor <init>(Lcrittercism/android/iq;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    if-nez p1, :cond_0

    .line 53
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "blocks == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 60
    :cond_0
    iput-object p1, p0, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 61
    const/4 v0, 0x0

    iput v0, p0, Lcrittercism/android/jd;->b:I

    .line 63
    iput-object v1, p0, Lcrittercism/android/jd;->c:[Lcrittercism/android/kv;

    .line 64
    iput-object v1, p0, Lcrittercism/android/jd;->d:Lcrittercism/android/kv;

    .line 65
    return-void
.end method

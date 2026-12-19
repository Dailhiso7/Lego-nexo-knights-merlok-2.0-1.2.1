.class public final Lcrittercism/android/dt;
.super Ljava/lang/Object;


# instance fields
.field a:Lcrittercism/android/am;

.field b:Ljava/util/concurrent/ExecutorService;

.field c:Lcrittercism/android/cz;

.field d:Lcrittercism/android/dk;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcrittercism/android/am;Ljava/util/concurrent/ExecutorService;Lcrittercism/android/cz;Lcrittercism/android/dk;)V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcrittercism/android/dt;->a:Lcrittercism/android/am;

    .line 34
    iput-object p2, p0, Lcrittercism/android/dt;->b:Ljava/util/concurrent/ExecutorService;

    .line 35
    iput-object p3, p0, Lcrittercism/android/dt;->c:Lcrittercism/android/cz;

    .line 36
    iput-object p4, p0, Lcrittercism/android/dt;->d:Lcrittercism/android/dk;

    .line 37
    return-void
.end method

.class public abstract Lcrittercism/android/ir;
.super Lcrittercism/android/it;


# instance fields
.field public final a:Lcrittercism/android/ji;


# direct methods
.method public constructor <init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/ja;Lcrittercism/android/ji;)V
    .locals 2

    .prologue
    .line 40
    invoke-direct {p0, p1, p2, p3, p4}, Lcrittercism/android/it;-><init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/ja;)V

    .line 42
    if-nez p5, :cond_0

    .line 43
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "cst == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 46
    :cond_0
    iput-object p5, p0, Lcrittercism/android/ir;->a:Lcrittercism/android/ji;

    .line 47
    return-void
.end method


# virtual methods
.method public b()Ljava/lang/String;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcrittercism/android/ir;->a:Lcrittercism/android/ji;

    invoke-virtual {v0}, Lcrittercism/android/ji;->a_()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

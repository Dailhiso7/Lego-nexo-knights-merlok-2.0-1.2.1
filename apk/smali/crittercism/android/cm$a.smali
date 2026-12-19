.class public final Lcrittercism/android/cm$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcrittercism/android/cs;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/cm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic a(Lcrittercism/android/bk;Lcrittercism/android/bk;Ljava/lang/String;Landroid/content/Context;Lcrittercism/android/ak;)Lcrittercism/android/cr;
    .locals 6

    .prologue
    .line 41
    .line 1048
    new-instance v0, Lcrittercism/android/cm;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcrittercism/android/cm;-><init>(Lcrittercism/android/bk;Lcrittercism/android/bk;Ljava/lang/String;Landroid/content/Context;Lcrittercism/android/ak;)V

    .line 41
    return-object v0
.end method

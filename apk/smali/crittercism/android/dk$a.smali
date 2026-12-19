.class public final Lcrittercism/android/dk$a;
.super Lcrittercism/android/db;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/dk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Lcrittercism/android/dk;


# direct methods
.method public constructor <init>(Lcrittercism/android/dk;)V
    .locals 0

    .prologue
    .line 295
    invoke-direct {p0}, Lcrittercism/android/db;-><init>()V

    .line 297
    iput-object p1, p0, Lcrittercism/android/dk$a;->a:Lcrittercism/android/dk;

    .line 298
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .prologue
    .line 302
    iget-object v0, p0, Lcrittercism/android/dk$a;->a:Lcrittercism/android/dk;

    invoke-virtual {v0}, Lcrittercism/android/dk;->b()Z

    .line 303
    return-void
.end method

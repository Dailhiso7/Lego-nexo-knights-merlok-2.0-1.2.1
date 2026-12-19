.class final Lcrittercism/android/ar$3;
.super Lcrittercism/android/db;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcrittercism/android/ar;->G()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcrittercism/android/ar;

.field final synthetic b:Lcrittercism/android/ar;


# direct methods
.method constructor <init>(Lcrittercism/android/ar;Lcrittercism/android/ar;)V
    .locals 0

    .prologue
    .line 1504
    iput-object p1, p0, Lcrittercism/android/ar$3;->b:Lcrittercism/android/ar;

    iput-object p2, p0, Lcrittercism/android/ar$3;->a:Lcrittercism/android/ar;

    invoke-direct {p0}, Lcrittercism/android/db;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    .prologue
    .line 1507
    iget-object v0, p0, Lcrittercism/android/ar$3;->b:Lcrittercism/android/ar;

    .line 2095
    iget-object v0, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 1507
    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1520
    :goto_0
    return-void

    .line 1511
    :cond_0
    new-instance v0, Lcrittercism/android/cn;

    iget-object v1, p0, Lcrittercism/android/ar$3;->a:Lcrittercism/android/ar;

    invoke-direct {v0, v1}, Lcrittercism/android/cn;-><init>(Lcrittercism/android/ak;)V

    .line 1512
    const-string v1, "metadata"

    iget-object v2, p0, Lcrittercism/android/ar$3;->a:Lcrittercism/android/ar;

    .line 3095
    iget-object v2, v2, Lcrittercism/android/ar;->A:Lcrittercism/android/dn;

    .line 3125
    invoke-virtual {v2}, Lcrittercism/android/dn;->a()Lorg/json/JSONObject;

    move-result-object v2

    .line 4059
    iget-object v3, v0, Lcrittercism/android/cn;->a:Ljava/util/Map;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1514
    new-instance v1, Lcrittercism/android/cu;

    iget-object v2, p0, Lcrittercism/android/ar$3;->b:Lcrittercism/android/ar;

    .line 4095
    iget-object v2, v2, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 5072
    iget-object v2, v2, Lcrittercism/android/at;->c:Lcrittercism/android/bf;

    .line 5081
    iget-object v2, v2, Lcrittercism/android/bf;->b:Ljava/lang/String;

    .line 1514
    const-string v3, "/android_v2/update_user_metadata"

    invoke-direct {v1, v2, v3}, Lcrittercism/android/cu;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcrittercism/android/cu;->a()Ljava/net/URL;

    move-result-object v1

    .line 1515
    new-instance v2, Lcrittercism/android/cv;

    invoke-direct {v2, v1}, Lcrittercism/android/cv;-><init>(Ljava/net/URL;)V

    .line 1517
    new-instance v1, Lcrittercism/android/cw;

    iget-object v3, p0, Lcrittercism/android/ar$3;->a:Lcrittercism/android/ar;

    .line 5095
    iget-object v3, v3, Lcrittercism/android/ar;->A:Lcrittercism/android/dn;

    .line 1517
    invoke-direct {v1, v3}, Lcrittercism/android/cw;-><init>(Lcrittercism/android/dn;)V

    .line 1518
    new-instance v3, Lcrittercism/android/dc;

    invoke-direct {v3, v0, v2, v1}, Lcrittercism/android/dc;-><init>(Lcrittercism/android/cp;Lcrittercism/android/cv;Lcrittercism/android/cr;)V

    invoke-virtual {v3}, Lcrittercism/android/dc;->run()V

    goto :goto_0
.end method

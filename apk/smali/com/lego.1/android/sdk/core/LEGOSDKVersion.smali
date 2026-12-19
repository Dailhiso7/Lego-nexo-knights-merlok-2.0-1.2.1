.class public Lcom/lego/android/sdk/core/LEGOSDKVersion;
.super Ljava/lang/Object;
.source "LEGOSDKVersion.java"


# static fields
.field private static final LEGOSDKVersion:Ljava/lang/String; = "4.6.[BuildRevision]"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static LEGOGetSDKVersion()Ljava/lang/String;
    .locals 3

    .prologue
    .line 14
    const-string v0, "4.6.[BuildRevision]"

    const-string v1, "^\\d+\\.d+\\.d+$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 15
    const-string v0, "4.6.[BuildRevision]"

    const-string v1, "[BuildRevision]"

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 17
    :goto_0
    return-object v0

    :cond_0
    const-string v0, "4.6.[BuildRevision]"

    goto :goto_0
.end method

.method public static getSDKVersionName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 21
    const-string v0, "4.6.4"

    return-object v0
.end method

.class Lcom/iperceptions/iperceptionssdk/Helper;
.super Ljava/lang/Object;
.source "Helper.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDifferenceDays(Ljava/util/Date;Ljava/util/Date;)J
    .locals 6
    .param p0, "firstDate"    # Ljava/util/Date;
    .param p1, "secondDate"    # Ljava/util/Date;

    .prologue
    .line 11
    const-wide/32 v0, 0x5265c00

    .line 13
    .local v0, "milliSecondsOfDay":J
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    div-long/2addr v2, v0

    return-wide v2
.end method

.class public Lcom/vasilij/unbiasedtime/UnbiasedTime;
.super Ljava/lang/Object;
.source "UnbiasedTime.java"


# static fields
.field private static lastOffset:J

.field private static lastTimestamp:J

.field private static lastUptime:J

.field private static usingDeviceTime:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const-wide/16 v0, 0x0

    .line 10
    sput-wide v0, Lcom/vasilij/unbiasedtime/UnbiasedTime;->lastTimestamp:J

    .line 11
    sput-wide v0, Lcom/vasilij/unbiasedtime/UnbiasedTime;->lastUptime:J

    .line 12
    sput-wide v0, Lcom/vasilij/unbiasedtime/UnbiasedTime;->lastOffset:J

    .line 13
    const/4 v0, 0x0

    sput-boolean v0, Lcom/vasilij/unbiasedtime/UnbiasedTime;->usingDeviceTime:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static calculateOffset(JJJJJ)J
    .locals 8
    .param p0, "ts1"    # J
    .param p2, "ts2"    # J
    .param p4, "up1"    # J
    .param p6, "up2"    # J
    .param p8, "off1"    # J

    .prologue
    .line 21
    sub-long v4, p6, p4

    .line 22
    .local v4, "uptimeElapsed":J
    sub-long v0, p0, p8

    .line 24
    .local v0, "lastRealtime":J
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_0

    .line 25
    add-long v6, v0, v4

    sub-long v2, p2, v6

    .line 26
    .local v2, "offset":J
    const/4 v6, 0x0

    sput-boolean v6, Lcom/vasilij/unbiasedtime/UnbiasedTime;->usingDeviceTime:Z

    .line 33
    :goto_0
    return-wide v2

    .line 29
    .end local v2    # "offset":J
    :cond_0
    sget-wide v2, Lcom/vasilij/unbiasedtime/UnbiasedTime;->lastOffset:J

    .line 30
    .restart local v2    # "offset":J
    const/4 v6, 0x1

    sput-boolean v6, Lcom/vasilij/unbiasedtime/UnbiasedTime;->usingDeviceTime:Z

    goto :goto_0
.end method

.method private static getOffset()J
    .locals 10

    .prologue
    .line 41
    invoke-static {}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->getTimestamp()J

    move-result-wide v2

    .line 42
    .local v2, "timestamp":J
    invoke-static {}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->getUptime()J

    move-result-wide v6

    .line 44
    .local v6, "uptime":J
    sget-wide v0, Lcom/vasilij/unbiasedtime/UnbiasedTime;->lastTimestamp:J

    sget-wide v4, Lcom/vasilij/unbiasedtime/UnbiasedTime;->lastUptime:J

    sget-wide v8, Lcom/vasilij/unbiasedtime/UnbiasedTime;->lastOffset:J

    invoke-static/range {v0 .. v9}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->calculateOffset(JJJJJ)J

    move-result-wide v0

    return-wide v0
.end method

.method private static getTimestamp()J
    .locals 4

    .prologue
    .line 16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method private static getUptime()J
    .locals 4

    .prologue
    .line 37
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method private static readPreferences(Landroid/content/Context;)V
    .locals 4
    .param p0, "activity"    # Landroid/content/Context;

    .prologue
    .line 48
    const-string v1, "unbiasedTime"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 50
    .local v0, "prefs":Landroid/content/SharedPreferences;
    const-string v1, "timestamp"

    invoke-static {}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->getTimestamp()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    sput-wide v2, Lcom/vasilij/unbiasedtime/UnbiasedTime;->lastTimestamp:J

    .line 51
    const-string v1, "uptime"

    invoke-static {}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->getUptime()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    sput-wide v2, Lcom/vasilij/unbiasedtime/UnbiasedTime;->lastUptime:J

    .line 52
    const-string v1, "offset"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    sput-wide v2, Lcom/vasilij/unbiasedtime/UnbiasedTime;->lastOffset:J

    .line 53
    return-void
.end method

.method public static vtcOnSessionEnd(Landroid/content/Context;)V
    .locals 0
    .param p0, "activity"    # Landroid/content/Context;

    .prologue
    .line 70
    invoke-static {p0}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->writePreferences(Landroid/content/Context;)V

    .line 71
    return-void
.end method

.method public static vtcOnSessionStart(Landroid/content/Context;)V
    .locals 0
    .param p0, "activity"    # Landroid/content/Context;

    .prologue
    .line 66
    invoke-static {p0}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->readPreferences(Landroid/content/Context;)V

    .line 67
    return-void
.end method

.method public static vtcTimestampOffset()J
    .locals 2

    .prologue
    .line 74
    invoke-static {}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->getOffset()J

    move-result-wide v0

    return-wide v0
.end method

.method public static vtcUsingDeviceTime()Z
    .locals 1

    .prologue
    .line 78
    sget-boolean v0, Lcom/vasilij/unbiasedtime/UnbiasedTime;->usingDeviceTime:Z

    return v0
.end method

.method private static writePreferences(Landroid/content/Context;)V
    .locals 6
    .param p0, "activity"    # Landroid/content/Context;

    .prologue
    .line 56
    const-string v2, "unbiasedTime"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 57
    .local v1, "prefs":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 59
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "timestamp"

    invoke-static {}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->getTimestamp()J

    move-result-wide v4

    invoke-interface {v0, v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 60
    const-string v2, "uptime"

    invoke-static {}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->getUptime()J

    move-result-wide v4

    invoke-interface {v0, v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 61
    const-string v2, "offset"

    invoke-static {}, Lcom/vasilij/unbiasedtime/UnbiasedTime;->getOffset()J

    move-result-wide v4

    invoke-interface {v0, v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 62
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 63
    return-void
.end method

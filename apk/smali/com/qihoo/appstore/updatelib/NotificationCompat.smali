.class Lcom/qihoo/appstore/updatelib/NotificationCompat;
.super Ljava/lang/Object;
.source "NotificationCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qihoo/appstore/updatelib/NotificationCompat$Action;,
        Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;,
        Lcom/qihoo/appstore/updatelib/NotificationCompat$BigTextStyle;,
        Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;,
        Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;,
        Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;,
        Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplJellybean;,
        Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplIceCreamSandwich;,
        Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplHoneycomb;,
        Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplBase;,
        Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;
    }
.end annotation


# static fields
.field public static final FLAG_HIGH_PRIORITY:I = 0x80

.field private static final IMPL:Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;

.field public static final PRIORITY_DEFAULT:I = 0x0

.field public static final PRIORITY_HIGH:I = 0x1

.field public static final PRIORITY_LOW:I = -0x1

.field public static final PRIORITY_MAX:I = 0x2

.field public static final PRIORITY_MIN:I = -0x2


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 155
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    .line 156
    new-instance v0, Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplJellybean;

    invoke-direct {v0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplJellybean;-><init>()V

    sput-object v0, Lcom/qihoo/appstore/updatelib/NotificationCompat;->IMPL:Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;

    .line 164
    :goto_0
    return-void

    .line 157
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xe

    if-lt v0, v1, :cond_1

    .line 158
    new-instance v0, Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplIceCreamSandwich;

    invoke-direct {v0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplIceCreamSandwich;-><init>()V

    sput-object v0, Lcom/qihoo/appstore/updatelib/NotificationCompat;->IMPL:Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;

    goto :goto_0

    .line 159
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_2

    .line 160
    new-instance v0, Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplHoneycomb;

    invoke-direct {v0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplHoneycomb;-><init>()V

    sput-object v0, Lcom/qihoo/appstore/updatelib/NotificationCompat;->IMPL:Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;

    goto :goto_0

    .line 162
    :cond_2
    new-instance v0, Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplBase;

    invoke-direct {v0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImplBase;-><init>()V

    sput-object v0, Lcom/qihoo/appstore/updatelib/NotificationCompat;->IMPL:Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;

    goto :goto_0
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 820
    return-void
.end method

.method static synthetic access$000()Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;
    .locals 1

    .prologue
    .line 35
    sget-object v0, Lcom/qihoo/appstore/updatelib/NotificationCompat;->IMPL:Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;

    return-object v0
.end method

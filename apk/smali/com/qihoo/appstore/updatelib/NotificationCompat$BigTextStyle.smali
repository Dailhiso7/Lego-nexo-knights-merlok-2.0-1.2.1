.class public Lcom/qihoo/appstore/updatelib/NotificationCompat$BigTextStyle;
.super Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;
.source "NotificationCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qihoo/appstore/updatelib/NotificationCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BigTextStyle"
.end annotation


# instance fields
.field mBigText:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 724
    invoke-direct {p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;-><init>()V

    .line 725
    return-void
.end method

.method public constructor <init>(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)V
    .locals 0
    .param p1, "builder"    # Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .prologue
    .line 727
    invoke-direct {p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;-><init>()V

    .line 728
    invoke-virtual {p0, p1}, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigTextStyle;->setBuilder(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)V

    .line 729
    return-void
.end method


# virtual methods
.method public bigText(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$BigTextStyle;
    .locals 0
    .param p1, "cs"    # Ljava/lang/CharSequence;

    .prologue
    .line 754
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigTextStyle;->mBigText:Ljava/lang/CharSequence;

    .line 755
    return-object p0
.end method

.method public setBigContentTitle(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$BigTextStyle;
    .locals 0
    .param p1, "title"    # Ljava/lang/CharSequence;

    .prologue
    .line 736
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigTextStyle;->mBigContentTitle:Ljava/lang/CharSequence;

    .line 737
    return-object p0
.end method

.method public setSummaryText(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$BigTextStyle;
    .locals 1
    .param p1, "cs"    # Ljava/lang/CharSequence;

    .prologue
    .line 744
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigTextStyle;->mSummaryText:Ljava/lang/CharSequence;

    .line 745
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigTextStyle;->mSummaryTextSet:Z

    .line 746
    return-object p0
.end method

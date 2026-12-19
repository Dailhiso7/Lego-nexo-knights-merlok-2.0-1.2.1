.class public abstract Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;
.super Ljava/lang/Object;
.source "NotificationCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qihoo/appstore/updatelib/NotificationCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Style"
.end annotation


# instance fields
.field mBigContentTitle:Ljava/lang/CharSequence;

.field mBuilder:Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

.field mSummaryText:Ljava/lang/CharSequence;

.field mSummaryTextSet:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 607
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 612
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;->mSummaryTextSet:Z

    return-void
.end method


# virtual methods
.method public build()Landroid/app/Notification;
    .locals 2

    .prologue
    .line 624
    const/4 v0, 0x0

    .line 625
    .local v0, "notification":Landroid/app/Notification;
    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;->mBuilder:Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    if-eqz v1, :cond_0

    .line 626
    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;->mBuilder:Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    invoke-virtual {v1}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 628
    :cond_0
    return-object v0
.end method

.method public setBuilder(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)V
    .locals 1
    .param p1, "builder"    # Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .prologue
    .line 615
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;->mBuilder:Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    if-eq v0, p1, :cond_0

    .line 616
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;->mBuilder:Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 617
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;->mBuilder:Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    if-eqz v0, :cond_0

    .line 618
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;->mBuilder:Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    invoke-virtual {v0, p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setStyle(Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .line 621
    :cond_0
    return-void
.end method

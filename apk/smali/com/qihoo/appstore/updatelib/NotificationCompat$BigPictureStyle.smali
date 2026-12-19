.class public Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;
.super Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;
.source "NotificationCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qihoo/appstore/updatelib/NotificationCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BigPictureStyle"
.end annotation


# instance fields
.field mBigLargeIcon:Landroid/graphics/Bitmap;

.field mBigLargeIconSet:Z

.field mPicture:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 657
    invoke-direct {p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;-><init>()V

    .line 658
    return-void
.end method

.method public constructor <init>(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)V
    .locals 0
    .param p1, "builder"    # Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .prologue
    .line 660
    invoke-direct {p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;-><init>()V

    .line 661
    invoke-virtual {p0, p1}, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;->setBuilder(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)V

    .line 662
    return-void
.end method


# virtual methods
.method public bigLargeIcon(Landroid/graphics/Bitmap;)Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;
    .locals 1
    .param p1, "b"    # Landroid/graphics/Bitmap;

    .prologue
    .line 694
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;->mBigLargeIcon:Landroid/graphics/Bitmap;

    .line 695
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;->mBigLargeIconSet:Z

    .line 696
    return-object p0
.end method

.method public bigPicture(Landroid/graphics/Bitmap;)Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;
    .locals 0
    .param p1, "b"    # Landroid/graphics/Bitmap;

    .prologue
    .line 686
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;->mPicture:Landroid/graphics/Bitmap;

    .line 687
    return-object p0
.end method

.method public setBigContentTitle(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;
    .locals 0
    .param p1, "title"    # Ljava/lang/CharSequence;

    .prologue
    .line 669
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;->mBigContentTitle:Ljava/lang/CharSequence;

    .line 670
    return-object p0
.end method

.method public setSummaryText(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;
    .locals 1
    .param p1, "cs"    # Ljava/lang/CharSequence;

    .prologue
    .line 677
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;->mSummaryText:Ljava/lang/CharSequence;

    .line 678
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$BigPictureStyle;->mSummaryTextSet:Z

    .line 679
    return-object p0
.end method

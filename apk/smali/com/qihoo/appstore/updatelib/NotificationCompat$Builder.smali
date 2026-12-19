.class public Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
.super Ljava/lang/Object;
.source "NotificationCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qihoo/appstore/updatelib/NotificationCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field mActions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/qihoo/appstore/updatelib/NotificationCompat$Action;",
            ">;"
        }
    .end annotation
.end field

.field mContentInfo:Ljava/lang/CharSequence;

.field mContentIntent:Landroid/app/PendingIntent;

.field mContentText:Ljava/lang/CharSequence;

.field mContentTitle:Ljava/lang/CharSequence;

.field mContext:Landroid/content/Context;

.field mFullScreenIntent:Landroid/app/PendingIntent;

.field mLargeIcon:Landroid/graphics/Bitmap;

.field mNotification:Landroid/app/Notification;

.field mNumber:I

.field mPriority:I

.field mProgress:I

.field mProgressIndeterminate:Z

.field mProgressMax:I

.field mStyle:Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;

.field mSubText:Ljava/lang/CharSequence;

.field mTickerView:Landroid/widget/RemoteViews;

.field mUseChronometer:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 204
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mActions:Ljava/util/ArrayList;

    .line 206
    new-instance v0, Landroid/app/Notification;

    invoke-direct {v0}, Landroid/app/Notification;-><init>()V

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    .line 220
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mContext:Landroid/content/Context;

    .line 223
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Landroid/app/Notification;->when:J

    .line 224
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    const/4 v1, -0x1

    iput v1, v0, Landroid/app/Notification;->audioStreamType:I

    .line 225
    const/4 v0, 0x0

    iput v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mPriority:I

    .line 226
    return-void
.end method

.method private setFlag(IZ)V
    .locals 3
    .param p1, "mask"    # I
    .param p2, "value"    # Z

    .prologue
    .line 521
    if-eqz p2, :cond_0

    .line 522
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iget v1, v0, Landroid/app/Notification;->flags:I

    or-int/2addr v1, p1

    iput v1, v0, Landroid/app/Notification;->flags:I

    .line 526
    :goto_0
    return-void

    .line 524
    :cond_0
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iget v1, v0, Landroid/app/Notification;->flags:I

    xor-int/lit8 v2, p1, -0x1

    and-int/2addr v1, v2

    iput v1, v0, Landroid/app/Notification;->flags:I

    goto :goto_0
.end method


# virtual methods
.method public addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 2
    .param p1, "icon"    # I
    .param p2, "title"    # Ljava/lang/CharSequence;
    .param p3, "intent"    # Landroid/app/PendingIntent;

    .prologue
    .line 561
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mActions:Ljava/util/ArrayList;

    new-instance v1, Lcom/qihoo/appstore/updatelib/NotificationCompat$Action;

    invoke-direct {v1, p1, p2, p3}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Action;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 562
    return-object p0
.end method

.method public build()Landroid/app/Notification;
    .locals 1

    .prologue
    .line 596
    invoke-static {}, Lcom/qihoo/appstore/updatelib/NotificationCompat;->access$000()Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;->build(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method public getNotification()Landroid/app/Notification;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 588
    invoke-static {}, Lcom/qihoo/appstore/updatelib/NotificationCompat;->access$000()Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$NotificationCompatImpl;->build(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method public setAutoCancel(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "autoCancel"    # Z

    .prologue
    .line 498
    const/16 v0, 0x10

    invoke-direct {p0, v0, p1}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setFlag(IZ)V

    .line 499
    return-object p0
.end method

.method public setContent(Landroid/widget/RemoteViews;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "views"    # Landroid/widget/RemoteViews;

    .prologue
    .line 344
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput-object p1, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 345
    return-object p0
.end method

.method public setContentInfo(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 0
    .param p1, "info"    # Ljava/lang/CharSequence;

    .prologue
    .line 325
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mContentInfo:Ljava/lang/CharSequence;

    .line 326
    return-object p0
.end method

.method public setContentIntent(Landroid/app/PendingIntent;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 0
    .param p1, "intent"    # Landroid/app/PendingIntent;

    .prologue
    .line 357
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mContentIntent:Landroid/app/PendingIntent;

    .line 358
    return-object p0
.end method

.method public setContentText(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 0
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 293
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mContentText:Ljava/lang/CharSequence;

    .line 294
    return-object p0
.end method

.method public setContentTitle(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 0
    .param p1, "title"    # Ljava/lang/CharSequence;

    .prologue
    .line 285
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mContentTitle:Ljava/lang/CharSequence;

    .line 286
    return-object p0
.end method

.method public setDefaults(I)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 2
    .param p1, "defaults"    # I

    .prologue
    .line 513
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput p1, v0, Landroid/app/Notification;->defaults:I

    .line 514
    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_0

    .line 515
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iget v1, v0, Landroid/app/Notification;->flags:I

    or-int/lit8 v1, v1, 0x1

    iput v1, v0, Landroid/app/Notification;->flags:I

    .line 517
    :cond_0
    return-object p0
.end method

.method public setDeleteIntent(Landroid/app/PendingIntent;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "intent"    # Landroid/app/PendingIntent;

    .prologue
    .line 369
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput-object p1, v0, Landroid/app/Notification;->deleteIntent:Landroid/app/PendingIntent;

    .line 370
    return-object p0
.end method

.method public setFullScreenIntent(Landroid/app/PendingIntent;Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "intent"    # Landroid/app/PendingIntent;
    .param p2, "highPriority"    # Z

    .prologue
    .line 387
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mFullScreenIntent:Landroid/app/PendingIntent;

    .line 388
    const/16 v0, 0x80

    invoke-direct {p0, v0, p2}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setFlag(IZ)V

    .line 389
    return-object p0
.end method

.method public setLargeIcon(Landroid/graphics/Bitmap;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 0
    .param p1, "icon"    # Landroid/graphics/Bitmap;

    .prologue
    .line 416
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mLargeIcon:Landroid/graphics/Bitmap;

    .line 417
    return-object p0
.end method

.method public setLights(III)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 5
    .param p1, "argb"    # I
    .param p2, "onMs"    # I
    .param p3, "offMs"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 457
    iget-object v3, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput p1, v3, Landroid/app/Notification;->ledARGB:I

    .line 458
    iget-object v3, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput p2, v3, Landroid/app/Notification;->ledOnMS:I

    .line 459
    iget-object v3, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput p3, v3, Landroid/app/Notification;->ledOffMS:I

    .line 460
    iget-object v3, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iget v3, v3, Landroid/app/Notification;->ledOnMS:I

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iget v3, v3, Landroid/app/Notification;->ledOffMS:I

    if-eqz v3, :cond_0

    move v0, v1

    .line 461
    .local v0, "showLights":Z
    :goto_0
    iget-object v3, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iget-object v4, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iget v4, v4, Landroid/app/Notification;->flags:I

    and-int/lit8 v4, v4, -0x2

    if-eqz v0, :cond_1

    :goto_1
    or-int/2addr v1, v4

    iput v1, v3, Landroid/app/Notification;->flags:I

    .line 463
    return-object p0

    .end local v0    # "showLights":Z
    :cond_0
    move v0, v2

    .line 460
    goto :goto_0

    .restart local v0    # "showLights":Z
    :cond_1
    move v1, v2

    .line 461
    goto :goto_1
.end method

.method public setNumber(I)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 0
    .param p1, "number"    # I

    .prologue
    .line 317
    iput p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNumber:I

    .line 318
    return-object p0
.end method

.method public setOngoing(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "ongoing"    # Z

    .prologue
    .line 478
    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setFlag(IZ)V

    .line 479
    return-object p0
.end method

.method public setOnlyAlertOnce(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "onlyAlertOnce"    # Z

    .prologue
    .line 487
    const/16 v0, 0x8

    invoke-direct {p0, v0, p1}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->setFlag(IZ)V

    .line 488
    return-object p0
.end method

.method public setPriority(I)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 0
    .param p1, "pri"    # I

    .prologue
    .line 540
    iput p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mPriority:I

    .line 541
    return-object p0
.end method

.method public setProgress(IIZ)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 0
    .param p1, "max"    # I
    .param p2, "progress"    # I
    .param p3, "indeterminate"    # Z

    .prologue
    .line 334
    iput p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mProgressMax:I

    .line 335
    iput p2, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mProgress:I

    .line 336
    iput-boolean p3, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mProgressIndeterminate:Z

    .line 337
    return-object p0
.end method

.method public setSmallIcon(I)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "icon"    # I

    .prologue
    .line 261
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput p1, v0, Landroid/app/Notification;->icon:I

    .line 262
    return-object p0
.end method

.method public setSmallIcon(II)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "icon"    # I
    .param p2, "level"    # I

    .prologue
    .line 276
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput p1, v0, Landroid/app/Notification;->icon:I

    .line 277
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput p2, v0, Landroid/app/Notification;->iconLevel:I

    .line 278
    return-object p0
.end method

.method public setSound(Landroid/net/Uri;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 2
    .param p1, "sound"    # Landroid/net/Uri;

    .prologue
    .line 424
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput-object p1, v0, Landroid/app/Notification;->sound:Landroid/net/Uri;

    .line 425
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    const/4 v1, -0x1

    iput v1, v0, Landroid/app/Notification;->audioStreamType:I

    .line 426
    return-object p0
.end method

.method public setSound(Landroid/net/Uri;I)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "sound"    # Landroid/net/Uri;
    .param p2, "streamType"    # I

    .prologue
    .line 435
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput-object p1, v0, Landroid/app/Notification;->sound:Landroid/net/Uri;

    .line 436
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput p2, v0, Landroid/app/Notification;->audioStreamType:I

    .line 437
    return-object p0
.end method

.method public setStyle(Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "style"    # Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;

    .prologue
    .line 574
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mStyle:Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;

    if-eq v0, p1, :cond_0

    .line 575
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mStyle:Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;

    .line 576
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mStyle:Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;

    if-eqz v0, :cond_0

    .line 577
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mStyle:Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;

    invoke-virtual {v0, p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;->setBuilder(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)V

    .line 580
    :cond_0
    return-object p0
.end method

.method public setSubText(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 0
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 307
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mSubText:Ljava/lang/CharSequence;

    .line 308
    return-object p0
.end method

.method public setTicker(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "tickerText"    # Ljava/lang/CharSequence;

    .prologue
    .line 397
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput-object p1, v0, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    .line 398
    return-object p0
.end method

.method public setTicker(Ljava/lang/CharSequence;Landroid/widget/RemoteViews;)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "tickerText"    # Ljava/lang/CharSequence;
    .param p2, "views"    # Landroid/widget/RemoteViews;

    .prologue
    .line 407
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput-object p1, v0, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    .line 408
    iput-object p2, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mTickerView:Landroid/widget/RemoteViews;

    .line 409
    return-object p0
.end method

.method public setUsesChronometer(Z)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 0
    .param p1, "b"    # Z

    .prologue
    .line 249
    iput-boolean p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mUseChronometer:Z

    .line 250
    return-object p0
.end method

.method public setVibrate([J)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "pattern"    # [J

    .prologue
    .line 447
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput-object p1, v0, Landroid/app/Notification;->vibrate:[J

    .line 448
    return-object p0
.end method

.method public setWhen(J)Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;
    .locals 1
    .param p1, "when"    # J

    .prologue
    .line 233
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput-wide p1, v0, Landroid/app/Notification;->when:J

    .line 234
    return-object p0
.end method

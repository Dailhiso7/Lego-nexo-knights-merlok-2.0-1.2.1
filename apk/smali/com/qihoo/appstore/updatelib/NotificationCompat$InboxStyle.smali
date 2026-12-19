.class public Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;
.super Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;
.source "NotificationCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qihoo/appstore/updatelib/NotificationCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InboxStyle"
.end annotation


# instance fields
.field mTexts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 786
    invoke-direct {p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;-><init>()V

    .line 784
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;->mTexts:Ljava/util/ArrayList;

    .line 787
    return-void
.end method

.method public constructor <init>(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)V
    .locals 1
    .param p1, "builder"    # Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;

    .prologue
    .line 789
    invoke-direct {p0}, Lcom/qihoo/appstore/updatelib/NotificationCompat$Style;-><init>()V

    .line 784
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;->mTexts:Ljava/util/ArrayList;

    .line 790
    invoke-virtual {p0, p1}, Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;->setBuilder(Lcom/qihoo/appstore/updatelib/NotificationCompat$Builder;)V

    .line 791
    return-void
.end method


# virtual methods
.method public addLine(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;
    .locals 1
    .param p1, "cs"    # Ljava/lang/CharSequence;

    .prologue
    .line 815
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;->mTexts:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 816
    return-object p0
.end method

.method public setBigContentTitle(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;
    .locals 0
    .param p1, "title"    # Ljava/lang/CharSequence;

    .prologue
    .line 798
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;->mBigContentTitle:Ljava/lang/CharSequence;

    .line 799
    return-object p0
.end method

.method public setSummaryText(Ljava/lang/CharSequence;)Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;
    .locals 1
    .param p1, "cs"    # Ljava/lang/CharSequence;

    .prologue
    .line 806
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;->mSummaryText:Ljava/lang/CharSequence;

    .line 807
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$InboxStyle;->mSummaryTextSet:Z

    .line 808
    return-object p0
.end method

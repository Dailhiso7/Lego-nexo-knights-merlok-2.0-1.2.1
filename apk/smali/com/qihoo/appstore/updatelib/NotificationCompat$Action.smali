.class public Lcom/qihoo/appstore/updatelib/NotificationCompat$Action;
.super Ljava/lang/Object;
.source "NotificationCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qihoo/appstore/updatelib/NotificationCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Action"
.end annotation


# instance fields
.field public actionIntent:Landroid/app/PendingIntent;

.field public icon:I

.field public title:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V
    .locals 0
    .param p1, "icon_"    # I
    .param p2, "title_"    # Ljava/lang/CharSequence;
    .param p3, "intent_"    # Landroid/app/PendingIntent;

    .prologue
    .line 825
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 826
    iput p1, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Action;->icon:I

    .line 827
    iput-object p2, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Action;->title:Ljava/lang/CharSequence;

    .line 828
    iput-object p3, p0, Lcom/qihoo/appstore/updatelib/NotificationCompat$Action;->actionIntent:Landroid/app/PendingIntent;

    .line 829
    return-void
.end method

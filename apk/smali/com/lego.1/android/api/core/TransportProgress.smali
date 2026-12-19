.class public Lcom/lego/android/api/core/TransportProgress;
.super Ljava/lang/Object;
.source "TransportProgress.java"


# instance fields
.field public isAbleToShowProgress:Ljava/lang/Boolean;

.field public recievedContentLength:J

.field public totalContentLength:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/lego/android/api/core/TransportProgress;->isAbleToShowProgress:Ljava/lang/Boolean;

    .line 7
    return-void
.end method

.class Lcom/lego/android/sdk/activities/LEGOSDKWebView$2;
.super Ljava/util/TimerTask;
.source "LEGOSDKWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lego/android/sdk/activities/LEGOSDKWebView;->beginWaitAnimationTimers()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;


# direct methods
.method constructor <init>(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V
    .locals 0
    .param p1, "this$0"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    .prologue
    .line 201
    iput-object p1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$2;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 204
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$2;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    new-instance v1, Lcom/lego/android/sdk/activities/LEGOSDKWebView$2$1;

    invoke-direct {v1, p0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView$2$1;-><init>(Lcom/lego/android/sdk/activities/LEGOSDKWebView$2;)V

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 209
    return-void
.end method

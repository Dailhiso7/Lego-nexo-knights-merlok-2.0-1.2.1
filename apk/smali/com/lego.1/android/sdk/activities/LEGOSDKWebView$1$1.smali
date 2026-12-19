.class Lcom/lego/android/sdk/activities/LEGOSDKWebView$1$1;
.super Ljava/lang/Object;
.source "LEGOSDKWebView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;


# direct methods
.method constructor <init>(Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;)V
    .locals 0
    .param p1, "this$1"    # Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;

    .prologue
    .line 191
    iput-object p1, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$1$1;->this$1:Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 193
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$1$1;->this$1:Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;

    iget-object v0, v0, Lcom/lego/android/sdk/activities/LEGOSDKWebView$1;->this$0:Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-static {v0}, Lcom/lego/android/sdk/activities/LEGOSDKWebView;->access$000(Lcom/lego/android/sdk/activities/LEGOSDKWebView;)V

    .line 194
    return-void
.end method

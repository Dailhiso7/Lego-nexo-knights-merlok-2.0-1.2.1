.class public Lcom/lego/android/sdk/legoid/GenericWebview;
.super Ljava/lang/Object;
.source "GenericWebview.java"


# instance fields
.field private ctx:Landroid/content/Context;

.field private obs:Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "obs"    # Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/GenericWebview;->ctx:Landroid/content/Context;

    .line 24
    iput-object p2, p0, Lcom/lego/android/sdk/legoid/GenericWebview;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;

    .line 25
    return-void
.end method


# virtual methods
.method public presentGenericWebViewWithUrl(Ljava/lang/String;)V
    .locals 3
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 33
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/lego/android/sdk/legoid/GenericWebview;->ctx:Landroid/content/Context;

    const-class v2, Lcom/lego/android/sdk/activities/LEGOSDKWebView;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 34
    .local v0, "myIntent":Landroid/content/Intent;
    const-string v1, "path"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 35
    const-string v1, "workKey"

    const-string v2, "showGenericWebview"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 36
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v1

    iget-object v2, p0, Lcom/lego/android/sdk/legoid/GenericWebview;->obs:Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsGenericWebview(Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;)V

    .line 37
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/GenericWebview;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 38
    return-void
.end method

.class public Lcom/iperceptions/iperceptionssdk/NotificationReceiver;
.super Landroid/content/BroadcastReceiver;
.source "NotificationReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v5, 0x0

    .line 14
    const-string v4, "projectId"

    invoke-virtual {p2, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 15
    .local v2, "projectId":I
    if-lez v2, :cond_0

    .line 16
    new-instance v1, Lcom/iperceptions/iperceptionssdk/Config;

    invoke-direct {v1, p1}, Lcom/iperceptions/iperceptionssdk/Config;-><init>(Landroid/content/Context;)V

    .line 17
    .local v1, "config":Lcom/iperceptions/iperceptionssdk/Config;
    invoke-virtual {v1, v2, v5}, Lcom/iperceptions/iperceptionssdk/Config;->setPreferenceOpenSurveyDate(IZ)V

    .line 21
    .end local v1    # "config":Lcom/iperceptions/iperceptionssdk/Config;
    :cond_0
    const-string v4, "url"

    invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 22
    .local v3, "url":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 23
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 24
    .local v0, "browserIntent":Landroid/content/Intent;
    const/high16 v4, 0x10000000

    invoke-virtual {v0, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 25
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 27
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->removeFloatingButton()V

    .line 30
    .end local v0    # "browserIntent":Landroid/content/Intent;
    :cond_1
    return-void
.end method

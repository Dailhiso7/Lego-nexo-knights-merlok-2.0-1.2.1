.class Lcom/qihoo/appstore/updatelib/MultiIntentService$1;
.super Ljava/lang/Object;
.source "MultiIntentService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qihoo/appstore/updatelib/MultiIntentService;->onStart(Landroid/content/Intent;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qihoo/appstore/updatelib/MultiIntentService;

.field final synthetic val$intent:Landroid/content/Intent;

.field final synthetic val$startId:I


# direct methods
.method constructor <init>(Lcom/qihoo/appstore/updatelib/MultiIntentService;Landroid/content/Intent;I)V
    .locals 0

    .prologue
    .line 153
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->this$0:Lcom/qihoo/appstore/updatelib/MultiIntentService;

    iput-object p2, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->val$intent:Landroid/content/Intent;

    iput p3, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->val$startId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 157
    :try_start_0
    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->this$0:Lcom/qihoo/appstore/updatelib/MultiIntentService;

    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->val$intent:Landroid/content/Intent;

    invoke-virtual {v1, v2}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->onHandleIntent(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->this$0:Lcom/qihoo/appstore/updatelib/MultiIntentService;

    iget v2, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->val$startId:I

    invoke-virtual {v1, v2}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->stopSelf(I)V

    .line 163
    :goto_0
    return-void

    .line 158
    :catch_0
    move-exception v0

    .line 159
    .local v0, "e":Ljava/lang/Throwable;
    :try_start_1
    const-string v1, "MultiIntentService"

    const-string v2, "onHandleIntent"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 161
    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->this$0:Lcom/qihoo/appstore/updatelib/MultiIntentService;

    iget v2, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->val$startId:I

    invoke-virtual {v1, v2}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->stopSelf(I)V

    goto :goto_0

    .end local v0    # "e":Ljava/lang/Throwable;
    :catchall_0
    move-exception v1

    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->this$0:Lcom/qihoo/appstore/updatelib/MultiIntentService;

    iget v3, p0, Lcom/qihoo/appstore/updatelib/MultiIntentService$1;->val$startId:I

    invoke-virtual {v2, v3}, Lcom/qihoo/appstore/updatelib/MultiIntentService;->stopSelf(I)V

    throw v1
.end method

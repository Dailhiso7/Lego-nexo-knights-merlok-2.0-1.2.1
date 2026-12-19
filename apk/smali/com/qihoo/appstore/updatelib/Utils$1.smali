.class final Lcom/qihoo/appstore/updatelib/Utils$1;
.super Ljava/lang/Thread;
.source "Utils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qihoo/appstore/updatelib/Utils;->logForIntent(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$info:Lcom/qihoo/appstore/updatelib/AppInfo;

.field final synthetic val$param:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 67
    iput-object p1, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$info:Lcom/qihoo/appstore/updatelib/AppInfo;

    iput-object p3, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$param:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .prologue
    .line 71
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "http://s.360.cn/appstore/info.htm?"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    .local v3, "sb":Ljava/lang/StringBuilder;
    iget-object v4, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$context:Landroid/content/Context;

    invoke-static {v4}, Lcom/qihoo/appstore/updatelib/Utils;->getIMEI(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 74
    .local v1, "imei":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 75
    const-string v4, "m="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    :cond_0
    iget-object v4, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$context:Landroid/content/Context;

    invoke-static {v4}, Lcom/qihoo/appstore/updatelib/Utils;->getIMEI2(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 78
    .local v2, "imei2":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 79
    const-string v4, "&m2="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    :cond_1
    const-string v4, "&chpart="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$info:Lcom/qihoo/appstore/updatelib/AppInfo;

    iget-object v5, v5, Lcom/qihoo/appstore/updatelib/AppInfo;->appstoreChannelName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    iget-object v4, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$param:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 83
    iget-object v4, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$param:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    :cond_2
    const-string v4, "&package="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    const-string v4, "&os="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 87
    const-string v4, "&sdk_version="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "2.0.9"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    const-string v4, "&apk_version="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$context:Landroid/content/Context;

    iget-object v6, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/qihoo/appstore/updatelib/Utils;->getVersionCode(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 90
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isTestMode()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 91
    const-string v4, "&param=1&testmode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->getTestMode()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 93
    :cond_3
    iget-object v4, p0, Lcom/qihoo/appstore/updatelib/Utils$1;->val$context:Landroid/content/Context;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/qihoo/appstore/updatelib/HttpHelper;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    .end local v1    # "imei":Ljava/lang/String;
    .end local v2    # "imei2":Ljava/lang/String;
    .end local v3    # "sb":Ljava/lang/StringBuilder;
    :goto_0
    return-void

    .line 94
    :catch_0
    move-exception v0

    .line 95
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

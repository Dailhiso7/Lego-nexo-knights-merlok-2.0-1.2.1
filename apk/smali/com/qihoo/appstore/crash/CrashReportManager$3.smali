.class Lcom/qihoo/appstore/crash/CrashReportManager$3;
.super Ljava/lang/Object;
.source "CrashReportManager.java"

# interfaces
.implements Lcom/qihoo/appstore/crash/MultipartUtility$UploadCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qihoo/appstore/crash/CrashReportManager;->postNew(Ljava/io/File;Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qihoo/appstore/crash/CrashReportManager;

.field final synthetic val$s:[Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/qihoo/appstore/crash/CrashReportManager;[Ljava/io/File;)V
    .locals 0

    .prologue
    .line 132
    iput-object p1, p0, Lcom/qihoo/appstore/crash/CrashReportManager$3;->this$0:Lcom/qihoo/appstore/crash/CrashReportManager;

    iput-object p2, p0, Lcom/qihoo/appstore/crash/CrashReportManager$3;->val$s:[Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinish(Ljava/lang/String;Z)V
    .locals 8
    .param p1, "response"    # Ljava/lang/String;
    .param p2, "success"    # Z

    .prologue
    const/4 v4, 0x0

    .line 135
    const/4 v1, 0x0

    .line 136
    .local v1, "jsonSuccess":Z
    const/4 v2, 0x0

    .line 138
    .local v2, "object":Lorg/json/JSONObject;
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v2    # "object":Lorg/json/JSONObject;
    .local v3, "object":Lorg/json/JSONObject;
    move-object v2, v3

    .line 142
    .end local v3    # "object":Lorg/json/JSONObject;
    .restart local v2    # "object":Lorg/json/JSONObject;
    :goto_0
    if-eqz v2, :cond_0

    .line 143
    const-string v5, "errno"

    const-string v6, "-1"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "0"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 144
    const/4 v1, 0x1

    .line 147
    :cond_0
    iget-object v5, p0, Lcom/qihoo/appstore/crash/CrashReportManager$3;->this$0:Lcom/qihoo/appstore/crash/CrashReportManager;

    iget-object v6, p0, Lcom/qihoo/appstore/crash/CrashReportManager$3;->this$0:Lcom/qihoo/appstore/crash/CrashReportManager;

    invoke-static {v6}, Lcom/qihoo/appstore/crash/CrashReportManager;->access$000(Lcom/qihoo/appstore/crash/CrashReportManager;)Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/qihoo/appstore/crash/CrashReportManager$3;->val$s:[Ljava/io/File;

    aget-object v7, v7, v4

    if-eqz p2, :cond_1

    if-eqz v1, :cond_1

    const/4 v4, 0x1

    :cond_1
    invoke-static {v5, v6, v7, v4}, Lcom/qihoo/appstore/crash/CrashReportManager;->access$300(Lcom/qihoo/appstore/crash/CrashReportManager;Landroid/content/Context;Ljava/io/File;Z)V

    .line 148
    return-void

    .line 139
    :catch_0
    move-exception v0

    .line 140
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0
.end method

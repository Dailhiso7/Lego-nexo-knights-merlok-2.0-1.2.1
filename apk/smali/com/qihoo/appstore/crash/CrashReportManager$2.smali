.class Lcom/qihoo/appstore/crash/CrashReportManager$2;
.super Landroid/os/AsyncTask;
.source "CrashReportManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qihoo/appstore/crash/CrashReportManager;->postCrashFile()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qihoo/appstore/crash/CrashReportManager;


# direct methods
.method constructor <init>(Lcom/qihoo/appstore/crash/CrashReportManager;)V
    .locals 0

    .prologue
    .line 37
    iput-object p1, p0, Lcom/qihoo/appstore/crash/CrashReportManager$2;->this$0:Lcom/qihoo/appstore/crash/CrashReportManager;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "x0"    # [Ljava/lang/Object;

    .prologue
    .line 37
    check-cast p1, [Ljava/lang/Void;

    .end local p1    # "x0":[Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/qihoo/appstore/crash/CrashReportManager$2;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 3
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 40
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/qihoo/appstore/crash/CrashReportManager$2;->this$0:Lcom/qihoo/appstore/crash/CrashReportManager;

    invoke-static {v1}, Lcom/qihoo/appstore/crash/CrashReportManager;->access$000(Lcom/qihoo/appstore/crash/CrashReportManager;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UpdateLib/CrashLog"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    .local v0, "logDir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 42
    iget-object v1, p0, Lcom/qihoo/appstore/crash/CrashReportManager$2;->this$0:Lcom/qihoo/appstore/crash/CrashReportManager;

    iget-object v2, p0, Lcom/qihoo/appstore/crash/CrashReportManager$2;->this$0:Lcom/qihoo/appstore/crash/CrashReportManager;

    invoke-static {v2}, Lcom/qihoo/appstore/crash/CrashReportManager;->access$000(Lcom/qihoo/appstore/crash/CrashReportManager;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/qihoo/appstore/crash/CrashReportManager;->access$100(Lcom/qihoo/appstore/crash/CrashReportManager;Landroid/content/Context;Ljava/io/File;)V

    .line 44
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 37
    check-cast p1, Ljava/lang/Void;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/qihoo/appstore/crash/CrashReportManager$2;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 2
    .param p1, "aVoid"    # Ljava/lang/Void;

    .prologue
    .line 49
    iget-object v0, p0, Lcom/qihoo/appstore/crash/CrashReportManager$2;->this$0:Lcom/qihoo/appstore/crash/CrashReportManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qihoo/appstore/crash/CrashReportManager;->access$202(Lcom/qihoo/appstore/crash/CrashReportManager;Z)Z

    .line 50
    return-void
.end method

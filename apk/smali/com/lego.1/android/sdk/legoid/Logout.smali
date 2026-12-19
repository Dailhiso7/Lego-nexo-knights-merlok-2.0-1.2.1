.class public Lcom/lego/android/sdk/legoid/Logout;
.super Ljava/lang/Object;
.source "Logout.java"

# interfaces
.implements Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;


# instance fields
.field private ctx:Landroid/content/Context;

.field private legoHttpHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

.field private logoutURL:Ljava/lang/String;

.field private observer:Lcom/lego/android/sdk/legoid/Interfaces/ILogout;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/lego/android/sdk/legoid/Interfaces/ILogout;)V
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "obs"    # Lcom/lego/android/sdk/legoid/Interfaces/ILogout;

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/Logout;->ctx:Landroid/content/Context;

    .line 36
    sget-object v0, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 38
    .local v0, "experience":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/sdk/core/CoreSettings;->getInstance()Lcom/lego/android/sdk/core/CoreSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/sdk/core/CoreSettings;->isEndpointReady()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 40
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v1

    const-string v2, "LogoutUrl"

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/legoid/Logout;->logoutURL:Ljava/lang/String;

    .line 42
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    .line 44
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/Logout;->logoutURL:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/legoid/Logout;->logoutURL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/legoid/Logout;->logoutURL:Ljava/lang/String;

    .line 59
    :cond_0
    :goto_0
    iput-object p2, p0, Lcom/lego/android/sdk/legoid/Logout;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ILogout;

    .line 60
    return-void

    .line 50
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/legoid/Logout;->logoutURL:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/legoid/Logout;->logoutURL:Ljava/lang/String;

    goto :goto_0

    .line 56
    :cond_2
    const-string v1, "LogOut"

    const-string v2, "Endpoint is not ready"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 67
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Logout;->legoHttpHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Logout;->legoHttpHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Logout;->legoHttpHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->PENDING:Landroid/os/AsyncTask$Status;

    if-ne v0, v1, :cond_1

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Logout;->legoHttpHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->cancel(Z)Z

    .line 69
    :cond_1
    return-void
.end method

.method public executeRequest()V
    .locals 4

    .prologue
    .line 76
    new-instance v0, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    iget-object v1, p0, Lcom/lego/android/sdk/legoid/Logout;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/lego/android/sdk/legoid/Logout;->logoutURL:Ljava/lang/String;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;-><init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v0, p0, Lcom/lego/android/sdk/legoid/Logout;->legoHttpHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    .line 77
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Logout;->legoHttpHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 78
    return-void
.end method

.method public onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "errorMessage"    # Ljava/lang/String;

    .prologue
    .line 82
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Logout;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ILogout;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/legoid/Interfaces/ILogout;->onLEGOIdLogOutRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 83
    return-void
.end method

.method public onNotifyCallerOnPostExecute([B)V
    .locals 3
    .param p1, "arg0"    # [B

    .prologue
    .line 93
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    :goto_0
    iget-object v1, p0, Lcom/lego/android/sdk/legoid/Logout;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ILogout;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lcom/lego/android/sdk/legoid/Interfaces/ILogout;->onLEGOIdLogOutComplete(Z)V

    .line 98
    return-void

    .line 94
    :catch_0
    move-exception v0

    .line 95
    .local v0, "e1":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0
.end method

.method public onNotifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 87
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/Logout;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ILogout;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/legoid/Interfaces/ILogout;->onLEGOIdLogOutRequestCancelled(Ljava/lang/Boolean;)V

    .line 88
    return-void
.end method

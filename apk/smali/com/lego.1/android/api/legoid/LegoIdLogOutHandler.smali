.class public Lcom/lego/android/api/legoid/LegoIdLogOutHandler;
.super Ljava/lang/Object;
.source "LegoIdLogOutHandler.java"

# interfaces
.implements Lcom/lego/android/api/core/IAsyncCaller;


# instance fields
.field private ctx:Landroid/content/Context;

.field private legoHttpHandler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

.field private logoutURL:Ljava/lang/String;

.field private observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;)V
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->ctx:Landroid/content/Context;

    .line 36
    sget-object v0, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 38
    .local v0, "experience":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/api/core/CoreSettings;->getInstance()Lcom/lego/android/api/core/CoreSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lego/android/api/core/CoreSettings;->isEndpointReady()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 40
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v1

    const-string v2, "LogoutUrl"

    invoke-virtual {v1, v2}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->logoutURL:Ljava/lang/String;

    .line 42
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 44
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->logoutURL:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 46
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->logoutURL:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "&experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->logoutURL:Ljava/lang/String;

    .line 59
    :cond_0
    :goto_0
    iput-object p2, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;

    .line 60
    return-void

    .line 50
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->logoutURL:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "?experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->logoutURL:Ljava/lang/String;

    goto :goto_0

    .line 56
    :cond_2
    const-string v1, "LegoIdLogOutHandler"

    const-string v2, "Endpoint is not ready"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method


# virtual methods
.method public LegoIdPerformLogOut()V
    .locals 4

    .prologue
    .line 67
    new-instance v0, Lcom/lego/android/api/core/LegoHTTPGetHandler;

    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->logoutURL:Ljava/lang/String;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/lego/android/api/core/LegoHTTPGetHandler;-><init>(Lcom/lego/android/api/core/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->legoHttpHandler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    .line 68
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->legoHttpHandler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/lego/android/api/core/LegoHTTPGetHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 69
    return-void
.end method

.method public cancelRequest()V
    .locals 2

    .prologue
    .line 73
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->legoHttpHandler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->legoHttpHandler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    invoke-virtual {v0}, Lcom/lego/android/api/core/LegoHTTPGetHandler;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->legoHttpHandler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    invoke-virtual {v0}, Lcom/lego/android/api/core/LegoHTTPGetHandler;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->PENDING:Landroid/os/AsyncTask$Status;

    if-ne v0, v1, :cond_1

    .line 74
    :cond_0
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->legoHttpHandler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/api/core/LegoHTTPGetHandler;->cancel(Z)Z

    .line 75
    :cond_1
    return-void
.end method

.method public executeRequest()V
    .locals 0

    .prologue
    .line 79
    invoke-virtual {p0}, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->LegoIdPerformLogOut()V

    .line 80
    return-void
.end method

.method public notifyCallerOnConnectionFailure(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 5
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "errorMessage"    # Ljava/lang/String;

    .prologue
    .line 85
    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->ctx:Landroid/content/Context;

    const-string v3, "COOKIES"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 86
    .local v1, "sharedpreferences":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 87
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "LEGOIDCookies"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 88
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 90
    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;

    invoke-interface {v2, p1, p2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;->onLEGOIDLogOutRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V

    .line 91
    return-void
.end method

.method public notifyCallerOnPostExecute([B)V
    .locals 5
    .param p1, "arg0"    # [B

    .prologue
    .line 100
    const/4 v1, 0x0

    .line 102
    .local v1, "str":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, p1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v1    # "str":Ljava/lang/String;
    .local v2, "str":Ljava/lang/String;
    move-object v1, v2

    .line 106
    .end local v2    # "str":Ljava/lang/String;
    .restart local v1    # "str":Ljava/lang/String;
    :goto_0
    iget-object v3, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;

    const/4 v4, 0x1

    invoke-interface {v3, v4}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;->onLEGOIdLogOutComplete(Z)V

    .line 107
    return-void

    .line 103
    :catch_0
    move-exception v0

    .line 104
    .local v0, "e1":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0
.end method

.method public notifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 95
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;->onLEGOIDLogOutRequestCancelled(Ljava/lang/Boolean;)V

    .line 96
    return-void
.end method

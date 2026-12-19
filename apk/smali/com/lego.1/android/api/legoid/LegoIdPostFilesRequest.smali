.class public Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;
.super Ljava/lang/Object;
.source "LegoIdPostFilesRequest.java"

# interfaces
.implements Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;


# instance fields
.field private context:Landroid/content/Context;

.field private getVars:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;"
        }
    .end annotation
.end field

.field private legoHttpPostMultipartHandler:Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;

.field private observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;

.field private projectFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/lego/android/api/core/ProjectFile;",
            ">;"
        }
    .end annotation
.end field

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;",
            "Ljava/util/List",
            "<",
            "Lcom/lego/android/api/core/ProjectFile;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 26
    .local p4, "getVars":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    .local p5, "projectFiles":Ljava/util/List;, "Ljava/util/List<Lcom/lego/android/api/core/ProjectFile;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;

    .line 29
    iput-object p2, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->context:Landroid/content/Context;

    .line 30
    iput-object p3, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->url:Ljava/lang/String;

    .line 31
    iput-object p4, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->getVars:Ljava/util/List;

    .line 32
    iput-object p5, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->projectFiles:Ljava/util/List;

    .line 33
    return-void
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 37
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->legoHttpPostMultipartHandler:Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;

    if-eqz v0, :cond_0

    .line 38
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->legoHttpPostMultipartHandler:Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->cancel(Z)Z

    .line 39
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 7

    .prologue
    .line 43
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->url:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 45
    const-string v0, "LegoIdRequest"

    const-string v1, "Url path is malformed!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    :goto_0
    return-void

    .line 49
    :cond_0
    sget-object v6, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 51
    .local v6, "experience":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    if-eqz v6, :cond_1

    .line 53
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->url:Ljava/lang/String;

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->url:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "&experience="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->url:Ljava/lang/String;

    .line 63
    :cond_1
    :goto_1
    new-instance v0, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->url:Ljava/lang/String;

    iget-object v4, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->getVars:Ljava/util/List;

    iget-object v5, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->projectFiles:Ljava/util/List;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;-><init>(Lcom/lego/android/api/core/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->legoHttpPostMultipartHandler:Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;

    .line 64
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->legoHttpPostMultipartHandler:Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/lego/android/api/core/LegoHTTPPostMultipartHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 60
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->url:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "?experience="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->url:Ljava/lang/String;

    goto :goto_1
.end method

.method public notifyCallerOnConnectionFailure(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "connectionErrors"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "errorMsg"    # Ljava/lang/String;

    .prologue
    .line 69
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;->onLEGOIDPostFilesRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V

    .line 70
    return-void
.end method

.method public notifyCallerOnPostExecute([B)V
    .locals 1
    .param p1, "arg0"    # [B

    .prologue
    .line 77
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;

    invoke-interface {v0, p1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;->onLEGOIdPostFilesComplete([B)V

    .line 78
    return-void
.end method

.method public notifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 1
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "currentProgressInPercent"    # I

    .prologue
    .line 81
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;->onLEGOIDPostFilesRequestProgressUpdate(Ljava/lang/Boolean;I)V

    .line 82
    return-void
.end method

.method public notifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 73
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;->onLEGOIDPostFilesRequestCancelled(Ljava/lang/Boolean;)V

    .line 74
    return-void
.end method

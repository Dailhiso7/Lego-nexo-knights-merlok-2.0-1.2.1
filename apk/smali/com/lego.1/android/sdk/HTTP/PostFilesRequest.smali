.class public Lcom/lego/android/sdk/HTTP/PostFilesRequest;
.super Ljava/lang/Object;
.source "PostFilesRequest.java"

# interfaces
.implements Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;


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

.field private legoHttpPostMultipartHandler:Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;

.field private observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;

.field private projectFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/lego/android/sdk/core/ProjectFile;",
            ">;"
        }
    .end annotation
.end field

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;",
            "Ljava/util/List",
            "<",
            "Lcom/lego/android/sdk/core/ProjectFile;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 34
    .local p4, "postVars":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    .local p5, "projectFiles":Ljava/util/List;, "Ljava/util/List<Lcom/lego/android/sdk/core/ProjectFile;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;

    .line 36
    iput-object p2, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->context:Landroid/content/Context;

    .line 37
    iput-object p3, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->url:Ljava/lang/String;

    .line 38
    iput-object p4, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->getVars:Ljava/util/List;

    .line 39
    iput-object p5, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->projectFiles:Ljava/util/List;

    .line 40
    return-void
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 47
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->legoHttpPostMultipartHandler:Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;

    if-eqz v0, :cond_0

    .line 48
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->legoHttpPostMultipartHandler:Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->cancel(Z)Z

    .line 49
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 7

    .prologue
    .line 56
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->url:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 58
    const-string v0, "LegoIdRequest"

    const-string v1, "Url path is malformed!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    :goto_0
    return-void

    .line 62
    :cond_0
    sget-object v6, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 64
    .local v6, "experience":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1

    .line 66
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->url:Ljava/lang/String;

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&experience="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->url:Ljava/lang/String;

    .line 76
    :cond_1
    :goto_1
    new-instance v0, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->url:Ljava/lang/String;

    iget-object v4, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->getVars:Ljava/util/List;

    iget-object v5, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->projectFiles:Ljava/util/List;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;-><init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    iput-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->legoHttpPostMultipartHandler:Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;

    .line 77
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->legoHttpPostMultipartHandler:Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPPostMultipartHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 73
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?experience="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->url:Ljava/lang/String;

    goto :goto_1
.end method

.method public onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "connectionErrors"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "errorMsg"    # Ljava/lang/String;

    .prologue
    .line 82
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;->onLEGOIDPostFilesRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 83
    return-void
.end method

.method public onNotifyCallerOnPostExecute([B)V
    .locals 1
    .param p1, "arg0"    # [B

    .prologue
    .line 90
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;

    invoke-interface {v0, p1}, Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;->onLEGOIdPostFilesComplete([B)V

    .line 91
    return-void
.end method

.method public onNotifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 1
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "currentProgressInPercent"    # I

    .prologue
    .line 94
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;->onLEGOIDPostFilesRequestProgressUpdate(Ljava/lang/Boolean;I)V

    .line 95
    return-void
.end method

.method public onNotifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 86
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;->onLEGOIDPostFilesRequestCancelled(Ljava/lang/Boolean;)V

    .line 87
    return-void
.end method

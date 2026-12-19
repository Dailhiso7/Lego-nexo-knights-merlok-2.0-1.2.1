.class public Lcom/lego/android/sdk/HTTP/PostRequest;
.super Ljava/lang/Object;
.source "PostRequest.java"

# interfaces
.implements Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;


# instance fields
.field private contentType:Ljava/lang/String;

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

.field private legoHttpPostHandler:Lcom/lego/android/sdk/core/LegoHTTPPostHandler;

.field private observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .param p4, "contentType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lorg/apache/http/NameValuePair;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 25
    .local p5, "getVars":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;

    .line 27
    iput-object p2, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->context:Landroid/content/Context;

    .line 28
    iput-object p3, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->url:Ljava/lang/String;

    .line 29
    iput-object p4, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->contentType:Ljava/lang/String;

    .line 30
    iput-object p5, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->getVars:Ljava/util/List;

    .line 31
    return-void
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 35
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->legoHttpPostHandler:Lcom/lego/android/sdk/core/LegoHTTPPostHandler;

    if-eqz v0, :cond_0

    .line 36
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->legoHttpPostHandler:Lcom/lego/android/sdk/core/LegoHTTPPostHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPPostHandler;->cancel(Z)Z

    .line 37
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 5

    .prologue
    .line 41
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->url:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 43
    const-string v1, "LegoIdRequest"

    const-string v2, "Url path is malformed!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    :goto_0
    return-void

    .line 47
    :cond_0
    sget-object v0, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 49
    .local v0, "experience":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    .line 51
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->url:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->url:Ljava/lang/String;

    .line 61
    :cond_1
    :goto_1
    new-instance v1, Lcom/lego/android/sdk/core/LegoHTTPPostHandler;

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->url:Ljava/lang/String;

    iget-object v4, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->getVars:Ljava/util/List;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/lego/android/sdk/core/LegoHTTPPostHandler;-><init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v1, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->legoHttpPostHandler:Lcom/lego/android/sdk/core/LegoHTTPPostHandler;

    .line 62
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->legoHttpPostHandler:Lcom/lego/android/sdk/core/LegoHTTPPostHandler;

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->contentType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoHTTPPostHandler;->SetContentType(Ljava/lang/String;)V

    .line 63
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->legoHttpPostHandler:Lcom/lego/android/sdk/core/LegoHTTPPostHandler;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoHTTPPostHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 58
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->url:Ljava/lang/String;

    goto :goto_1
.end method

.method public onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "connectionErrors"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "errorMsg"    # Ljava/lang/String;

    .prologue
    .line 70
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;->onLEGOIDPostRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 71
    return-void
.end method

.method public onNotifyCallerOnPostExecute([B)V
    .locals 1
    .param p1, "arg0"    # [B

    .prologue
    .line 79
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;

    invoke-interface {v0, p1}, Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;->onLEGOIdPostRequestComplete([B)V

    .line 80
    return-void
.end method

.method public onNotifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 1
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "currentProgressInPercent"    # I

    .prologue
    .line 83
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;->onLEGOIDPostRequestProgressUpdate(Ljava/lang/Boolean;I)V

    .line 85
    return-void
.end method

.method public onNotifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 75
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;->onLEGOIDPostRequestCancelled(Ljava/lang/Boolean;)V

    .line 76
    return-void
.end method

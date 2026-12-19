.class public Lcom/lego/android/sdk/HTTP/PostByteDataRequest;
.super Ljava/lang/Object;
.source "PostByteDataRequest.java"

# interfaces
.implements Lcom/lego/android/sdk/core/interfaces/IAsyncCallerWithProgressUpdate;


# instance fields
.field private byteData:[B

.field private contentType:Ljava/lang/String;

.field private context:Landroid/content/Context;

.field private legoHttpPostByteDataHandler:Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;

.field private observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .param p4, "contentType"    # Ljava/lang/String;
    .param p5, "bytedata"    # [B

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;

    .line 34
    iput-object p2, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->context:Landroid/content/Context;

    .line 35
    iput-object p3, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->url:Ljava/lang/String;

    .line 36
    iput-object p4, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->contentType:Ljava/lang/String;

    .line 37
    iput-object p5, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->byteData:[B

    .line 38
    return-void
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 44
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->legoHttpPostByteDataHandler:Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;

    if-eqz v0, :cond_0

    .line 45
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->legoHttpPostByteDataHandler:Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->cancel(Z)Z

    .line 46
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 5

    .prologue
    .line 52
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->url:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 54
    const-string v1, "LegoIdRequest"

    const-string v2, "Url path is malformed!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    :goto_0
    return-void

    .line 58
    :cond_0
    sget-object v0, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 60
    .local v0, "experience":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    .line 62
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->url:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->url:Ljava/lang/String;

    .line 72
    :cond_1
    :goto_1
    new-instance v1, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->url:Ljava/lang/String;

    iget-object v4, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->byteData:[B

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;-><init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;[B)V

    iput-object v1, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->legoHttpPostByteDataHandler:Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;

    .line 73
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->legoHttpPostByteDataHandler:Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->contentType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->SetContentType(Ljava/lang/String;)V

    .line 74
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->legoHttpPostByteDataHandler:Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;

    const/4 v2, 0x0

    new-array v2, v2, [[B

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoHTTPPostByteDataHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 69
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->url:Ljava/lang/String;

    goto :goto_1
.end method

.method public onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "connectionErrors"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "errorMsg"    # Ljava/lang/String;

    .prologue
    .line 80
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;->onLEGOIDPostByteDataRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 82
    return-void
.end method

.method public onNotifyCallerOnPostExecute([B)V
    .locals 1
    .param p1, "arg0"    # [B

    .prologue
    .line 85
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;

    invoke-interface {v0, p1}, Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;->onLEGOIdPostByteDataComplete([B)V

    .line 87
    return-void
.end method

.method public onNotifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 1
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "currentProgressInPercent"    # I

    .prologue
    .line 95
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;->onLEGOIDPostByteDataProgressUpdate(Ljava/lang/Boolean;I)V

    .line 96
    return-void
.end method

.method public onNotifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 90
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;->onLEGOIDPostByteDataRequestCancelled(Ljava/lang/Boolean;)V

    .line 92
    return-void
.end method

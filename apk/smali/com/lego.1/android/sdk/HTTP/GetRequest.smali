.class public Lcom/lego/android/sdk/HTTP/GetRequest;
.super Ljava/lang/Object;
.source "GetRequest.java"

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

.field private legoHttpGetHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

.field private observer:Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .param p4, "contentType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;",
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
    .line 33
    .local p5, "getVars":Ljava/util/List;, "Ljava/util/List<Lorg/apache/http/NameValuePair;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;

    .line 35
    iput-object p2, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->context:Landroid/content/Context;

    .line 36
    iput-object p3, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->url:Ljava/lang/String;

    .line 37
    iput-object p4, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->contentType:Ljava/lang/String;

    .line 38
    iput-object p5, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->getVars:Ljava/util/List;

    .line 39
    return-void
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 46
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->legoHttpGetHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    if-eqz v0, :cond_0

    .line 47
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->legoHttpGetHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->cancel(Z)Z

    .line 48
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 5

    .prologue
    .line 55
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->url:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 57
    const-string v1, "LegoIdRequest"

    const-string v2, "Url path is malformed!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    :goto_0
    return-void

    .line 61
    :cond_0
    sget-object v0, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 63
    .local v0, "experience":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    .line 65
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->url:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->url:Ljava/lang/String;

    .line 75
    :cond_1
    :goto_1
    new-instance v1, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->url:Ljava/lang/String;

    iget-object v4, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->getVars:Ljava/util/List;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;-><init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v1, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->legoHttpGetHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    .line 76
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->legoHttpGetHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->contentType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->SetContentType(Ljava/lang/String;)V

    .line 77
    iget-object v1, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->legoHttpGetHandler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 72
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?experience="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->url:Ljava/lang/String;

    goto :goto_1
.end method

.method public onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "connectionErrors"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "errorMsg"    # Ljava/lang/String;

    .prologue
    .line 84
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;->onLEGOIDGetRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 85
    return-void
.end method

.method public onNotifyCallerOnPostExecute([B)V
    .locals 1
    .param p1, "arg0"    # [B

    .prologue
    .line 93
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;

    invoke-interface {v0, p1}, Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;->onLEGOIdGetComplete([B)V

    .line 94
    return-void
.end method

.method public onNotifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 1
    .param p1, "arg0"    # Ljava/lang/Boolean;
    .param p2, "arg1"    # I

    .prologue
    .line 98
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;->onLEGOIDGetRequestProgressUpdate(Ljava/lang/Boolean;I)V

    .line 100
    return-void
.end method

.method public onNotifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 89
    iget-object v0, p0, Lcom/lego/android/sdk/HTTP/GetRequest;->observer:Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;->onLEGOIDGetRequestCancelled(Ljava/lang/Boolean;)V

    .line 90
    return-void
.end method

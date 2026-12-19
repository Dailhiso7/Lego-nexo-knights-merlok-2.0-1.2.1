.class public Lcom/lego/android/api/legoid/LegoIdPostRequest;
.super Ljava/lang/Object;
.source "LegoIdPostRequest.java"

# interfaces
.implements Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;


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

.field private legoHttpPostHandler:Lcom/lego/android/api/core/LegoHTTPPostHandler;

.field private observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .param p4, "contentType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;",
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

    .line 27
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;

    .line 28
    iput-object p2, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->context:Landroid/content/Context;

    .line 29
    iput-object p3, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->url:Ljava/lang/String;

    .line 30
    iput-object p4, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->contentType:Ljava/lang/String;

    .line 31
    iput-object p5, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->getVars:Ljava/util/List;

    .line 32
    return-void
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 36
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->legoHttpPostHandler:Lcom/lego/android/api/core/LegoHTTPPostHandler;

    if-eqz v0, :cond_0

    .line 37
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->legoHttpPostHandler:Lcom/lego/android/api/core/LegoHTTPPostHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/api/core/LegoHTTPPostHandler;->cancel(Z)Z

    .line 38
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 5

    .prologue
    .line 42
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->url:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 44
    const-string v1, "LegoIdRequest"

    const-string v2, "Url path is malformed!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    :goto_0
    return-void

    .line 48
    :cond_0
    sget-object v0, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 50
    .local v0, "experience":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    .line 52
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->url:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 54
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->url:Ljava/lang/String;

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

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->url:Ljava/lang/String;

    .line 62
    :cond_1
    :goto_1
    new-instance v1, Lcom/lego/android/api/core/LegoHTTPPostHandler;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->url:Ljava/lang/String;

    iget-object v4, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->getVars:Ljava/util/List;

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/lego/android/api/core/LegoHTTPPostHandler;-><init>(Lcom/lego/android/api/core/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->legoHttpPostHandler:Lcom/lego/android/api/core/LegoHTTPPostHandler;

    .line 63
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->legoHttpPostHandler:Lcom/lego/android/api/core/LegoHTTPPostHandler;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->contentType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/lego/android/api/core/LegoHTTPPostHandler;->SetContentType(Ljava/lang/String;)V

    .line 64
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->legoHttpPostHandler:Lcom/lego/android/api/core/LegoHTTPPostHandler;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/lego/android/api/core/LegoHTTPPostHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 59
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->url:Ljava/lang/String;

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

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->url:Ljava/lang/String;

    goto :goto_1
.end method

.method public notifyCallerOnConnectionFailure(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "connectionErrors"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "errorMsg"    # Ljava/lang/String;

    .prologue
    .line 71
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;->onLEGOIDPostRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V

    .line 72
    return-void
.end method

.method public notifyCallerOnPostExecute([B)V
    .locals 1
    .param p1, "arg0"    # [B

    .prologue
    .line 80
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;

    invoke-interface {v0, p1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;->onLEGOIdPostComplete([B)V

    .line 81
    return-void
.end method

.method public notifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 1
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "currentProgressInPercent"    # I

    .prologue
    .line 84
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;->onLEGOIDPostRequestProgressUpdate(Ljava/lang/Boolean;I)V

    .line 86
    return-void
.end method

.method public notifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 76
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;->onLEGOIDPostRequestCancelled(Ljava/lang/Boolean;)V

    .line 77
    return-void
.end method

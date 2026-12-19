.class public Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;
.super Ljava/lang/Object;
.source "LegoIdPostByteDataRequest.java"

# interfaces
.implements Lcom/lego/android/api/core/IAsyncCallerWithProgressUpdate;


# instance fields
.field private byteData:[B

.field private contentType:Ljava/lang/String;

.field private context:Landroid/content/Context;

.field private legoHttpPostByteDataHandler:Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;

.field private observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "url"    # Ljava/lang/String;
    .param p4, "contentType"    # Ljava/lang/String;
    .param p5, "bytedata"    # [B

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;

    .line 26
    iput-object p2, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->context:Landroid/content/Context;

    .line 27
    iput-object p3, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->url:Ljava/lang/String;

    .line 28
    iput-object p4, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->contentType:Ljava/lang/String;

    .line 29
    iput-object p5, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->byteData:[B

    .line 30
    return-void
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 33
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->legoHttpPostByteDataHandler:Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;

    if-eqz v0, :cond_0

    .line 34
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->legoHttpPostByteDataHandler:Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->cancel(Z)Z

    .line 36
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 5

    .prologue
    .line 39
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->url:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 41
    const-string v1, "LegoIdRequest"

    const-string v2, "Url path is malformed!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    :goto_0
    return-void

    .line 45
    :cond_0
    sget-object v0, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 47
    .local v0, "experience":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    .line 49
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->url:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->url:Ljava/lang/String;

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

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->url:Ljava/lang/String;

    .line 59
    :cond_1
    :goto_1
    new-instance v1, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->url:Ljava/lang/String;

    iget-object v4, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->byteData:[B

    invoke-direct {v1, p0, v2, v3, v4}, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;-><init>(Lcom/lego/android/api/core/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;[B)V

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->legoHttpPostByteDataHandler:Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;

    .line 60
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->legoHttpPostByteDataHandler:Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->contentType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->SetContentType(Ljava/lang/String;)V

    .line 61
    iget-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->legoHttpPostByteDataHandler:Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;

    const/4 v2, 0x0

    new-array v2, v2, [[B

    invoke-virtual {v1, v2}, Lcom/lego/android/api/core/LegoHTTPPostByteDataHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 56
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->url:Ljava/lang/String;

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

    iput-object v1, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->url:Ljava/lang/String;

    goto :goto_1
.end method

.method public notifyCallerOnConnectionFailure(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "connectionErrors"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "errorMsg"    # Ljava/lang/String;

    .prologue
    .line 67
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;->onLEGOIDPostByteDataRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V

    .line 69
    return-void
.end method

.method public notifyCallerOnPostExecute([B)V
    .locals 1
    .param p1, "arg0"    # [B

    .prologue
    .line 72
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;

    invoke-interface {v0, p1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;->onLEGOIdPostByteDataComplete([B)V

    .line 74
    return-void
.end method

.method public notifyCallerOnProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 1
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "currentProgressInPercent"    # I

    .prologue
    .line 82
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;->onLEGOIDPostByteDataProgressUpdate(Ljava/lang/Boolean;I)V

    .line 83
    return-void
.end method

.method public notifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 77
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;->onLEGOIDPostByteDataRequestCancelled(Ljava/lang/Boolean;)V

    .line 79
    return-void
.end method

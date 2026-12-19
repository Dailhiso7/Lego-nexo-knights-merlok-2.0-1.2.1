.class Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;
.super Ljava/lang/Object;
.source "ARHttpClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qualcomm/ar/pl/ARHttpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HttpResponseWatcher"
.end annotation


# instance fields
.field private arParams:Lcom/qualcomm/ar/pl/ARHttpParams;

.field private arRequest:Lcom/qualcomm/ar/pl/ARHttpRequest;

.field final synthetic this$0:Lcom/qualcomm/ar/pl/ARHttpClient;


# direct methods
.method public constructor <init>(Lcom/qualcomm/ar/pl/ARHttpClient;Lcom/qualcomm/ar/pl/ARHttpRequest;Lcom/qualcomm/ar/pl/ARHttpParams;)V
    .locals 0
    .param p2, "arRequest"    # Lcom/qualcomm/ar/pl/ARHttpRequest;
    .param p3, "arParams"    # Lcom/qualcomm/ar/pl/ARHttpParams;

    .prologue
    .line 73
    iput-object p1, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-object p3, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->arParams:Lcom/qualcomm/ar/pl/ARHttpParams;

    .line 75
    iput-object p2, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->arRequest:Lcom/qualcomm/ar/pl/ARHttpRequest;

    .line 76
    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .prologue
    const/4 v9, 0x1

    .line 80
    const/4 v0, 0x0

    .line 81
    .local v0, "arResponse":Lcom/qualcomm/ar/pl/ARHttpResponse;
    sget v4, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_NONE:I

    .line 87
    .local v4, "networkStatus":I
    :try_start_0
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    iget-object v6, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->arParams:Lcom/qualcomm/ar/pl/ARHttpParams;

    iget v6, v6, Lcom/qualcomm/ar/pl/ARHttpParams;->delayedStart_ms:I

    iget-object v7, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->arParams:Lcom/qualcomm/ar/pl/ARHttpParams;

    iget v7, v7, Lcom/qualcomm/ar/pl/ARHttpParams;->requestTimeout_ms:I

    add-int/2addr v6, v7

    int-to-long v6, v6

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v5, v6, v7, v8}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/apache/http/HttpResponse;

    .line 90
    .local v3, "httpResponse":Lorg/apache/http/HttpResponse;
    invoke-static {v3}, Lcom/qualcomm/ar/pl/ARHttpResponse;->createARResponse(Lorg/apache/http/HttpResponse;)Lcom/qualcomm/ar/pl/ARHttpResponse;

    move-result-object v0

    .line 91
    iget v5, v0, Lcom/qualcomm/ar/pl/ARHttpResponse;->statusCode:I
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v6, 0xc8

    if-eq v5, v6, :cond_0

    .line 132
    :cond_0
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v5

    if-nez v5, :cond_1

    .line 134
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5, v9}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 137
    :cond_1
    sget v5, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_NONE:I

    if-eq v4, v5, :cond_2

    .line 138
    invoke-static {v4}, Lcom/qualcomm/ar/pl/ARHttpResponse;->createARResponse(I)Lcom/qualcomm/ar/pl/ARHttpResponse;

    move-result-object v0

    .line 141
    .end local v3    # "httpResponse":Lorg/apache/http/HttpResponse;
    :cond_2
    :goto_0
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    iget-object v6, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->arRequest:Lcom/qualcomm/ar/pl/ARHttpRequest;

    iget-wide v6, v6, Lcom/qualcomm/ar/pl/ARHttpRequest;->nativeRequestPtr:J

    invoke-virtual {v5, v0, v6, v7}, Lcom/qualcomm/ar/pl/ARHttpClient;->nativeCallback(Lcom/qualcomm/ar/pl/ARHttpResponse;J)V

    .line 144
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    iget-object v5, v5, Lcom/qualcomm/ar/pl/ARHttpClient;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v5}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 145
    return-void

    .line 97
    :catch_0
    move-exception v2

    .line 100
    .local v2, "e":Ljava/util/concurrent/CancellationException;
    :try_start_1
    sget v4, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_CANCELED:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 132
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    if-eqz v5, :cond_3

    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v5

    if-nez v5, :cond_3

    .line 134
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5, v9}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 137
    :cond_3
    sget v5, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_NONE:I

    if-eq v4, v5, :cond_2

    .line 138
    invoke-static {v4}, Lcom/qualcomm/ar/pl/ARHttpResponse;->createARResponse(I)Lcom/qualcomm/ar/pl/ARHttpResponse;

    move-result-object v0

    goto :goto_0

    .line 103
    .end local v2    # "e":Ljava/util/concurrent/CancellationException;
    :catch_1
    move-exception v2

    .line 106
    .local v2, "e":Ljava/util/concurrent/TimeoutException;
    :try_start_2
    sget v4, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_TIMEOUT:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 132
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v5

    if-nez v5, :cond_4

    .line 134
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5, v9}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 137
    :cond_4
    sget v5, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_NONE:I

    if-eq v4, v5, :cond_2

    .line 138
    invoke-static {v4}, Lcom/qualcomm/ar/pl/ARHttpResponse;->createARResponse(I)Lcom/qualcomm/ar/pl/ARHttpResponse;

    move-result-object v0

    goto :goto_0

    .line 109
    .end local v2    # "e":Ljava/util/concurrent/TimeoutException;
    :catch_2
    move-exception v2

    .line 117
    .local v2, "e":Ljava/util/concurrent/ExecutionException;
    :try_start_3
    invoke-virtual {v2}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    .line 118
    .local v1, "cause":Ljava/lang/Throwable;
    instance-of v5, v1, Ljava/net/SocketTimeoutException;

    if-eqz v5, :cond_6

    .line 119
    sget v4, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_TIMEOUT:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 132
    :goto_1
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v5

    if-nez v5, :cond_5

    .line 134
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5, v9}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 137
    :cond_5
    sget v5, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_NONE:I

    if-eq v4, v5, :cond_2

    .line 138
    invoke-static {v4}, Lcom/qualcomm/ar/pl/ARHttpResponse;->createARResponse(I)Lcom/qualcomm/ar/pl/ARHttpResponse;

    move-result-object v0

    goto/16 :goto_0

    .line 121
    :cond_6
    :try_start_4
    sget v4, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_OPERATION_FAILED:I

    goto :goto_1

    .line 123
    .end local v1    # "cause":Ljava/lang/Throwable;
    .end local v2    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_3
    move-exception v2

    .line 127
    .local v2, "e":Ljava/lang/Exception;
    sget v4, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_OPERATION_FAILED:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 132
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    if-eqz v5, :cond_7

    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v5

    if-nez v5, :cond_7

    .line 134
    iget-object v5, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v5}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5, v9}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 137
    :cond_7
    sget v5, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_NONE:I

    if-eq v4, v5, :cond_2

    .line 138
    invoke-static {v4}, Lcom/qualcomm/ar/pl/ARHttpResponse;->createARResponse(I)Lcom/qualcomm/ar/pl/ARHttpResponse;

    move-result-object v0

    goto/16 :goto_0

    .line 132
    .end local v2    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v5

    iget-object v6, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v6}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v6

    if-eqz v6, :cond_8

    iget-object v6, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v6}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v6

    if-nez v6, :cond_8

    .line 134
    iget-object v6, p0, Lcom/qualcomm/ar/pl/ARHttpClient$HttpResponseWatcher;->this$0:Lcom/qualcomm/ar/pl/ARHttpClient;

    invoke-static {v6}, Lcom/qualcomm/ar/pl/ARHttpClient;->access$000(Lcom/qualcomm/ar/pl/ARHttpClient;)Ljava/util/concurrent/Future;

    move-result-object v6

    invoke-interface {v6, v9}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 137
    :cond_8
    sget v6, Lcom/qualcomm/ar/pl/ARHttpResponse;->ERROR_NONE:I

    if-eq v4, v6, :cond_9

    .line 138
    invoke-static {v4}, Lcom/qualcomm/ar/pl/ARHttpResponse;->createARResponse(I)Lcom/qualcomm/ar/pl/ARHttpResponse;

    move-result-object v0

    :cond_9
    throw v5
.end method

.class public interface abstract Lcom/lego/android/api/core/IAsyncCaller;
.super Ljava/lang/Object;
.source "IAsyncCaller.java"


# virtual methods
.method public abstract cancelRequest()V
.end method

.method public abstract executeRequest()V
.end method

.method public abstract notifyCallerOnConnectionFailure(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
.end method

.method public abstract notifyCallerOnPostExecute([B)V
.end method

.method public abstract notifyCallerOnRequestCancelled()V
.end method

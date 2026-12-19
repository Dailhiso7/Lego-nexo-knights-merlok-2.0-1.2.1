.class public Lcom/LEGO/UCL/LEGOIDCommLayer;
.super Ljava/lang/Object;
.source "LEGOIDCommLayer.java"


# instance fields
.field private callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

.field private endpointConfig:Ljava/lang/String;

.field private endpointConfigurator:Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;

.field private genericDialog:Lcom/LEGO/UCL/LEGOGenericDialogMessage;

.field private getRequestCaller:Lcom/lego/android/api/legoid/LegoIdGetRequest;

.field private height:F

.field private left:F

.field private logOutHandler:Lcom/lego/android/api/legoid/LegoIdLogOutHandler;

.field private parentActivity:Landroid/app/Activity;

.field private postByteRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;

.field private postFileRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;

.field private postRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostRequest;

.field private signInDialog:Lcom/LEGO/UCL/LEGODialogMessage;

.field private signUpDialog:Lcom/LEGO/UCL/LEGODialogMessage;

.field private top:F

.field private width:F


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 3
    .param p1, "parent"    # Landroid/app/Activity;

    .prologue
    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    .line 45
    new-instance v0, Lcom/LEGO/UCL/LEGOIDEventHandler;

    invoke-direct {v0, p1}, Lcom/LEGO/UCL/LEGOIDEventHandler;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    .line 46
    new-instance v0, Lcom/LEGO/UCL/LEGODialogMessage;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    sget-object v2, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->LOG_IN:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/LEGO/UCL/LEGODialogMessage;-><init>(Lcom/LEGO/UCL/LEGOIDCommLayer;Landroid/app/Activity;Lcom/LEGO/UCL/LEGOIDEventHandler;Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signInDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    .line 47
    new-instance v0, Lcom/LEGO/UCL/LEGODialogMessage;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    sget-object v2, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->REGISTER:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/LEGO/UCL/LEGODialogMessage;-><init>(Lcom/LEGO/UCL/LEGOIDCommLayer;Landroid/app/Activity;Lcom/LEGO/UCL/LEGOIDEventHandler;Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signUpDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    .line 48
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;FFFFLjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 11
    .param p1, "parent"    # Landroid/app/Activity;
    .param p2, "top"    # F
    .param p3, "left"    # F
    .param p4, "width"    # F
    .param p5, "height"    # F
    .param p6, "localization"    # Ljava/lang/String;
    .param p7, "callbackObject"    # Ljava/lang/String;
    .param p8, "callbacks"    # [Ljava/lang/String;

    .prologue
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    .line 54
    new-instance v2, Lcom/LEGO/UCL/LEGOIDEventHandler;

    move-object/from16 v0, p7

    move-object/from16 v1, p8

    invoke-direct {v2, p1, v0, v1}, Lcom/LEGO/UCL/LEGOIDEventHandler;-><init>(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    .line 55
    new-instance v2, Lcom/LEGO/UCL/LEGODialogMessage;

    iget-object v5, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    sget-object v10, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->LOG_IN:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    move-object v3, p0

    move-object v4, p1

    move v6, p2

    move v7, p3

    move v8, p4

    move/from16 v9, p5

    invoke-direct/range {v2 .. v10}, Lcom/LEGO/UCL/LEGODialogMessage;-><init>(Lcom/LEGO/UCL/LEGOIDCommLayer;Landroid/app/Activity;Lcom/LEGO/UCL/LEGOIDEventHandler;FFFFLcom/LEGO/UCL/LEGO_WINDOW_TYPE;)V

    iput-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signInDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    .line 56
    new-instance v2, Lcom/LEGO/UCL/LEGODialogMessage;

    iget-object v5, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    sget-object v10, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->REGISTER:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    move-object v3, p0

    move-object v4, p1

    move v6, p2

    move v7, p3

    move v8, p4

    move/from16 v9, p5

    invoke-direct/range {v2 .. v10}, Lcom/LEGO/UCL/LEGODialogMessage;-><init>(Lcom/LEGO/UCL/LEGOIDCommLayer;Landroid/app/Activity;Lcom/LEGO/UCL/LEGOIDEventHandler;FFFFLcom/LEGO/UCL/LEGO_WINDOW_TYPE;)V

    iput-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signUpDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    .line 57
    return-void
.end method


# virtual methods
.method public AuthenticateUser()V
    .locals 1

    .prologue
    .line 141
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGOIDEventHandler;->IsUserAuthenticated()V

    .line 142
    return-void
.end method

.method public ChangeEndpointConfigurator(Ljava/lang/String;)V
    .locals 4
    .param p1, "newURL"    # Ljava/lang/String;

    .prologue
    .line 70
    iput-object p1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->endpointConfig:Ljava/lang/String;

    .line 71
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v3, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->endpointConfig:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;-><init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->endpointConfigurator:Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;

    .line 72
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->endpointConfigurator:Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->executeRequest()V

    .line 73
    return-void
.end method

.method public CloseGenericWindow()V
    .locals 1

    .prologue
    .line 126
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->genericDialog:Lcom/LEGO/UCL/LEGOGenericDialogMessage;

    if-eqz v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->genericDialog:Lcom/LEGO/UCL/LEGOGenericDialogMessage;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->Close()V

    .line 130
    :cond_0
    return-void
.end method

.method public CloseSignInWindow()V
    .locals 1

    .prologue
    .line 110
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signInDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    if-eqz v0, :cond_0

    .line 112
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signInDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGODialogMessage;->Close()V

    .line 114
    :cond_0
    return-void
.end method

.method public CloseSignUpWindow()V
    .locals 1

    .prologue
    .line 118
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signUpDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signUpDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGODialogMessage;->Close()V

    .line 122
    :cond_0
    return-void
.end method

.method public CloseWindows()V
    .locals 0

    .prologue
    .line 134
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->CloseSignInWindow()V

    .line 135
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->CloseSignUpWindow()V

    .line 136
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->CloseGenericWindow()V

    .line 137
    return-void
.end method

.method public GetSessionID()V
    .locals 3

    .prologue
    .line 221
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdSessionID;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    invoke-direct {v0, v1, v2}, Lcom/lego/android/api/legoid/LegoIdSessionID;-><init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetSessionID;Landroid/content/Context;)V

    .line 222
    .local v0, "handler":Lcom/lego/android/api/legoid/LegoIdSessionID;
    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdSessionID;->executeRequest()V

    .line 223
    return-void
.end method

.method public GetTexts()V
    .locals 2

    .prologue
    .line 227
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdGetTexts;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    invoke-direct {v0, v1}, Lcom/lego/android/api/legoid/LegoIdGetTexts;-><init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetTexts;)V

    .line 228
    .local v0, "handler":Lcom/lego/android/api/legoid/LegoIdGetTexts;
    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdGetTexts;->executeRequest()V

    .line 229
    return-void
.end method

.method public LEGOIDCancelAllRequests()V
    .locals 0

    .prologue
    .line 202
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->LEGOIDCancelPostFilesRequest()V

    .line 203
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->LEGOIDCancelCurrentUser()V

    .line 204
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->LEGOIDCancelPostRequest()V

    .line 205
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->LEGOIDCancelGetRequest()V

    .line 206
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->LEGOIDCancelSetupEndpointConfigurator()V

    .line 207
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->LEGOIDCancelLogout()V

    .line 208
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->LEGOIDCancelShowLoginWebView()V

    .line 209
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->LEGOIDCancelShowRegisterWebView()V

    .line 210
    return-void
.end method

.method public LEGOIDCancelCurrentUser()V
    .locals 1

    .prologue
    .line 258
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGOIDEventHandler;->IsUserAuthenticated()V

    .line 259
    return-void
.end method

.method public LEGOIDCancelGetRequest()V
    .locals 1

    .prologue
    .line 248
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->getRequestCaller:Lcom/lego/android/api/legoid/LegoIdGetRequest;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdGetRequest;->cancelRequest()V

    .line 249
    return-void
.end method

.method public LEGOIDCancelLogout()V
    .locals 1

    .prologue
    .line 263
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->logOutHandler:Lcom/lego/android/api/legoid/LegoIdLogOutHandler;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->cancelRequest()V

    .line 264
    return-void
.end method

.method public LEGOIDCancelPostFilesRequest()V
    .locals 1

    .prologue
    .line 233
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->postFileRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->cancelRequest()V

    .line 234
    return-void
.end method

.method public LEGOIDCancelPostRequest()V
    .locals 1

    .prologue
    .line 243
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->postRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostRequest;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdPostRequest;->cancelRequest()V

    .line 244
    return-void
.end method

.method public LEGOIDCancelRawDataPostRequest()V
    .locals 1

    .prologue
    .line 238
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->postByteRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->cancelRequest()V

    .line 239
    return-void
.end method

.method public LEGOIDCancelSetupEndpointConfigurator()V
    .locals 1

    .prologue
    .line 253
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->endpointConfigurator:Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->cancelRequest()V

    .line 254
    return-void
.end method

.method public LEGOIDCancelShowLoginWebView()V
    .locals 1

    .prologue
    .line 268
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signInDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGODialogMessage;->CancelHTTPRequest()V

    .line 269
    return-void
.end method

.method public LEGOIDCancelShowRegisterWebView()V
    .locals 1

    .prologue
    .line 273
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signUpDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGODialogMessage;->CancelHTTPRequest()V

    .line 274
    return-void
.end method

.method public LogOut()V
    .locals 3

    .prologue
    .line 77
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    invoke-direct {v0, v1, v2}, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;-><init>(Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->logOutHandler:Lcom/lego/android/api/legoid/LegoIdLogOutHandler;

    .line 78
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->logOutHandler:Lcom/lego/android/api/legoid/LegoIdLogOutHandler;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdLogOutHandler;->executeRequest()V

    .line 79
    return-void
.end method

.method public MakeGenericPostRequest(Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 6
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "data"    # [B

    .prologue
    .line 177
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;-><init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[B)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->postByteRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;

    .line 178
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->postByteRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdPostByteDataRequest;->executeRequest()V

    .line 179
    return-void
.end method

.method public MakeGetRequest(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;

    .prologue
    .line 158
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 159
    .local v5, "getArgs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/apache/http/NameValuePair;>;"
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdGetRequest;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/lego/android/api/legoid/LegoIdGetRequest;-><init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->getRequestCaller:Lcom/lego/android/api/legoid/LegoIdGetRequest;

    .line 160
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->getRequestCaller:Lcom/lego/android/api/legoid/LegoIdGetRequest;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdGetRequest;->executeRequest()V

    .line 161
    return-void
.end method

.method public MakePostFileRequest(Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;I[Ljava/lang/String;[I[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 7
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "bodySize"    # I
    .param p4, "bodyKeys"    # [Ljava/lang/String;
    .param p5, "bodyValues"    # [Ljava/lang/String;
    .param p6, "fileCount"    # I
    .param p7, "fileNames"    # [Ljava/lang/String;
    .param p8, "fileSizes"    # [I
    .param p9, "data"    # [Ljava/lang/String;
    .param p10, "contentTypes"    # [Ljava/lang/String;

    .prologue
    .line 185
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 186
    .local v4, "getVars":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/apache/http/NameValuePair;>;"
    const/4 v6, 0x0

    .local v6, "k":I
    :goto_0
    if-lt v6, p3, :cond_0

    .line 191
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 192
    .local v5, "projectFiles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/lego/android/api/core/ProjectFile;>;"
    const/4 v6, 0x0

    :goto_1
    if-lt v6, p6, :cond_1

    .line 196
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;-><init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->postFileRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;

    .line 197
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->postFileRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdPostFilesRequest;->executeRequest()V

    .line 198
    return-void

    .line 188
    .end local v5    # "projectFiles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/lego/android/api/core/ProjectFile;>;"
    :cond_0
    new-instance v0, Lorg/apache/http/message/BasicNameValuePair;

    aget-object v1, p4, v6

    aget-object v2, p5, v6

    invoke-direct {v0, v1, v2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 186
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 194
    .restart local v5    # "projectFiles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/lego/android/api/core/ProjectFile;>;"
    :cond_1
    new-instance v0, Lcom/lego/android/api/core/ProjectFile;

    aget-object v1, p7, v6

    aget-object v2, p10, v6

    aget-object v3, p9, v6

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/lego/android/api/core/ProjectFile;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 192
    add-int/lit8 v6, v6, 0x1

    goto :goto_1
.end method

.method public MakePostRequest(Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 7
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "bodySize"    # I
    .param p4, "bodyKeys"    # [Ljava/lang/String;
    .param p5, "bodyValues"    # [Ljava/lang/String;

    .prologue
    .line 166
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 167
    .local v5, "getVars":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/apache/http/NameValuePair;>;"
    const/4 v6, 0x0

    .local v6, "k":I
    :goto_0
    if-lt v6, p3, :cond_0

    .line 171
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdPostRequest;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/lego/android/api/legoid/LegoIdPostRequest;-><init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->postRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostRequest;

    .line 172
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->postRequestCaller:Lcom/lego/android/api/legoid/LegoIdPostRequest;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdPostRequest;->executeRequest()V

    .line 173
    return-void

    .line 169
    :cond_0
    new-instance v0, Lorg/apache/http/message/BasicNameValuePair;

    aget-object v1, p4, v6

    aget-object v2, p5, v6

    invoke-direct {v0, v1, v2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    add-int/lit8 v6, v6, 0x1

    goto :goto_0
.end method

.method public SetRotation(I)V
    .locals 1
    .param p1, "rotation"    # I

    .prologue
    .line 83
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signInDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGODialogMessage;->OnRotationDetected()V

    .line 84
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signUpDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGODialogMessage;->OnRotationDetected()V

    .line 85
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->genericDialog:Lcom/LEGO/UCL/LEGOGenericDialogMessage;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->OnRotationDetected()V

    .line 86
    return-void
.end method

.method public SetTimeout(I)V
    .locals 0
    .param p1, "to"    # I

    .prologue
    .line 146
    sput p1, Lcom/lego/android/api/core/CoreSettings;->TIME_OUT_CONNECTION:I

    .line 147
    return-void
.end method

.method public SetUpCallbackParameters(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 2
    .param p1, "callbackObject"    # Ljava/lang/String;
    .param p2, "callbacks"    # [Ljava/lang/String;

    .prologue
    .line 151
    new-instance v0, Lcom/LEGO/UCL/LEGOIDEventHandler;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    invoke-direct {v0, v1, p1, p2}, Lcom/LEGO/UCL/LEGOIDEventHandler;-><init>(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    .line 152
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signUpDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    invoke-virtual {v0, v1}, Lcom/LEGO/UCL/LEGODialogMessage;->ChangeCallbackHandler(Lcom/LEGO/UCL/LEGOIDEventHandler;)V

    .line 153
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signInDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    invoke-virtual {v0, v1}, Lcom/LEGO/UCL/LEGODialogMessage;->ChangeCallbackHandler(Lcom/LEGO/UCL/LEGOIDEventHandler;)V

    .line 154
    return-void
.end method

.method public SetUpConfigurationURLAndExperience(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "experience"    # Ljava/lang/String;
    .param p2, "endpoint"    # Ljava/lang/String;

    .prologue
    .line 61
    iput-object p2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->endpointConfig:Ljava/lang/String;

    .line 62
    sput-object p1, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 64
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v3, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->endpointConfig:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;-><init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->endpointConfigurator:Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;

    .line 65
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->endpointConfigurator:Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdEndpointConfigurator;->executeRequest()V

    .line 66
    return-void
.end method

.method public SetUpLocation(FFFF)V
    .locals 1
    .param p1, "top"    # F
    .param p2, "left"    # F
    .param p3, "width"    # F
    .param p4, "height"    # F

    .prologue
    .line 90
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signInDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/LEGO/UCL/LEGODialogMessage;->SetUpLocation(FFFF)V

    .line 91
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signUpDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/LEGO/UCL/LEGODialogMessage;->SetUpLocation(FFFF)V

    .line 92
    iput p1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->top:F

    .line 93
    iput p2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->left:F

    .line 94
    iput p3, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->width:F

    .line 95
    iput p4, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->height:F

    .line 96
    return-void
.end method

.method public ShowGenericWebView(Ljava/lang/String;FFFF[BLjava/lang/String;)V
    .locals 15
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "buttonWidth"    # F
    .param p3, "buttonHeight"    # F
    .param p4, "buttonLeft"    # F
    .param p5, "buttonTop"    # F
    .param p6, "imageData"    # [B
    .param p7, "buttonText"    # Ljava/lang/String;

    .prologue
    .line 215
    new-instance v0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v3, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    iget v4, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->top:F

    iget v5, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->left:F

    iget v6, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->width:F

    iget v7, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->height:F

    move-object v1, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    move-object/from16 v13, p6

    move-object/from16 v14, p7

    invoke-direct/range {v0 .. v14}, Lcom/LEGO/UCL/LEGOGenericDialogMessage;-><init>(Lcom/LEGO/UCL/LEGOIDCommLayer;Landroid/app/Activity;Lcom/LEGO/UCL/LEGOIDEventHandler;FFFFLjava/lang/String;FFFF[BLjava/lang/String;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->genericDialog:Lcom/LEGO/UCL/LEGOGenericDialogMessage;

    .line 216
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->genericDialog:Lcom/LEGO/UCL/LEGOGenericDialogMessage;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 217
    return-void
.end method

.method public SignIn()V
    .locals 2

    .prologue
    .line 100
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signInDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 101
    return-void
.end method

.method public SignUp()V
    .locals 2

    .prologue
    .line 105
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDCommLayer;->signUpDialog:Lcom/LEGO/UCL/LEGODialogMessage;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 106
    return-void
.end method

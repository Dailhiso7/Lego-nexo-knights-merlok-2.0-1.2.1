.class public Lcom/lego/android2unitywrapper/LEGOIDCommLayer;
.super Ljava/lang/Object;
.source "LEGOIDCommLayer.java"


# instance fields
.field private arrLanguage:[Lcom/lego/android/sdk/legal/Language;

.field private callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

.field private currentUser:Lcom/lego/android/sdk/legoid/CurrentUser;

.field private endpointConfig:Ljava/lang/String;

.field private endpointConfigurator:Lcom/lego/android/sdk/legoid/EndpointConfigurator;

.field private genericWebview:Lcom/lego/android/sdk/legoid/GenericWebview;

.field private getRequestCaller:Lcom/lego/android/sdk/HTTP/GetRequest;

.field private legalPresenter:Lcom/lego/android/sdk/legal/LegalPresenter;

.field private logOutHandler:Lcom/lego/android/sdk/legoid/Logout;

.field private loginHandler:Lcom/lego/android/sdk/legoid/Login;

.field private parentActivity:Landroid/app/Activity;

.field private postByteRequestCaller:Lcom/lego/android/sdk/HTTP/PostByteDataRequest;

.field private postFileRequestCaller:Lcom/lego/android/sdk/HTTP/PostFilesRequest;

.field private postRequestCaller:Lcom/lego/android/sdk/HTTP/PostRequest;

.field private registerHandler:Lcom/lego/android/sdk/legoid/Register;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1
    .param p1, "parent"    # Landroid/app/Activity;

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    .line 53
    new-instance v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-direct {v0, p1}, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    .line 54
    invoke-static {}, Lcom/lego/android/sdk/legal/Language;->values()[Lcom/lego/android/sdk/legal/Language;

    move-result-object v0

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->arrLanguage:[Lcom/lego/android/sdk/legal/Language;

    .line 55
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1
    .param p1, "parent"    # Landroid/app/Activity;
    .param p2, "localization"    # Ljava/lang/String;
    .param p3, "callbackObject"    # Ljava/lang/String;
    .param p4, "callbacks"    # [Ljava/lang/String;

    .prologue
    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    .line 60
    new-instance v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-direct {v0, p1, p3, p4}, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;-><init>(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    .line 61
    invoke-static {}, Lcom/lego/android/sdk/legal/Language;->values()[Lcom/lego/android/sdk/legal/Language;

    move-result-object v0

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->arrLanguage:[Lcom/lego/android/sdk/legal/Language;

    .line 62
    return-void
.end method


# virtual methods
.method public ChangeEndpointConfigurator(Ljava/lang/String;)V
    .locals 4
    .param p1, "newURL"    # Ljava/lang/String;

    .prologue
    .line 75
    iput-object p1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->endpointConfig:Ljava/lang/String;

    .line 76
    new-instance v0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v3, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->endpointConfig:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/lego/android/sdk/legoid/EndpointConfigurator;-><init>(Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->endpointConfigurator:Lcom/lego/android/sdk/legoid/EndpointConfigurator;

    .line 77
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->endpointConfigurator:Lcom/lego/android/sdk/legoid/EndpointConfigurator;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->executeRequest()V

    .line 78
    return-void
.end method

.method public CurrentUser()V
    .locals 3

    .prologue
    .line 100
    new-instance v0, Lcom/lego/android/sdk/legoid/CurrentUser;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    invoke-direct {v0, v1, v2}, Lcom/lego/android/sdk/legoid/CurrentUser;-><init>(Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->currentUser:Lcom/lego/android/sdk/legoid/CurrentUser;

    .line 101
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->currentUser:Lcom/lego/android/sdk/legoid/CurrentUser;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/CurrentUser;->executeRequest()V

    .line 104
    return-void
.end method

.method public LEGOIDCancelAllRequests()V
    .locals 0

    .prologue
    .line 162
    invoke-virtual {p0}, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->LEGOIDCancelPostFilesRequest()V

    .line 163
    invoke-virtual {p0}, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->LEGOIDCancelCurrentUser()V

    .line 164
    invoke-virtual {p0}, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->LEGOIDCancelPostRequest()V

    .line 165
    invoke-virtual {p0}, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->LEGOIDCancelRawDataPostRequest()V

    .line 166
    invoke-virtual {p0}, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->LEGOIDCancelGetRequest()V

    .line 167
    invoke-virtual {p0}, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->LEGOIDCancelSetupEndpointConfigurator()V

    .line 168
    invoke-virtual {p0}, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->LEGOIDCancelLogout()V

    .line 169
    return-void
.end method

.method public LEGOIDCancelCurrentUser()V
    .locals 1

    .prologue
    .line 254
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->currentUser:Lcom/lego/android/sdk/legoid/CurrentUser;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/CurrentUser;->cancelRequest()V

    .line 255
    return-void
.end method

.method public LEGOIDCancelGetRequest()V
    .locals 1

    .prologue
    .line 244
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->getRequestCaller:Lcom/lego/android/sdk/HTTP/GetRequest;

    invoke-virtual {v0}, Lcom/lego/android/sdk/HTTP/GetRequest;->cancelRequest()V

    .line 245
    return-void
.end method

.method public LEGOIDCancelLogout()V
    .locals 1

    .prologue
    .line 259
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->logOutHandler:Lcom/lego/android/sdk/legoid/Logout;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/Logout;->cancelRequest()V

    .line 260
    return-void
.end method

.method public LEGOIDCancelPostFilesRequest()V
    .locals 1

    .prologue
    .line 229
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->postFileRequestCaller:Lcom/lego/android/sdk/HTTP/PostFilesRequest;

    invoke-virtual {v0}, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->cancelRequest()V

    .line 230
    return-void
.end method

.method public LEGOIDCancelPostRequest()V
    .locals 1

    .prologue
    .line 239
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->postRequestCaller:Lcom/lego/android/sdk/HTTP/PostRequest;

    invoke-virtual {v0}, Lcom/lego/android/sdk/HTTP/PostRequest;->cancelRequest()V

    .line 240
    return-void
.end method

.method public LEGOIDCancelRawDataPostRequest()V
    .locals 1

    .prologue
    .line 234
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->postByteRequestCaller:Lcom/lego/android/sdk/HTTP/PostByteDataRequest;

    invoke-virtual {v0}, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->cancelRequest()V

    .line 235
    return-void
.end method

.method public LEGOIDCancelSetupEndpointConfigurator()V
    .locals 1

    .prologue
    .line 249
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->endpointConfigurator:Lcom/lego/android/sdk/legoid/EndpointConfigurator;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->cancelRequest()V

    .line 250
    return-void
.end method

.method public LEGOIDGetAccountAPIBasePath()V
    .locals 2

    .prologue
    .line 196
    new-instance v0, Lcom/lego/android/sdk/legoid/EndpointEntries;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-direct {v0, v1}, Lcom/lego/android/sdk/legoid/EndpointEntries;-><init>(Lcom/lego/android/sdk/legoid/Interfaces/IEndpointEntries;)V

    .line 197
    .local v0, "endpointEntries":Lcom/lego/android/sdk/legoid/EndpointEntries;
    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/EndpointEntries;->getBasePathAccountAPI()V

    .line 198
    return-void
.end method

.method public LEGOIDGetCookies()V
    .locals 2

    .prologue
    .line 185
    new-instance v0, Lcom/lego/android/sdk/legoid/Cookies;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-direct {v0, v1}, Lcom/lego/android/sdk/legoid/Cookies;-><init>(Lcom/lego/android/sdk/legoid/Interfaces/ICookies;)V

    .line 186
    .local v0, "cookies":Lcom/lego/android/sdk/legoid/Cookies;
    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/Cookies;->getAll()V

    .line 187
    return-void
.end method

.method public LEGOIDGetSessionID()V
    .locals 2

    .prologue
    .line 179
    new-instance v0, Lcom/lego/android/sdk/legoid/SessionID;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-direct {v0, v1}, Lcom/lego/android/sdk/legoid/SessionID;-><init>(Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;)V

    .line 180
    .local v0, "sessionId":Lcom/lego/android/sdk/legoid/SessionID;
    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/SessionID;->executeRequest()V

    .line 181
    return-void
.end method

.method public LEGOIDGetTexts()V
    .locals 2

    .prologue
    .line 191
    new-instance v0, Lcom/lego/android/sdk/legoid/Texts;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-direct {v0, v1}, Lcom/lego/android/sdk/legoid/Texts;-><init>(Lcom/lego/android/sdk/legoid/Interfaces/ITexts;)V

    .line 192
    .local v0, "texts":Lcom/lego/android/sdk/legoid/Texts;
    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/Texts;->executeRequest()V

    .line 193
    return-void
.end method

.method public LEGOIDPresentWebViewWithURL(Ljava/lang/String;)V
    .locals 3
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 173
    new-instance v0, Lcom/lego/android/sdk/legoid/GenericWebview;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-direct {v0, v1, v2}, Lcom/lego/android/sdk/legoid/GenericWebview;-><init>(Landroid/content/Context;Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->genericWebview:Lcom/lego/android/sdk/legoid/GenericWebview;

    .line 174
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->genericWebview:Lcom/lego/android/sdk/legoid/GenericWebview;

    invoke-virtual {v0, p1}, Lcom/lego/android/sdk/legoid/GenericWebview;->presentGenericWebViewWithUrl(Ljava/lang/String;)V

    .line 175
    return-void
.end method

.method public LogOut()V
    .locals 3

    .prologue
    .line 82
    new-instance v0, Lcom/lego/android/sdk/legoid/Logout;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-direct {v0, v1, v2}, Lcom/lego/android/sdk/legoid/Logout;-><init>(Landroid/content/Context;Lcom/lego/android/sdk/legoid/Interfaces/ILogout;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->logOutHandler:Lcom/lego/android/sdk/legoid/Logout;

    .line 83
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->logOutHandler:Lcom/lego/android/sdk/legoid/Logout;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/Logout;->executeRequest()V

    .line 84
    return-void
.end method

.method public MakeGenericPostRequest(Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 6
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "data"    # [B

    .prologue
    .line 137
    new-instance v0, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;-><init>(Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[B)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->postByteRequestCaller:Lcom/lego/android/sdk/HTTP/PostByteDataRequest;

    .line 138
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->postByteRequestCaller:Lcom/lego/android/sdk/HTTP/PostByteDataRequest;

    invoke-virtual {v0}, Lcom/lego/android/sdk/HTTP/PostByteDataRequest;->executeRequest()V

    .line 139
    return-void
.end method

.method public MakeGetRequest(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;

    .prologue
    .line 118
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 119
    .local v5, "getArgs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/apache/http/NameValuePair;>;"
    new-instance v0, Lcom/lego/android/sdk/HTTP/GetRequest;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/lego/android/sdk/HTTP/GetRequest;-><init>(Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->getRequestCaller:Lcom/lego/android/sdk/HTTP/GetRequest;

    .line 120
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->getRequestCaller:Lcom/lego/android/sdk/HTTP/GetRequest;

    invoke-virtual {v0}, Lcom/lego/android/sdk/HTTP/GetRequest;->executeRequest()V

    .line 121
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
    .line 145
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 146
    .local v4, "getVars":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/apache/http/NameValuePair;>;"
    const/4 v6, 0x0

    .local v6, "k":I
    :goto_0
    if-ge v6, p3, :cond_0

    .line 148
    new-instance v0, Lorg/apache/http/message/BasicNameValuePair;

    aget-object v1, p4, v6

    aget-object v2, p5, v6

    invoke-direct {v0, v1, v2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 151
    :cond_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 152
    .local v5, "projectFiles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/lego/android/sdk/core/ProjectFile;>;"
    const/4 v6, 0x0

    :goto_1
    if-ge v6, p6, :cond_1

    .line 154
    new-instance v0, Lcom/lego/android/sdk/core/ProjectFile;

    aget-object v1, p7, v6

    aget-object v2, p10, v6

    aget-object v3, p9, v6

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/lego/android/sdk/core/ProjectFile;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 156
    :cond_1
    new-instance v0, Lcom/lego/android/sdk/HTTP/PostFilesRequest;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/lego/android/sdk/HTTP/PostFilesRequest;-><init>(Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->postFileRequestCaller:Lcom/lego/android/sdk/HTTP/PostFilesRequest;

    .line 157
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->postFileRequestCaller:Lcom/lego/android/sdk/HTTP/PostFilesRequest;

    invoke-virtual {v0}, Lcom/lego/android/sdk/HTTP/PostFilesRequest;->executeRequest()V

    .line 158
    return-void
.end method

.method public MakePostRequest(Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 7
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "bodySize"    # I
    .param p4, "bodyKeys"    # [Ljava/lang/String;
    .param p5, "bodyValues"    # [Ljava/lang/String;

    .prologue
    .line 126
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 127
    .local v5, "getVars":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/apache/http/NameValuePair;>;"
    const/4 v6, 0x0

    .local v6, "k":I
    :goto_0
    if-ge v6, p3, :cond_0

    .line 129
    new-instance v0, Lorg/apache/http/message/BasicNameValuePair;

    aget-object v1, p4, v6

    aget-object v2, p5, v6

    invoke-direct {v0, v1, v2}, Lorg/apache/http/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 131
    :cond_0
    new-instance v0, Lcom/lego/android/sdk/HTTP/PostRequest;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/lego/android/sdk/HTTP/PostRequest;-><init>(Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->postRequestCaller:Lcom/lego/android/sdk/HTTP/PostRequest;

    .line 132
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->postRequestCaller:Lcom/lego/android/sdk/HTTP/PostRequest;

    invoke-virtual {v0}, Lcom/lego/android/sdk/HTTP/PostRequest;->executeRequest()V

    .line 133
    return-void
.end method

.method public SetTimeout(I)V
    .locals 0
    .param p1, "to"    # I

    .prologue
    .line 108
    sput p1, Lcom/lego/android/sdk/core/CoreSettings;->TIME_OUT_CONNECTION:I

    .line 109
    return-void
.end method

.method public SetUpCallbackParameters(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 2
    .param p1, "callbackObject"    # Ljava/lang/String;
    .param p2, "callbacks"    # [Ljava/lang/String;

    .prologue
    .line 113
    new-instance v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    invoke-direct {v0, v1, p1, p2}, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;-><init>(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    .line 114
    return-void
.end method

.method public SetUpConfigurationURLAndExperience(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p1, "experience"    # Ljava/lang/String;
    .param p2, "endpoint"    # Ljava/lang/String;

    .prologue
    .line 66
    iput-object p2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->endpointConfig:Ljava/lang/String;

    .line 67
    sput-object p1, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 69
    new-instance v0, Lcom/lego/android/sdk/legoid/EndpointConfigurator;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v3, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->endpointConfig:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/lego/android/sdk/legoid/EndpointConfigurator;-><init>(Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->endpointConfigurator:Lcom/lego/android/sdk/legoid/EndpointConfigurator;

    .line 70
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->endpointConfigurator:Lcom/lego/android/sdk/legoid/EndpointConfigurator;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/EndpointConfigurator;->executeRequest()V

    .line 71
    return-void
.end method

.method public ShowCookiePolicy(I)V
    .locals 3
    .param p1, "language"    # I

    .prologue
    .line 208
    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->arrLanguage:[Lcom/lego/android/sdk/legal/Language;

    aget-object v0, v1, p1

    .line 209
    .local v0, "languageEnum":Lcom/lego/android/sdk/legal/Language;
    new-instance v1, Lcom/lego/android/sdk/legal/LegalPresenter;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    invoke-direct {v1, v2, v0}, Lcom/lego/android/sdk/legal/LegalPresenter;-><init>(Landroid/content/Context;Lcom/lego/android/sdk/legal/Language;)V

    iput-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->legalPresenter:Lcom/lego/android/sdk/legal/LegalPresenter;

    .line 210
    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->legalPresenter:Lcom/lego/android/sdk/legal/LegalPresenter;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/legal/LegalPresenter;->presentCookiePolicy(Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;)V

    .line 211
    return-void
.end method

.method public ShowLogInWindow()V
    .locals 3

    .prologue
    .line 88
    new-instance v0, Lcom/lego/android/sdk/legoid/Login;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-direct {v0, v1, v2}, Lcom/lego/android/sdk/legoid/Login;-><init>(Landroid/content/Context;Lcom/lego/android/sdk/legoid/Interfaces/ILogin;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->loginHandler:Lcom/lego/android/sdk/legoid/Login;

    .line 89
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->loginHandler:Lcom/lego/android/sdk/legoid/Login;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/Login;->presentLogin()V

    .line 90
    return-void
.end method

.method public ShowParentalGate()V
    .locals 3

    .prologue
    .line 202
    new-instance v0, Lcom/lego/android/sdk/legal/LegalPresenter;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/lego/android/sdk/legal/LegalPresenter;-><init>(Landroid/content/Context;Lcom/lego/android/sdk/legal/Language;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->legalPresenter:Lcom/lego/android/sdk/legal/LegalPresenter;

    .line 203
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->legalPresenter:Lcom/lego/android/sdk/legal/LegalPresenter;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/legal/LegalPresenter;->presentParentalGate(Lcom/lego/android/sdk/legal/interfaces/IParentalGate;)V

    .line 204
    return-void
.end method

.method public ShowPrivacyPolicy(I)V
    .locals 3
    .param p1, "language"    # I

    .prologue
    .line 215
    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->arrLanguage:[Lcom/lego/android/sdk/legal/Language;

    aget-object v0, v1, p1

    .line 216
    .local v0, "languageEnum":Lcom/lego/android/sdk/legal/Language;
    new-instance v1, Lcom/lego/android/sdk/legal/LegalPresenter;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    invoke-direct {v1, v2, v0}, Lcom/lego/android/sdk/legal/LegalPresenter;-><init>(Landroid/content/Context;Lcom/lego/android/sdk/legal/Language;)V

    iput-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->legalPresenter:Lcom/lego/android/sdk/legal/LegalPresenter;

    .line 217
    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->legalPresenter:Lcom/lego/android/sdk/legal/LegalPresenter;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/legal/LegalPresenter;->presentPrivacyPolicy(Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;)V

    .line 218
    return-void
.end method

.method public ShowRegisterWindow()V
    .locals 3

    .prologue
    .line 94
    new-instance v0, Lcom/lego/android/sdk/legoid/Register;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-direct {v0, v1, v2}, Lcom/lego/android/sdk/legoid/Register;-><init>(Landroid/content/Context;Lcom/lego/android/sdk/legoid/Interfaces/IRegister;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->registerHandler:Lcom/lego/android/sdk/legoid/Register;

    .line 95
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->registerHandler:Lcom/lego/android/sdk/legoid/Register;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/Register;->presentRegister()V

    .line 96
    return-void
.end method

.method public ShowTermsOfUse(I)V
    .locals 3
    .param p1, "language"    # I

    .prologue
    .line 222
    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->arrLanguage:[Lcom/lego/android/sdk/legal/Language;

    aget-object v0, v1, p1

    .line 223
    .local v0, "languageEnum":Lcom/lego/android/sdk/legal/Language;
    new-instance v1, Lcom/lego/android/sdk/legal/LegalPresenter;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->parentActivity:Landroid/app/Activity;

    invoke-direct {v1, v2, v0}, Lcom/lego/android/sdk/legal/LegalPresenter;-><init>(Landroid/content/Context;Lcom/lego/android/sdk/legal/Language;)V

    iput-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->legalPresenter:Lcom/lego/android/sdk/legal/LegalPresenter;

    .line 224
    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->legalPresenter:Lcom/lego/android/sdk/legal/LegalPresenter;

    iget-object v2, p0, Lcom/lego/android2unitywrapper/LEGOIDCommLayer;->callbackHandler:Lcom/lego/android2unitywrapper/LEGOIDEventHandler;

    invoke-virtual {v1, v2}, Lcom/lego/android/sdk/legal/LegalPresenter;->presentTermsOfUseForLEGOApps(Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;)V

    .line 225
    return-void
.end method

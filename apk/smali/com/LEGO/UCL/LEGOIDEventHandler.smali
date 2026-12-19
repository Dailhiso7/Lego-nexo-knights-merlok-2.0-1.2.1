.class public Lcom/LEGO/UCL/LEGOIDEventHandler;
.super Ljava/lang/Object;
.source "LEGOIDEventHandler.java"

# interfaces
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdEndpointConfigurator;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetRequest;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogout;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostRequest;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostFilesRequest;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetSessionID;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdGetTexts;
.implements Lcom/lego/android/api/legoid/Interfaces/ILegoIdPostByteDataRequest;


# static fields
.field private static synthetic $SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors:[I


# instance fields
.field private callbackObject:Ljava/lang/String;

.field private callbacks:[Ljava/lang/String;

.field private userRequests:Lcom/lego/android/api/legoid/LegoIdCurrentUser;


# direct methods
.method static synthetic $SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors()[I
    .locals 3

    .prologue
    .line 27
    sget-object v0, Lcom/LEGO/UCL/LEGOIDEventHandler;->$SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/lego/android/api/core/ConnectionErrors;->values()[Lcom/lego/android/api/core/ConnectionErrors;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/lego/android/api/core/ConnectionErrors;->HttpConnectionTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    invoke-virtual {v1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_2

    :goto_1
    :try_start_1
    sget-object v1, Lcom/lego/android/api/core/ConnectionErrors;->ResponseError:Lcom/lego/android/api/core/ConnectionErrors;

    invoke-virtual {v1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :goto_2
    :try_start_2
    sget-object v1, Lcom/lego/android/api/core/ConnectionErrors;->SocketTimeout:Lcom/lego/android/api/core/ConnectionErrors;

    invoke-virtual {v1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_0

    :goto_3
    sput-object v0, Lcom/LEGO/UCL/LEGOIDEventHandler;->$SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_3

    :catch_1
    move-exception v1

    goto :goto_2

    :catch_2
    move-exception v1

    goto :goto_1
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1
    .param p1, "parent"    # Landroid/app/Activity;

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    sget-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->TYPES:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v0}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    .line 42
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;

    invoke-direct {v0, p0, p1}, Lcom/lego/android/api/legoid/LegoIdCurrentUser;-><init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->userRequests:Lcom/lego/android/api/legoid/LegoIdCurrentUser;

    .line 43
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .param p1, "parent"    # Landroid/app/Activity;
    .param p2, "callbackObject"    # Ljava/lang/String;
    .param p3, "callbackObjects"    # [Ljava/lang/String;

    .prologue
    .line 47
    invoke-direct {p0, p1}, Lcom/LEGO/UCL/LEGOIDEventHandler;-><init>(Landroid/app/Activity;)V

    .line 48
    invoke-virtual {p0, p2, p3}, Lcom/LEGO/UCL/LEGOIDEventHandler;->SetUpCallbackParameters(Ljava/lang/String;[Ljava/lang/String;)V

    .line 49
    return-void
.end method


# virtual methods
.method public IsUserAuthenticated()V
    .locals 1

    .prologue
    .line 62
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->userRequests:Lcom/lego/android/api/legoid/LegoIdCurrentUser;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->executeRequest()V

    .line 63
    return-void
.end method

.method public LEGOIdEndpointconfiguratorFailed(Ljava/lang/String;)V
    .locals 3
    .param p1, "error"    # Ljava/lang/String;

    .prologue
    .line 194
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->SET_UP_ENDPOINT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    return-void
.end method

.method public LEGOIdEndpointconfiguratorIsReady()V
    .locals 3

    .prologue
    .line 190
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->SET_UP_ENDPOINT_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "true"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    return-void
.end method

.method public LEGOIdGetTextsFailed(Ljava/lang/String;)V
    .locals 4
    .param p1, "errorMessage"    # Ljava/lang/String;

    .prologue
    .line 394
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_TEXTS_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with messages "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    return-void
.end method

.method public LEGOIdGetTextsIsReady(Ljava/util/HashMap;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p1, "texts":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    const/4 v7, 0x0

    .line 398
    const-string v0, "{"

    .line 400
    .local v0, "builder":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 402
    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_0

    .line 418
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v0, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 419
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "}"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 420
    iget-object v5, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v6, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v7, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_TEXTS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v7}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v7

    aget-object v6, v6, v7

    invoke-static {v5, v6, v0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    return-void

    .line 404
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 405
    .local v3, "pairs":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\":{"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 408
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 409
    .local v1, "internalIt":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    .line 414
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v0, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 416
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "},"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 411
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 412
    .local v4, "subPair":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\":\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1
.end method

.method public LEGOIdNoSessionID()V
    .locals 3

    .prologue
    .line 430
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->NO_SESSION_ID:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    return-void
.end method

.method public LEGOIdSessionID(Ljava/lang/String;)V
    .locals 3
    .param p1, "ssid"    # Ljava/lang/String;

    .prologue
    .line 434
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->SESSION_ID_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    return-void
.end method

.method public SetUpCallbackParameters(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 4
    .param p1, "callbackObject"    # Ljava/lang/String;
    .param p2, "callbackObjects"    # [Ljava/lang/String;

    .prologue
    .line 53
    iput-object p1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    .line 54
    const/4 v0, 0x0

    .local v0, "k":I
    :goto_0
    sget-object v1, Lcom/LEGO/UCL/CALLBACK_TYPES;->TYPES:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v1}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 58
    return-void

    .line 56
    :cond_0
    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    new-instance v2, Ljava/lang/String;

    aget-object v3, p2, v0

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    aput-object v2, v1, v0

    .line 54
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public onCurrentUserRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/Boolean;

    .prologue
    .line 223
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_CURRENT_USER:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    return-void
.end method

.method public onCurrentUserRequestComplete(Ljava/lang/String;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 227
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CURRENT_USER:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    return-void
.end method

.method public onCurrentUserRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 231
    invoke-static {}, Lcom/LEGO/UCL/LEGOIDEventHandler;->$SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors()[I

    move-result-object v0

    invoke-virtual {p1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 242
    :goto_0
    return-void

    .line 234
    :pswitch_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CURRENT_USER_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 237
    :pswitch_1
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CURRENT_USER_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error in response with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 240
    :pswitch_2
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CURRENT_USER_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with messages "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 231
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onLEGOIDGetRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/Boolean;

    .prologue
    .line 148
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_GET_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    return-void
.end method

.method public onLEGOIDGetRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 152
    invoke-static {}, Lcom/LEGO/UCL/LEGOIDEventHandler;->$SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors()[I

    move-result-object v0

    invoke-virtual {p1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 163
    :goto_0
    return-void

    .line 155
    :pswitch_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 158
    :pswitch_1
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error in response with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 161
    :pswitch_2
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with messages "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 152
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onLEGOIDGetRequestProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 3
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "progressInPercent"    # I

    .prologue
    .line 166
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    :cond_0
    return-void
.end method

.method public onLEGOIDLogOutRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/Boolean;

    .prologue
    .line 118
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_LOG_OUT:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    return-void
.end method

.method public onLEGOIDLogOutRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 104
    invoke-static {}, Lcom/LEGO/UCL/LEGOIDEventHandler;->$SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors()[I

    move-result-object v0

    invoke-virtual {p1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 115
    :goto_0
    return-void

    .line 107
    :pswitch_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_OUT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with message"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 110
    :pswitch_1
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_OUT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error in response with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 113
    :pswitch_2
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_OUT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 104
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onLEGOIDPostByteDataProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 3
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "progressInPercent"    # I

    .prologue
    .line 353
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 355
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    :cond_0
    return-void
.end method

.method public onLEGOIDPostByteDataRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/Boolean;

    .prologue
    .line 334
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_GENERIC_POST_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    return-void
.end method

.method public onLEGOIDPostByteDataRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 339
    invoke-static {}, Lcom/LEGO/UCL/LEGOIDEventHandler;->$SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors()[I

    move-result-object v0

    invoke-virtual {p1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 350
    :goto_0
    return-void

    .line 342
    :pswitch_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 345
    :pswitch_1
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error in response with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 348
    :pswitch_2
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with messages "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 339
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onLEGOIDPostFilesRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "arg0"    # Ljava/lang/Boolean;

    .prologue
    .line 292
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_POST_FILE_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 293
    return-void
.end method

.method public onLEGOIDPostFilesRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 297
    invoke-static {}, Lcom/LEGO/UCL/LEGOIDEventHandler;->$SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors()[I

    move-result-object v0

    invoke-virtual {p1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 308
    :goto_0
    return-void

    .line 300
    :pswitch_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 303
    :pswitch_1
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error in response with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 306
    :pswitch_2
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with messages "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 297
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onLEGOIDPostFilesRequestProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 3
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "progressInPercent"    # I

    .prologue
    .line 311
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 313
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    :cond_0
    return-void
.end method

.method public onLEGOIDPostRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/Boolean;

    .prologue
    .line 251
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_POST_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    return-void
.end method

.method public onLEGOIDPostRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 255
    invoke-static {}, Lcom/LEGO/UCL/LEGOIDEventHandler;->$SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors()[I

    move-result-object v0

    invoke-virtual {p1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 266
    :goto_0
    return-void

    .line 258
    :pswitch_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 261
    :pswitch_1
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error in response with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 264
    :pswitch_2
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with messages "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 255
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onLEGOIDPostRequestProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 3
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "progressInPercent"    # I

    .prologue
    .line 269
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 271
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    :cond_0
    return-void
.end method

.method public onLEGOIdConnectionError(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 69
    invoke-static {}, Lcom/LEGO/UCL/LEGOIDEventHandler;->$SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors()[I

    move-result-object v0

    invoke-virtual {p1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 80
    :goto_0
    return-void

    .line 72
    :pswitch_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 75
    :pswitch_1
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error in response with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 78
    :pswitch_2
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 69
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onLEGOIdGenericWebviewLoadUrlError(ILjava/lang/String;)V
    .locals 4
    .param p1, "errorCode"    # I
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 376
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_WEB_VIEW_ERROR:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with messages "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " and error code "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    return-void
.end method

.method public onLEGOIdGenericWebviewUrlLoadCompleted()V
    .locals 3

    .prologue
    .line 380
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_WEB_VIEW_LOAD_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    return-void
.end method

.method public onLEGOIdGenericWebviewUrlLoadStarted()V
    .locals 3

    .prologue
    .line 384
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_WEB_VIEW_LOAD_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    return-void
.end method

.method public onLEGOIdGetComplete([B)V
    .locals 3
    .param p1, "data"    # [B

    .prologue
    .line 173
    if-eqz p1, :cond_0

    .line 175
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p1}, Ljava/lang/String;-><init>([B)V

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    :goto_0
    return-void

    .line 178
    :cond_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "The service provider could not process the request, please verify the endpoint or the arguments sent"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onLEGOIdLoadUrlErrorReceived(ILjava/lang/String;)V
    .locals 4
    .param p1, "error"    # I
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 83
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Browser error number "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " while trying to access "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " make sure the app has internet rights and your connection is working"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    return-void
.end method

.method public onLEGOIdLogInUrlLoadCompleted()V
    .locals 3

    .prologue
    .line 87
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_FINISHED_LOAD:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    return-void
.end method

.method public onLEGOIdLogInUrlLoadStarted()V
    .locals 3

    .prologue
    .line 91
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    return-void
.end method

.method public onLEGOIdLogOutComplete(Z)V
    .locals 4
    .param p1, "success"    # Z

    .prologue
    .line 99
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_OUT_JSON_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    .line 100
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "{\"Success\":\""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 99
    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    return-void
.end method

.method public onLEGOIdLoginComplete(Ljava/lang/String;)V
    .locals 3
    .param p1, "jsonMessage"    # Ljava/lang/String;

    .prologue
    .line 95
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_JSON_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    return-void
.end method

.method public onLEGOIdPostByteDataComplete([B)V
    .locals 3
    .param p1, "data"    # [B

    .prologue
    .line 360
    if-nez p1, :cond_0

    .line 362
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "The service provider could not process the request, please verify the endpoint or the arguments sent"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 367
    :goto_0
    return-void

    .line 365
    :cond_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const/4 v2, 0x0

    invoke-static {p1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onLEGOIdPostComplete([B)V
    .locals 3
    .param p1, "data"    # [B

    .prologue
    .line 276
    if-nez p1, :cond_0

    .line 278
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "The service provider could not process the request, please verify the endpoint or the arguments sent"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    :goto_0
    return-void

    .line 281
    :cond_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const/4 v2, 0x0

    invoke-static {p1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onLEGOIdPostFilesComplete([B)V
    .locals 3
    .param p1, "data"    # [B

    .prologue
    .line 318
    if-nez p1, :cond_0

    .line 320
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "The service provider could not process the request, please verify the endpoint or the arguments sent"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    :goto_0
    return-void

    .line 323
    :cond_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const/4 v2, 0x0

    invoke-static {p1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onLEGOIdRegisterComplete()V
    .locals 3

    .prologue
    .line 129
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    return-void
.end method

.method public onLEGOIdRegisterUrlLoadCompleted()V
    .locals 3

    .prologue
    .line 133
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_FINISHED_LOAD:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    return-void
.end method

.method public onLEGOIdRegisterUrlLoadStarted()V
    .locals 3

    .prologue
    .line 137
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    return-void
.end method

.method public onLegoIdEndpointConfiguratorRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/Boolean;

    .prologue
    .line 198
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_SET_UP_ENDPOINT:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    return-void
.end method

.method public onLegoIdEndpointConfiguratorRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 202
    invoke-static {}, Lcom/LEGO/UCL/LEGOIDEventHandler;->$SWITCH_TABLE$com$lego$android$api$core$ConnectionErrors()[I

    move-result-object v0

    invoke-virtual {p1}, Lcom/lego/android/api/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 213
    :goto_0
    return-void

    .line 205
    :pswitch_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->SET_UP_ENDPOINT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 208
    :pswitch_1
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->SET_UP_ENDPOINT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error in response with message "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 211
    :pswitch_2
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->SET_UP_ENDPOINT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection timed out with messages "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 202
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

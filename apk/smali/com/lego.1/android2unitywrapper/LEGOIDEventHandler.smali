.class public Lcom/lego/android2unitywrapper/LEGOIDEventHandler;
.super Ljava/lang/Object;
.source "LEGOIDEventHandler.java"

# interfaces
.implements Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;
.implements Lcom/lego/android/sdk/legoid/Interfaces/IEndpointConfigurator;
.implements Lcom/lego/android/sdk/HTTP/interfaces/IGetRequest;
.implements Lcom/lego/android/sdk/legoid/Interfaces/ILogin;
.implements Lcom/lego/android/sdk/legoid/Interfaces/IRegister;
.implements Lcom/lego/android/sdk/legoid/Interfaces/ILogout;
.implements Lcom/lego/android/sdk/legoid/Interfaces/ICookies;
.implements Lcom/lego/android/sdk/HTTP/interfaces/IPostRequest;
.implements Lcom/lego/android/sdk/HTTP/interfaces/IPostFilesRequest;
.implements Lcom/lego/android/sdk/legoid/Interfaces/IGenericWebview;
.implements Lcom/lego/android/sdk/legoid/Interfaces/ISessionID;
.implements Lcom/lego/android/sdk/legoid/Interfaces/ITexts;
.implements Lcom/lego/android/sdk/HTTP/interfaces/IPostByteDataRequest;
.implements Lcom/lego/android/sdk/legal/interfaces/IParentalGate;
.implements Lcom/lego/android/sdk/legal/interfaces/IPrivacyPolicy;
.implements Lcom/lego/android/sdk/legal/interfaces/ICookiePolicy;
.implements Lcom/lego/android/sdk/legal/interfaces/ITermsOfUse;
.implements Lcom/lego/android/sdk/legoid/Interfaces/IEndpointEntries;


# instance fields
.field private callbackObject:Ljava/lang/String;

.field private callbacks:[Ljava/lang/String;

.field private currentUserRequest:Lcom/lego/android/sdk/legoid/CurrentUser;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1
    .param p1, "parent"    # Landroid/app/Activity;

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    sget-object v0, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->TYPES:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v0}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    .line 41
    new-instance v0, Lcom/lego/android/sdk/legoid/CurrentUser;

    invoke-direct {v0, p0, p1}, Lcom/lego/android/sdk/legoid/CurrentUser;-><init>(Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->currentUserRequest:Lcom/lego/android/sdk/legoid/CurrentUser;

    .line 42
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .param p1, "parent"    # Landroid/app/Activity;
    .param p2, "callbackObject"    # Ljava/lang/String;
    .param p3, "callbackObjects"    # [Ljava/lang/String;

    .prologue
    .line 45
    invoke-direct {p0, p1}, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;-><init>(Landroid/app/Activity;)V

    .line 46
    invoke-virtual {p0, p2, p3}, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->SetUpCallbackParameters(Ljava/lang/String;[Ljava/lang/String;)V

    .line 47
    return-void
.end method


# virtual methods
.method public IsUserAuthenticated()V
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->currentUserRequest:Lcom/lego/android/sdk/legoid/CurrentUser;

    invoke-virtual {v0}, Lcom/lego/android/sdk/legoid/CurrentUser;->executeRequest()V

    .line 58
    return-void
.end method

.method public SetUpCallbackParameters(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3
    .param p1, "callbackObject"    # Ljava/lang/String;
    .param p2, "callbackObjects"    # [Ljava/lang/String;

    .prologue
    .line 50
    iput-object p1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    .line 51
    const/4 v0, 0x0

    .local v0, "k":I
    :goto_0
    sget-object v1, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->TYPES:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v1}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 52
    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    aget-object v2, p2, v0

    aput-object v2, v1, v0

    .line 51
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 54
    :cond_0
    return-void
.end method

.method public onCookiePolicyDismissed()V
    .locals 3

    .prologue
    .line 515
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LEGAL_COOKIEPOLICY_DISMISSED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 516
    return-void
.end method

.method public onCookiePolicyFailed()V
    .locals 3

    .prologue
    .line 510
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LEGAL_COOKIEPOLICY_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 511
    return-void
.end method

.method public onCurrentUserRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/Boolean;

    .prologue
    .line 239
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CANCEL_CURRENT_USER:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    return-void
.end method

.method public onCurrentUserRequestComplete(Ljava/lang/String;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 244
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CURRENT_USER:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    return-void
.end method

.method public onCurrentUserRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 249
    sget-object v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler$1;->$SwitchMap$com$lego$android$sdk$core$ConnectionErrors:[I

    invoke-virtual {p1}, Lcom/lego/android/sdk/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 259
    :goto_0
    return-void

    .line 251
    :pswitch_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CURRENT_USER_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 254
    :pswitch_1
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CURRENT_USER_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in response with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 257
    :pswitch_2
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CURRENT_USER_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with messages "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 249
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public onEndpointConfiguratorComplete()V
    .locals 3

    .prologue
    .line 203
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->SET_UP_ENDPOINT_COMPLETE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "true"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    return-void
.end method

.method public onEndpointConfiguratorFailed(Ljava/lang/String;)V
    .locals 3
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 208
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->SET_UP_ENDPOINT_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    return-void
.end method

.method public onEndpointConfiguratorRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "aBoolean"    # Ljava/lang/Boolean;

    .prologue
    .line 213
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CANCEL_SET_UP_ENDPOINT:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    return-void
.end method

.method public onEndpointConfiguratorRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "connectionErrors"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "s"    # Ljava/lang/String;

    .prologue
    .line 218
    sget-object v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler$1;->$SwitchMap$com$lego$android$sdk$core$ConnectionErrors:[I

    invoke-virtual {p1}, Lcom/lego/android/sdk/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 228
    :goto_0
    return-void

    .line 220
    :pswitch_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->SET_UP_ENDPOINT_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 223
    :pswitch_1
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->SET_UP_ENDPOINT_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in response with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 226
    :pswitch_2
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->SET_UP_ENDPOINT_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with messages "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 218
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public onEndpointEntriesAccountAPIComplete(Ljava/lang/String;)V
    .locals 3
    .param p1, "basePath"    # Ljava/lang/String;

    .prologue
    .line 563
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ENDPOINT_ENTRIES_BASEPATH_ACCOUNTAPI:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    return-void
.end method

.method public onLEGOICookiesComplete(Ljava/lang/String;)V
    .locals 3
    .param p1, "cookieValue"    # Ljava/lang/String;

    .prologue
    .line 469
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->COOKIES_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    return-void
.end method

.method public onLEGOIDGetRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/Boolean;

    .prologue
    .line 160
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CANCEL_GET_REQUEST:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    return-void
.end method

.method public onLEGOIDGetRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 165
    sget-object v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler$1;->$SwitchMap$com$lego$android$sdk$core$ConnectionErrors:[I

    invoke-virtual {p1}, Lcom/lego/android/sdk/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 175
    :goto_0
    return-void

    .line 167
    :pswitch_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GET_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 170
    :pswitch_1
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GET_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in response with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 173
    :pswitch_2
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GET_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with messages "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 165
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public onLEGOIDGetRequestProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 4
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "progressInPercent"    # I

    .prologue
    .line 179
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 180
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GET_REQUEST_PROGRESS_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    :cond_0
    return-void
.end method

.method public onLEGOIDPostByteDataProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 4
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "progressInPercent"    # I

    .prologue
    .line 373
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 374
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GENERIC_POST_PROGRESS_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    :cond_0
    return-void
.end method

.method public onLEGOIDPostByteDataRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/Boolean;

    .prologue
    .line 353
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CANCEL_GENERIC_POST_REQUEST:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    return-void
.end method

.method public onLEGOIDPostByteDataRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 359
    sget-object v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler$1;->$SwitchMap$com$lego$android$sdk$core$ConnectionErrors:[I

    invoke-virtual {p1}, Lcom/lego/android/sdk/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 369
    :goto_0
    return-void

    .line 361
    :pswitch_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GENERIC_POST_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 364
    :pswitch_1
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GENERIC_POST_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in response with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 367
    :pswitch_2
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GENERIC_POST_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with messages "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 359
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public onLEGOIDPostFilesRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "arg0"    # Ljava/lang/Boolean;

    .prologue
    .line 311
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CANCEL_POST_FILE_REQUEST:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    return-void
.end method

.method public onLEGOIDPostFilesRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 317
    sget-object v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler$1;->$SwitchMap$com$lego$android$sdk$core$ConnectionErrors:[I

    invoke-virtual {p1}, Lcom/lego/android/sdk/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 327
    :goto_0
    return-void

    .line 319
    :pswitch_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_FILE_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 322
    :pswitch_1
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_FILE_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in response with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 325
    :pswitch_2
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_FILE_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with messages "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 317
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public onLEGOIDPostFilesRequestProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 4
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "progressInPercent"    # I

    .prologue
    .line 331
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 332
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_FILE_REQUEST_PROGRESS_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    :cond_0
    return-void
.end method

.method public onLEGOIDPostRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "status"    # Ljava/lang/Boolean;

    .prologue
    .line 269
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CANCEL_POST_REQUEST:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    return-void
.end method

.method public onLEGOIDPostRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "error"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 274
    sget-object v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler$1;->$SwitchMap$com$lego$android$sdk$core$ConnectionErrors:[I

    invoke-virtual {p1}, Lcom/lego/android/sdk/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 284
    :goto_0
    return-void

    .line 276
    :pswitch_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 279
    :pswitch_1
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in response with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 282
    :pswitch_2
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with messages "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 274
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public onLEGOIDPostRequestProgressUpdate(Ljava/lang/Boolean;I)V
    .locals 4
    .param p1, "isProgressAvailable"    # Ljava/lang/Boolean;
    .param p2, "progressInPercent"    # I

    .prologue
    .line 288
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 289
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_REQUEST_PROGRESS_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    :cond_0
    return-void
.end method

.method public onLEGOIdCookiesNoCookieValue()V
    .locals 3

    .prologue
    .line 474
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->NO_COOKIES:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    return-void
.end method

.method public onLEGOIdGenericWebviewComplete()V
    .locals 3

    .prologue
    .line 395
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GENERIC_WEB_VIEW_LOAD_COMPLETE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    return-void
.end method

.method public onLEGOIdGenericWebviewDismissed()V
    .locals 3

    .prologue
    .line 406
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GENERIC_WEB_VIEW_CLOSED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    return-void
.end method

.method public onLEGOIdGenericWebviewLoadUrlError(ILjava/lang/String;)V
    .locals 4
    .param p1, "errorCode"    # I
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 401
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GENERIC_WEB_VIEW_ERROR:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with messages "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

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

    .line 402
    return-void
.end method

.method public onLEGOIdGetComplete([B)V
    .locals 3
    .param p1, "data"    # [B

    .prologue
    .line 186
    if-eqz p1, :cond_0

    .line 187
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GET_REQUEST_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const/4 v2, 0x0

    invoke-static {p1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    :goto_0
    return-void

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GET_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "The service provider could not process the request, please verify the endpoint or the arguments sent"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onLEGOIdGetTextsComplete(Ljava/util/HashMap;)V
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

    .line 425
    const-string v0, "{"

    .line 427
    .local v0, "builder":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 428
    .local v1, "pairs":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\""

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\":{"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 430
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/HashMap;

    check-cast v3, Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 431
    .local v2, "subPair":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "\""

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "\":\""

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "\","

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 432
    goto :goto_1

    .line 433
    .end local v2    # "subPair":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v7, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 435
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "},"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 436
    goto/16 :goto_0

    .line 437
    .end local v1    # "pairs":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v7, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 438
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "}"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 439
    iget-object v3, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v4, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v5, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GET_TEXTS_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v5}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v5

    aget-object v4, v4, v5

    invoke-static {v3, v4, v0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 440
    return-void
.end method

.method public onLEGOIdGetTextsFailed(Ljava/lang/String;)V
    .locals 4
    .param p1, "errorMessage"    # Ljava/lang/String;

    .prologue
    .line 420
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GET_TEXTS_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with messages "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    return-void
.end method

.method public onLEGOIdLogOutComplete(Z)V
    .locals 4
    .param p1, "success"    # Z

    .prologue
    .line 103
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LOG_OUT_JSON_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"Success\":\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    return-void
.end method

.method public onLEGOIdLogOutRequestCancelled(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "aBoolean"    # Ljava/lang/Boolean;

    .prologue
    .line 123
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CANCEL_LOG_OUT:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "request cancelled"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    return-void
.end method

.method public onLEGOIdLogOutRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "connectionErrors"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 109
    sget-object v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler$1;->$SwitchMap$com$lego$android$sdk$core$ConnectionErrors:[I

    invoke-virtual {p1}, Lcom/lego/android/sdk/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 119
    :goto_0
    return-void

    .line 111
    :pswitch_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LOG_OUT_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with message"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 114
    :pswitch_1
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LOG_OUT_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in response with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 117
    :pswitch_2
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LOG_OUT_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 109
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public onLEGOIdLoginComplete(Ljava/lang/String;)V
    .locals 3
    .param p1, "jsonMessage"    # Ljava/lang/String;

    .prologue
    .line 66
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LOG_IN_JSON_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    return-void
.end method

.method public onLEGOIdLoginConnectionError(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 4
    .param p1, "connectionErrors"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 76
    sget-object v0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler$1;->$SwitchMap$com$lego$android$sdk$core$ConnectionErrors:[I

    invoke-virtual {p1}, Lcom/lego/android/sdk/core/ConnectionErrors;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 86
    :goto_0
    return-void

    .line 78
    :pswitch_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LOG_IN_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 81
    :pswitch_1
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LOG_IN_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in response with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 84
    :pswitch_2
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LOG_IN_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connection timed out with message "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 76
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public onLEGOIdLoginDismissed()V
    .locals 3

    .prologue
    .line 90
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CANCEL_LOGIN:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    return-void
.end method

.method public onLEGOIdLoginLoadUrlErrorReceived(ILjava/lang/String;)V
    .locals 4
    .param p1, "error"    # I
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 71
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LOG_IN_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Browser error number "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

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

    .line 72
    return-void
.end method

.method public onLEGOIdPostByteDataComplete([B)V
    .locals 3
    .param p1, "data"    # [B

    .prologue
    .line 380
    if-nez p1, :cond_0

    .line 381
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GENERIC_POST_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "The service provider could not process the request, please verify the endpoint or the arguments sent"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    :goto_0
    return-void

    .line 383
    :cond_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->GENERIC_POST_REQUEST_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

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
    .line 338
    if-nez p1, :cond_0

    .line 339
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_FILE_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "The service provider could not process the request, please verify the endpoint or the arguments sent"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    :goto_0
    return-void

    .line 341
    :cond_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_FILE_REQUEST_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const/4 v2, 0x0

    invoke-static {p1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onLEGOIdPostRequestComplete([B)V
    .locals 3
    .param p1, "data"    # [B

    .prologue
    .line 295
    if-nez p1, :cond_0

    .line 296
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_REQUEST_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "The service provider could not process the request, please verify the endpoint or the arguments sent"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    :goto_0
    return-void

    .line 298
    :cond_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->POST_REQUEST_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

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
    .line 136
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->REGISTER_COMPLETE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    return-void
.end method

.method public onLEGOIdRegisterDismissed()V
    .locals 3

    .prologue
    .line 147
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->CANCEL_REGISTER_PROCESS:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    return-void
.end method

.method public onLEGOIdRegisterLoadUrlErrorReceived(ILjava/lang/String;)V
    .locals 4
    .param p1, "error"    # I
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 141
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->REGISTER_PROCESS_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Browser error number "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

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

    .line 143
    return-void
.end method

.method public onLEGOIdSessionIDComplete(Ljava/lang/String;)V
    .locals 3
    .param p1, "sessionId"    # Ljava/lang/String;

    .prologue
    .line 451
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->SESSION_ID_UPDATE:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    return-void
.end method

.method public onLEGOIdSessionNoSessionID()V
    .locals 3

    .prologue
    .line 456
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->NO_SESSION_ID:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    return-void
.end method

.method public onParentalGateCompleted(Ljava/lang/Boolean;)V
    .locals 3
    .param p1, "success"    # Ljava/lang/Boolean;

    .prologue
    .line 487
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 488
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LEGAL_PARENTALGATE_COMPLETED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "1"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 493
    :goto_0
    return-void

    .line 490
    :cond_0
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LEGAL_PARENTALGATE_COMPLETED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, "0"

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public onParentalGateFailed()V
    .locals 3

    .prologue
    .line 497
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LEGAL_PARENTALGATE_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    return-void
.end method

.method public onPrivacyPolicyDismissed()V
    .locals 3

    .prologue
    .line 532
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LEGAL_PRIVACYPOLICY_DISMISSED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    return-void
.end method

.method public onPrivacyPolicyFailed()V
    .locals 3

    .prologue
    .line 527
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LEGAL_PRIVACYPOLICY_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    return-void
.end method

.method public onTermsOfUseDismissed()V
    .locals 3

    .prologue
    .line 549
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LEGAL_TERMSOFUSEOFLEGOAPPS_DISMISSED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    return-void
.end method

.method public onTermsOfUseFailed()V
    .locals 3

    .prologue
    .line 544
    iget-object v0, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbackObject:Ljava/lang/String;

    iget-object v1, p0, Lcom/lego/android2unitywrapper/LEGOIDEventHandler;->callbacks:[Ljava/lang/String;

    sget-object v2, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->LEGAL_TERMSOFUSEOFLEGOAPPS_FAILED:Lcom/lego/android2unitywrapper/CALLBACK_TYPES;

    invoke-virtual {v2}, Lcom/lego/android2unitywrapper/CALLBACK_TYPES;->ordinal()I

    move-result v2

    aget-object v1, v1, v2

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 545
    return-void
.end method

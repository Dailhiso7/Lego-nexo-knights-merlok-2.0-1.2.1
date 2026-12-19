.class public Lcom/lego/android/sdk/legoid/CurrentUser;
.super Ljava/lang/Object;
.source "CurrentUser.java"

# interfaces
.implements Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;


# instance fields
.field private context:Landroid/content/Context;

.field private handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

.field private observer:Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;


# direct methods
.method public constructor <init>(Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;Landroid/content/Context;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;
    .param p2, "ctx"    # Landroid/content/Context;

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/lego/android/sdk/legoid/CurrentUser;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;

    .line 33
    iput-object p2, p0, Lcom/lego/android/sdk/legoid/CurrentUser;->context:Landroid/content/Context;

    .line 34
    return-void
.end method

.method private callServiceWithNullGuid()V
    .locals 7

    .prologue
    .line 178
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v4

    const-string v5, "CurrentUserEndpoint"

    invoke-virtual {v4, v5}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 180
    .local v0, "currentUserUrl":Ljava/lang/String;
    const-string v3, "0"

    .line 181
    .local v3, "versionNr":Ljava/lang/String;
    const-string v2, "00000000-0000-0000-0000-000000000000"

    .line 183
    .local v2, "identificationNr":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 185
    sget-object v1, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 186
    .local v1, "experience":Ljava/lang/String;
    const-string v4, "?"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 188
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "&experience="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 195
    :goto_0
    const-string v4, "cookieTest"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    new-instance v4, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    iget-object v5, p0, Lcom/lego/android/sdk/legoid/CurrentUser;->context:Landroid/content/Context;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v4, p0, v5, v0, v6}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;-><init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v4, p0, Lcom/lego/android/sdk/legoid/CurrentUser;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    .line 198
    iget-object v4, p0, Lcom/lego/android/sdk/legoid/CurrentUser;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 199
    return-void

    .line 192
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "?experience="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private isNumeric(Ljava/lang/String;)Z
    .locals 2
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    .line 168
    :try_start_0
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 174
    const/4 v1, 0x1

    :goto_0
    return v1

    .line 170
    :catch_0
    move-exception v0

    .line 172
    .local v0, "nfe":Ljava/lang/NumberFormatException;
    const/4 v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 42
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/CurrentUser;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    if-eqz v0, :cond_0

    .line 43
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/CurrentUser;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->cancel(Z)Z

    .line 44
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 22

    .prologue
    .line 50
    invoke-static {}, Lcom/lego/android/sdk/core/CoreSettings;->getInstance()Lcom/lego/android/sdk/core/CoreSettings;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/lego/android/sdk/core/CoreSettings;->isEndpointReady()Z

    move-result v19

    if-eqz v19, :cond_b

    .line 52
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v19

    const-string v20, "LID1CookieName"

    invoke-virtual/range {v19 .. v20}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 53
    .local v4, "LID1CookieName":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v19

    const-string v20, "SessionIdentityCookieName"

    invoke-virtual/range {v19 .. v20}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 54
    .local v14, "sessionIdentityCookieName":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v19

    const-string v20, "SessionVersionCookieName"

    invoke-virtual/range {v19 .. v20}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 56
    .local v15, "sessionVersionCookieName":Ljava/lang/String;
    const-string v17, ""

    .line 57
    .local v17, "versionNr":Ljava/lang/String;
    const-string v12, ""

    .line 58
    .local v12, "identificationNr":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/sdk/core/LegoIdEndpointEntries;

    move-result-object v19

    const-string v20, "CurrentUserEndpoint"

    invoke-virtual/range {v19 .. v20}, Lcom/lego/android/sdk/core/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 60
    .local v10, "currentUserUrl":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v10}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 62
    .local v9, "cookies":Ljava/lang/String;
    if-nez v9, :cond_0

    .line 63
    const-string v9, ""

    .line 66
    :cond_0
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v19

    if-lez v19, :cond_a

    .line 68
    invoke-virtual {v9, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v19

    if-nez v19, :cond_1

    invoke-virtual {v9, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v19

    if-nez v19, :cond_1

    invoke-virtual {v9, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v19

    if-eqz v19, :cond_9

    .line 73
    :cond_1
    const-string v19, ";"

    invoke-static/range {v19 .. v19}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v9}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v18

    .line 75
    .local v18, "x":[Ljava/lang/String;
    move-object/from16 v0, v18

    array-length v0, v0

    move/from16 v20, v0

    const/16 v19, 0x0

    :goto_0
    move/from16 v0, v19

    move/from16 v1, v20

    if-ge v0, v1, :cond_4

    aget-object v5, v18, v19

    .line 77
    .local v5, "aX":Ljava/lang/String;
    const-string v21, "="

    invoke-static/range {v21 .. v21}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v0, v5}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v8

    .line 79
    .local v8, "cookieNameArr":[Ljava/lang/String;
    const/16 v21, 0x0

    aget-object v21, v8, v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 81
    .local v7, "cookieName":Ljava/lang/String;
    sget-object v21, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v0, v21

    invoke-virtual {v0, v15}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 82
    sget-object v21, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v0, v21

    invoke-virtual {v0, v7}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 84
    invoke-virtual {v7, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_3

    .line 86
    const-string v21, ""

    move-object/from16 v0, v21

    invoke-virtual {v5, v15, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v17

    .line 87
    const-string v21, "="

    invoke-static/range {v21 .. v21}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v21

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v6

    .line 88
    .local v6, "cleanup":[Ljava/lang/String;
    const/16 v21, 0x0

    aget-object v21, v6, v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    .line 90
    .local v16, "temp":Ljava/lang/String;
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-direct {v0, v1}, Lcom/lego/android/sdk/legoid/CurrentUser;->isNumeric(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_2

    .line 91
    move-object/from16 v17, v16

    .line 75
    .end local v6    # "cleanup":[Ljava/lang/String;
    .end local v16    # "temp":Ljava/lang/String;
    :cond_2
    :goto_1
    add-int/lit8 v19, v19, 0x1

    goto :goto_0

    .line 93
    :cond_3
    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_2

    .line 95
    const-string v21, ""

    move-object/from16 v0, v21

    invoke-virtual {v5, v15, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    .line 96
    const-string v21, "=|\\;"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 97
    .local v13, "result":[Ljava/lang/String;
    const/16 v21, 0x1

    aget-object v21, v13, v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    goto :goto_1

    .line 102
    .end local v5    # "aX":Ljava/lang/String;
    .end local v7    # "cookieName":Ljava/lang/String;
    .end local v8    # "cookieNameArr":[Ljava/lang/String;
    .end local v13    # "result":[Ljava/lang/String;
    :cond_4
    if-eqz v17, :cond_5

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v19

    if-eqz v19, :cond_5

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v19

    if-nez v19, :cond_6

    .line 104
    :cond_5
    const-string v17, "0"

    .line 105
    const-string v12, "00000000-0000-0000-0000-000000000000"

    .line 108
    :cond_6
    new-instance v19, Ljava/lang/StringBuilder;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v19

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v20, "/"

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v20, "/"

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 110
    sget-object v11, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 111
    .local v11, "experience":Ljava/lang/String;
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v19

    if-eqz v19, :cond_7

    .line 113
    const-string v19, "?"

    move-object/from16 v0, v19

    invoke-virtual {v10, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v19

    if-eqz v19, :cond_8

    .line 115
    new-instance v19, Ljava/lang/StringBuilder;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v19

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v20, "&experience="

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 124
    :cond_7
    :goto_2
    new-instance v19, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/legoid/CurrentUser;->context:Landroid/content/Context;

    move-object/from16 v20, v0

    new-instance v21, Ljava/util/ArrayList;

    invoke-direct/range {v21 .. v21}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    invoke-direct {v0, v1, v2, v10, v3}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;-><init>(Lcom/lego/android/sdk/core/interfaces/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/sdk/legoid/CurrentUser;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    .line 125
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/sdk/legoid/CurrentUser;->handler:Lcom/lego/android/sdk/core/LegoHTTPGetHandler;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    move/from16 v0, v20

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Lcom/lego/android/sdk/core/LegoHTTPGetHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 141
    .end local v4    # "LID1CookieName":Ljava/lang/String;
    .end local v9    # "cookies":Ljava/lang/String;
    .end local v10    # "currentUserUrl":Ljava/lang/String;
    .end local v11    # "experience":Ljava/lang/String;
    .end local v12    # "identificationNr":Ljava/lang/String;
    .end local v14    # "sessionIdentityCookieName":Ljava/lang/String;
    .end local v15    # "sessionVersionCookieName":Ljava/lang/String;
    .end local v17    # "versionNr":Ljava/lang/String;
    .end local v18    # "x":[Ljava/lang/String;
    :goto_3
    return-void

    .line 120
    .restart local v4    # "LID1CookieName":Ljava/lang/String;
    .restart local v9    # "cookies":Ljava/lang/String;
    .restart local v10    # "currentUserUrl":Ljava/lang/String;
    .restart local v11    # "experience":Ljava/lang/String;
    .restart local v12    # "identificationNr":Ljava/lang/String;
    .restart local v14    # "sessionIdentityCookieName":Ljava/lang/String;
    .restart local v15    # "sessionVersionCookieName":Ljava/lang/String;
    .restart local v17    # "versionNr":Ljava/lang/String;
    .restart local v18    # "x":[Ljava/lang/String;
    :cond_8
    new-instance v19, Ljava/lang/StringBuilder;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v19

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v20, "?experience="

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    .line 129
    .end local v11    # "experience":Ljava/lang/String;
    .end local v18    # "x":[Ljava/lang/String;
    :cond_9
    invoke-direct/range {p0 .. p0}, Lcom/lego/android/sdk/legoid/CurrentUser;->callServiceWithNullGuid()V

    goto :goto_3

    .line 134
    :cond_a
    invoke-direct/range {p0 .. p0}, Lcom/lego/android/sdk/legoid/CurrentUser;->callServiceWithNullGuid()V

    goto :goto_3

    .line 139
    .end local v4    # "LID1CookieName":Ljava/lang/String;
    .end local v9    # "cookies":Ljava/lang/String;
    .end local v10    # "currentUserUrl":Ljava/lang/String;
    .end local v12    # "identificationNr":Ljava/lang/String;
    .end local v14    # "sessionIdentityCookieName":Ljava/lang/String;
    .end local v15    # "sessionVersionCookieName":Ljava/lang/String;
    .end local v17    # "versionNr":Ljava/lang/String;
    :cond_b
    const-string v19, "Login"

    const-string v20, "Endpoint is not ready"

    invoke-static/range {v19 .. v20}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3
.end method

.method public onNotifyCallerOnConnectionFailure(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "connectionError"    # Lcom/lego/android/sdk/core/ConnectionErrors;
    .param p2, "connectionMessage"    # Ljava/lang/String;

    .prologue
    .line 146
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/CurrentUser;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;->onCurrentUserRequestFailed(Lcom/lego/android/sdk/core/ConnectionErrors;Ljava/lang/String;)V

    .line 147
    return-void
.end method

.method public onNotifyCallerOnPostExecute([B)V
    .locals 4
    .param p1, "arg0"    # [B

    .prologue
    .line 155
    const/4 v1, 0x0

    .line 157
    .local v1, "str":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, p1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v1    # "str":Ljava/lang/String;
    .local v2, "str":Ljava/lang/String;
    move-object v1, v2

    .line 161
    .end local v2    # "str":Ljava/lang/String;
    .restart local v1    # "str":Ljava/lang/String;
    :goto_0
    iget-object v3, p0, Lcom/lego/android/sdk/legoid/CurrentUser;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;

    invoke-interface {v3, v1}, Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;->onCurrentUserRequestComplete(Ljava/lang/String;)V

    .line 162
    return-void

    .line 158
    :catch_0
    move-exception v0

    .line 159
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0
.end method

.method public onNotifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 151
    iget-object v0, p0, Lcom/lego/android/sdk/legoid/CurrentUser;->observer:Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/legoid/Interfaces/ICurrentUser;->onCurrentUserRequestCancelled(Ljava/lang/Boolean;)V

    .line 152
    return-void
.end method

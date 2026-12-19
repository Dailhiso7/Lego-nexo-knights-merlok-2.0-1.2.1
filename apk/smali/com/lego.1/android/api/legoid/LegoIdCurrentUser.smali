.class public Lcom/lego/android/api/legoid/LegoIdCurrentUser;
.super Ljava/lang/Object;
.source "LegoIdCurrentUser.java"

# interfaces
.implements Lcom/lego/android/api/core/IAsyncCaller;


# instance fields
.field private context:Landroid/content/Context;

.field private handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

.field private observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;


# direct methods
.method public constructor <init>(Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;Landroid/content/Context;)V
    .locals 0
    .param p1, "obs"    # Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;
    .param p2, "ctx"    # Landroid/content/Context;

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;

    .line 32
    iput-object p2, p0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->context:Landroid/content/Context;

    .line 33
    return-void
.end method

.method private callServiceWithNullGuid()V
    .locals 7

    .prologue
    .line 139
    const-string v3, ""

    .line 140
    .local v3, "versionNr":Ljava/lang/String;
    const-string v2, ""

    .line 141
    .local v2, "identificationNr":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v4

    const-string v5, "CurrentUserEndpoint"

    invoke-virtual {v4, v5}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 143
    .local v0, "currentUserUrl":Ljava/lang/String;
    const-string v3, "0"

    .line 144
    const-string v2, "00000000-0000-0000-0000-000000000000"

    .line 146
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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

    .line 148
    sget-object v1, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 149
    .local v1, "experience":Ljava/lang/String;
    const-string v4, "?"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 151
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "&experience="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 158
    :goto_0
    const-string v4, "cookieTest"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    new-instance v4, Lcom/lego/android/api/core/LegoHTTPGetHandler;

    iget-object v5, p0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->context:Landroid/content/Context;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v4, p0, v5, v0, v6}, Lcom/lego/android/api/core/LegoHTTPGetHandler;-><init>(Lcom/lego/android/api/core/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v4, p0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    .line 161
    iget-object v4, p0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/lego/android/api/core/LegoHTTPGetHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 162
    return-void

    .line 155
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "?experience="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method


# virtual methods
.method public cancelRequest()V
    .locals 2

    .prologue
    .line 37
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    if-eqz v0, :cond_0

    .line 38
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/lego/android/api/core/LegoHTTPGetHandler;->cancel(Z)Z

    .line 39
    :cond_0
    return-void
.end method

.method public executeRequest()V
    .locals 22

    .prologue
    .line 46
    invoke-static {}, Lcom/lego/android/api/core/CoreSettings;->getInstance()Lcom/lego/android/api/core/CoreSettings;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/lego/android/api/core/CoreSettings;->isEndpointReady()Z

    move-result v19

    if-eqz v19, :cond_b

    .line 48
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v19

    const-string v20, "LID1CookieName"

    invoke-virtual/range {v19 .. v20}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 49
    .local v4, "LID1CookieName":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v19

    const-string v20, "SessionIdentityCookieName"

    invoke-virtual/range {v19 .. v20}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 50
    .local v14, "sessionIdentityCookieName":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v19

    const-string v20, "SessionVersionCookieName"

    invoke-virtual/range {v19 .. v20}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromCookiesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 52
    .local v15, "sessionVersionCookieName":Ljava/lang/String;
    const-string v17, ""

    .line 53
    .local v17, "versionNr":Ljava/lang/String;
    const-string v12, ""

    .line 54
    .local v12, "identificationNr":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->getInstance()Lcom/lego/android/api/legoid/LegoIdEndpointEntries;

    move-result-object v19

    const-string v20, "CurrentUserEndpoint"

    invoke-virtual/range {v19 .. v20}, Lcom/lego/android/api/legoid/LegoIdEndpointEntries;->returnEntryFromResourcesHashMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 56
    .local v9, "currentUserUrl":Ljava/lang/String;
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v9}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 58
    .local v8, "cookies":Ljava/lang/String;
    if-nez v8, :cond_0

    .line 59
    const-string v8, ""

    .line 62
    :cond_0
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v19

    if-lez v19, :cond_a

    .line 64
    invoke-virtual {v8, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v19

    if-nez v19, :cond_1

    invoke-virtual {v8, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v19

    if-nez v19, :cond_1

    invoke-virtual {v8, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v19

    if-eqz v19, :cond_9

    .line 69
    :cond_1
    const/16 v18, 0x0

    .line 70
    .local v18, "x":[Ljava/lang/String;
    const-string v19, ";"

    invoke-static/range {v19 .. v19}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v8}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v18

    .line 72
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_0
    move-object/from16 v0, v18

    array-length v0, v0

    move/from16 v19, v0

    move/from16 v0, v19

    if-lt v11, v0, :cond_5

    .line 99
    if-eqz v17, :cond_2

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v19

    if-eqz v19, :cond_2

    if-eqz v12, :cond_2

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v19

    if-nez v19, :cond_3

    .line 101
    :cond_2
    const-string v17, "0"

    .line 102
    const-string v12, "00000000-0000-0000-0000-000000000000"

    .line 105
    :cond_3
    new-instance v19, Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    invoke-direct/range {v19 .. v20}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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

    move-result-object v9

    .line 107
    sget-object v10, Lcom/lego/android/api/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 108
    .local v10, "experience":Ljava/lang/String;
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v19

    if-eqz v19, :cond_4

    if-eqz v10, :cond_4

    .line 111
    const-string v19, "?"

    move-object/from16 v0, v19

    invoke-virtual {v9, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v19

    if-eqz v19, :cond_8

    .line 113
    new-instance v19, Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    invoke-direct/range {v19 .. v20}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v20, "&experience="

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 121
    :cond_4
    :goto_1
    new-instance v19, Lcom/lego/android/api/core/LegoHTTPGetHandler;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->context:Landroid/content/Context;

    move-object/from16 v20, v0

    new-instance v21, Ljava/util/ArrayList;

    invoke-direct/range {v21 .. v21}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    invoke-direct {v0, v1, v2, v9, v3}, Lcom/lego/android/api/core/LegoHTTPGetHandler;-><init>(Lcom/lego/android/api/core/IAsyncCaller;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    .line 122
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->handler:Lcom/lego/android/api/core/LegoHTTPGetHandler;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    move/from16 v0, v20

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v20, v0

    invoke-virtual/range {v19 .. v20}, Lcom/lego/android/api/core/LegoHTTPGetHandler;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 136
    .end local v4    # "LID1CookieName":Ljava/lang/String;
    .end local v8    # "cookies":Ljava/lang/String;
    .end local v9    # "currentUserUrl":Ljava/lang/String;
    .end local v10    # "experience":Ljava/lang/String;
    .end local v11    # "i":I
    .end local v12    # "identificationNr":Ljava/lang/String;
    .end local v14    # "sessionIdentityCookieName":Ljava/lang/String;
    .end local v15    # "sessionVersionCookieName":Ljava/lang/String;
    .end local v17    # "versionNr":Ljava/lang/String;
    .end local v18    # "x":[Ljava/lang/String;
    :goto_2
    return-void

    .line 74
    .restart local v4    # "LID1CookieName":Ljava/lang/String;
    .restart local v8    # "cookies":Ljava/lang/String;
    .restart local v9    # "currentUserUrl":Ljava/lang/String;
    .restart local v11    # "i":I
    .restart local v12    # "identificationNr":Ljava/lang/String;
    .restart local v14    # "sessionIdentityCookieName":Ljava/lang/String;
    .restart local v15    # "sessionVersionCookieName":Ljava/lang/String;
    .restart local v17    # "versionNr":Ljava/lang/String;
    .restart local v18    # "x":[Ljava/lang/String;
    :cond_5
    const/4 v7, 0x0

    .line 75
    .local v7, "cookieNameArr":[Ljava/lang/String;
    const-string v19, "="

    invoke-static/range {v19 .. v19}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v19

    aget-object v20, v18, v11

    invoke-virtual/range {v19 .. v20}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v7

    .line 76
    const/16 v19, 0x0

    aget-object v19, v7, v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 78
    .local v6, "cookieName":Ljava/lang/String;
    sget-object v19, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v0, v19

    invoke-virtual {v0, v15}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 79
    sget-object v19, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object/from16 v0, v19

    invoke-virtual {v0, v6}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 81
    invoke-virtual {v6, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_7

    .line 83
    aget-object v19, v18, v11

    const-string v20, ""

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v0, v15, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v17

    .line 84
    const-string v19, "="

    invoke-static/range {v19 .. v19}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v19

    move-object/from16 v0, v19

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v5

    .line 85
    .local v5, "cleanup":[Ljava/lang/String;
    const/16 v19, 0x0

    aget-object v19, v5, v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    .line 87
    .local v16, "temp":Ljava/lang/String;
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->isNumeric(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_6

    .line 88
    move-object/from16 v17, v16

    .line 72
    .end local v5    # "cleanup":[Ljava/lang/String;
    .end local v16    # "temp":Ljava/lang/String;
    :cond_6
    :goto_3
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    .line 91
    :cond_7
    invoke-virtual {v6, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_6

    .line 93
    aget-object v19, v18, v11

    const-string v20, ""

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-virtual {v0, v15, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    .line 94
    const-string v19, "=|\\;"

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 95
    .local v13, "result":[Ljava/lang/String;
    const/16 v19, 0x1

    aget-object v19, v13, v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    goto :goto_3

    .line 118
    .end local v6    # "cookieName":Ljava/lang/String;
    .end local v7    # "cookieNameArr":[Ljava/lang/String;
    .end local v13    # "result":[Ljava/lang/String;
    .restart local v10    # "experience":Ljava/lang/String;
    :cond_8
    new-instance v19, Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    invoke-direct/range {v19 .. v20}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v20, "?experience="

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto/16 :goto_1

    .line 125
    .end local v10    # "experience":Ljava/lang/String;
    .end local v11    # "i":I
    .end local v18    # "x":[Ljava/lang/String;
    :cond_9
    invoke-direct/range {p0 .. p0}, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->callServiceWithNullGuid()V

    goto/16 :goto_2

    .line 129
    :cond_a
    invoke-direct/range {p0 .. p0}, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->callServiceWithNullGuid()V

    goto/16 :goto_2

    .line 134
    .end local v4    # "LID1CookieName":Ljava/lang/String;
    .end local v8    # "cookies":Ljava/lang/String;
    .end local v9    # "currentUserUrl":Ljava/lang/String;
    .end local v12    # "identificationNr":Ljava/lang/String;
    .end local v14    # "sessionIdentityCookieName":Ljava/lang/String;
    .end local v15    # "sessionVersionCookieName":Ljava/lang/String;
    .end local v17    # "versionNr":Ljava/lang/String;
    :cond_b
    const-string v19, "LegoIdLogInHandler"

    const-string v20, "Endpoint is not ready"

    invoke-static/range {v19 .. v20}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2
.end method

.method public isNumeric(Ljava/lang/String;)Z
    .locals 2
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    .line 189
    :try_start_0
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 195
    const/4 v1, 0x1

    :goto_0
    return v1

    .line 191
    :catch_0
    move-exception v0

    .line 193
    .local v0, "nfe":Ljava/lang/NumberFormatException;
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public notifyCallerOnConnectionFailure(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V
    .locals 1
    .param p1, "connectionError"    # Lcom/lego/android/api/core/ConnectionErrors;
    .param p2, "connectionMessage"    # Ljava/lang/String;

    .prologue
    .line 167
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;

    invoke-interface {v0, p1, p2}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;->onCurrentUserRequestFailed(Lcom/lego/android/api/core/ConnectionErrors;Ljava/lang/String;)V

    .line 168
    return-void
.end method

.method public notifyCallerOnPostExecute([B)V
    .locals 4
    .param p1, "arg0"    # [B

    .prologue
    .line 176
    const/4 v1, 0x0

    .line 178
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

    .line 182
    .end local v2    # "str":Ljava/lang/String;
    .restart local v1    # "str":Ljava/lang/String;
    :goto_0
    iget-object v3, p0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;

    invoke-interface {v3, v1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;->onCurrentUserRequestComplete(Ljava/lang/String;)V

    .line 183
    return-void

    .line 179
    :catch_0
    move-exception v0

    .line 180
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0
.end method

.method public notifyCallerOnRequestCancelled()V
    .locals 2

    .prologue
    .line 172
    iget-object v0, p0, Lcom/lego/android/api/legoid/LegoIdCurrentUser;->observer:Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/api/legoid/Interfaces/ILegoIdCurrentUser;->onCurrentUserRequestCancelled(Ljava/lang/Boolean;)V

    .line 173
    return-void
.end method

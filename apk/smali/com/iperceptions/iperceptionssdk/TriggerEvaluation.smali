.class Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;
.super Ljava/lang/Object;
.source "TriggerEvaluation.java"


# instance fields
.field private config:Lcom/iperceptions/iperceptionssdk/Config;


# direct methods
.method public constructor <init>(Lcom/iperceptions/iperceptionssdk/Config;)V
    .locals 0
    .param p1, "config"    # Lcom/iperceptions/iperceptionssdk/Config;

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;->config:Lcom/iperceptions/iperceptionssdk/Config;

    .line 29
    return-void
.end method

.method private evaluateCondition(Lorg/json/JSONObject;Ljava/util/Hashtable;)Z
    .locals 13
    .param p1, "jsonCondition"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    .local p2, "variables":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    const/16 v12, 0xb

    .line 244
    const/4 v1, 0x0

    .line 246
    .local v1, "conditionResult":Z
    const-string v9, "Value"

    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 247
    .local v3, "conditionVariableValue":Ljava/lang/String;
    const-string v9, "ConditionOperationId"

    .line 248
    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 250
    .local v0, "conditionOperationId":I
    const-string v9, "ConditionVariable"

    .line 251
    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 252
    .local v4, "jsonConditionVariable":Lorg/json/JSONObject;
    const-string v9, "Value"

    .line 253
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 255
    .local v2, "conditionVariableName":Ljava/lang/String;
    const/4 v5, 0x0

    .line 256
    .local v5, "variableExists":Z
    invoke-virtual {p2}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v7

    .line 257
    .local v7, "variableNames":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    :cond_0
    invoke-interface {v7}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 258
    invoke-interface {v7}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 259
    .local v6, "variableName":Ljava/lang/String;
    invoke-virtual {p2, v6}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 261
    .local v8, "variableValue":Ljava/lang/String;
    if-ne v0, v12, :cond_3

    .line 263
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 265
    const/4 v5, 0x1

    .line 284
    .end local v6    # "variableName":Ljava/lang/String;
    .end local v8    # "variableValue":Ljava/lang/String;
    :cond_1
    :goto_0
    if-ne v0, v12, :cond_2

    if-nez v5, :cond_2

    .line 286
    const/4 v1, 0x1

    .line 288
    .end local v1    # "conditionResult":Z
    :cond_2
    return v1

    .line 269
    .restart local v1    # "conditionResult":Z
    .restart local v6    # "variableName":Ljava/lang/String;
    .restart local v8    # "variableValue":Ljava/lang/String;
    :cond_3
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 270
    invoke-direct {p0, v0, v8, v3}, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;->evaluateOperation(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 272
    const-string v9, "iPerceptions SDK"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Condition matched. Variable Name: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", Variable Value:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", Condition Variable Operation:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", Condition Variable Value:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    const/4 v1, 0x1

    .line 279
    goto :goto_0
.end method

.method private evaluateOperation(ILjava/lang/String;Ljava/lang/String;)Z
    .locals 5
    .param p1, "operationId"    # I
    .param p2, "lValue"    # Ljava/lang/String;
    .param p3, "rValue"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 293
    packed-switch p1, :pswitch_data_0

    move v1, v2

    .line 329
    :cond_0
    :goto_0
    return v1

    .line 295
    :pswitch_0
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    .line 297
    :pswitch_1
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v1, v2

    goto :goto_0

    .line 299
    :pswitch_2
    invoke-virtual {p2, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    goto :goto_0

    .line 301
    :pswitch_3
    invoke-virtual {p2, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    goto :goto_0

    .line 303
    :pswitch_4
    invoke-virtual {p2, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v1, v2

    goto :goto_0

    .line 305
    :pswitch_5
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    .line 307
    :pswitch_6
    invoke-virtual {p2, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    goto :goto_0

    .line 310
    :pswitch_7
    :try_start_0
    invoke-static {p2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v4

    cmpg-float v3, v3, v4

    if-ltz v3, :cond_0

    move v1, v2

    goto :goto_0

    .line 312
    :catch_0
    move-exception v0

    .local v0, "ex":Ljava/lang/Exception;
    move v1, v2

    .line 314
    goto :goto_0

    .line 318
    .end local v0    # "ex":Ljava/lang/Exception;
    :pswitch_8
    :try_start_1
    invoke-static {p2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-result v4

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_0

    move v1, v2

    goto :goto_0

    .line 320
    :catch_1
    move-exception v0

    .restart local v0    # "ex":Ljava/lang/Exception;
    move v1, v2

    .line 322
    goto :goto_0

    .line 325
    .end local v0    # "ex":Ljava/lang/Exception;
    :pswitch_9
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    move v1, v2

    goto :goto_0

    .line 327
    :pswitch_a
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    goto :goto_0

    .line 293
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
    .end packed-switch
.end method

.method private evaluateReInvite(III)Z
    .locals 15
    .param p1, "projectId"    # I
    .param p2, "reInviteDays"    # I
    .param p3, "reInviteOtherDays"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .prologue
    .line 203
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v11, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v3, v11}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 204
    .local v3, "dateFormatter":Ljava/text/SimpleDateFormat;
    new-instance v10, Ljava/util/Date;

    invoke-direct {v10}, Ljava/util/Date;-><init>()V

    .line 206
    .local v10, "today":Ljava/util/Date;
    iget-object v11, p0, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;->config:Lcom/iperceptions/iperceptionssdk/Config;

    move/from16 v0, p1

    invoke-virtual {v11, v0}, Lcom/iperceptions/iperceptionssdk/Config;->getLastTriggeredDate(I)Ljava/lang/String;

    move-result-object v8

    .line 209
    .local v8, "lastTriggeredDate":Ljava/lang/String;
    invoke-virtual {v3, v8}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v11

    invoke-static {v11, v10}, Lcom/iperceptions/iperceptionssdk/Helper;->getDifferenceDays(Ljava/util/Date;Ljava/util/Date;)J

    move-result-wide v4

    .line 212
    .local v4, "differenceDays":J
    move/from16 v0, p2

    int-to-long v12, v0

    cmp-long v11, v4, v12

    if-ltz v11, :cond_3

    .line 214
    new-instance v9, Ljava/util/Date;

    const-wide/16 v12, 0x0

    invoke-direct {v9, v12, v13}, Ljava/util/Date;-><init>(J)V

    .line 217
    .local v9, "latestTriggeredDate":Ljava/util/Date;
    iget-object v11, p0, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;->config:Lcom/iperceptions/iperceptionssdk/Config;

    invoke-virtual {v11}, Lcom/iperceptions/iperceptionssdk/Config;->getAllPreferences()Ljava/util/Map;

    move-result-object v2

    .line 218
    .local v2, "allEntries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_0
    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 219
    .local v6, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    const-string v13, "iPerceptions_LastTriggeredDate"

    invoke-virtual {v11, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 221
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "_"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    move/from16 v0, p1

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    .line 223
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    .line 222
    invoke-virtual {v3, v11}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    .line 225
    .local v7, "lastOtherTriggeredDate":Ljava/util/Date;
    invoke-virtual {v9, v7}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result v11

    if-gez v11, :cond_0

    .line 226
    move-object v9, v7

    goto :goto_0

    .line 233
    .end local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v7    # "lastOtherTriggeredDate":Ljava/util/Date;
    :cond_1
    invoke-static {v9, v10}, Lcom/iperceptions/iperceptionssdk/Helper;->getDifferenceDays(Ljava/util/Date;Ljava/util/Date;)J

    move-result-wide v4

    .line 234
    move/from16 v0, p3

    int-to-long v12, v0

    cmp-long v11, v4, v12

    if-ltz v11, :cond_2

    const/4 v11, 0x1

    .line 236
    .end local v2    # "allEntries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    .end local v9    # "latestTriggeredDate":Ljava/util/Date;
    :goto_1
    return v11

    .line 234
    .restart local v2    # "allEntries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    .restart local v9    # "latestTriggeredDate":Ljava/util/Date;
    :cond_2
    const/4 v11, 0x0

    goto :goto_1

    .line 236
    .end local v2    # "allEntries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    .end local v9    # "latestTriggeredDate":Ljava/util/Date;
    :cond_3
    const/4 v11, 0x0

    goto :goto_1
.end method


# virtual methods
.method public evaluate(Lorg/json/JSONObject;Ljava/util/Hashtable;Ljava/util/Hashtable;)Lcom/iperceptions/iperceptionssdk/Project;
    .locals 38
    .param p1, "json"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Float;",
            ">;)",
            "Lcom/iperceptions/iperceptionssdk/Project;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/text/ParseException;
        }
    .end annotation

    .prologue
    .line 33
    .local p2, "variables":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .local p3, "triggerRates":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/Integer;Ljava/lang/Float;>;"
    const/16 v31, 0x0

    .line 34
    .local v31, "surveyId":I
    const/16 v32, 0x0

    .line 35
    .local v32, "surveyLangId":I
    const/4 v5, 0x0

    .line 36
    .local v5, "commentCardId":I
    const/4 v6, 0x0

    .line 38
    .local v6, "commentCardLangId":I
    new-instance v27, Ljava/util/Random;

    invoke-direct/range {v27 .. v27}, Ljava/util/Random;-><init>()V

    .line 40
    .local v27, "random":Ljava/util/Random;
    const-string v36, "Invites"

    move-object/from16 v0, p1

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    .line 42
    .local v14, "jsonProjectArray":Lorg/json/JSONArray;
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 43
    .local v15, "jsonProjectList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/json/JSONObject;>;"
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v36

    move/from16 v0, v36

    if-ge v8, v0, :cond_0

    .line 45
    invoke-virtual {v14, v8}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v36

    check-cast v36, Lorg/json/JSONObject;

    move-object/from16 v0, v36

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 47
    :cond_0
    invoke-static {v15}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    .line 49
    const/4 v8, 0x0

    :goto_1
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v36

    move/from16 v0, v36

    if-ge v8, v0, :cond_1

    .line 51
    const/16 v25, 0x0

    .line 52
    .local v25, "projectId":I
    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/json/JSONObject;

    .line 53
    .local v13, "jsonProject":Lorg/json/JSONObject;
    const-string v36, "ProjectId"

    move-object/from16 v0, v36

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v36

    if-eqz v36, :cond_5

    const-string v36, "TemplateId"

    move-object/from16 v0, v36

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v36

    if-eqz v36, :cond_5

    .line 55
    const-string v36, "ProjectId"

    move-object/from16 v0, v36

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v25

    .line 56
    const-string v36, "TemplateId"

    move-object/from16 v0, v36

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v36

    const/16 v37, -0xa

    move/from16 v0, v36

    move/from16 v1, v37

    if-ne v0, v1, :cond_3

    const/16 v26, 0x1

    .line 58
    .local v26, "projectIsCommentCard":Z
    :goto_2
    if-lez v25, :cond_5

    .line 62
    if-lez v31, :cond_4

    .line 187
    .end local v13    # "jsonProject":Lorg/json/JSONObject;
    .end local v25    # "projectId":I
    .end local v26    # "projectIsCommentCard":Z
    :cond_1
    const/16 v24, 0x0

    .line 188
    .local v24, "project":Lcom/iperceptions/iperceptionssdk/Project;
    if-lez v31, :cond_15

    .line 190
    new-instance v24, Lcom/iperceptions/iperceptionssdk/Project;

    .end local v24    # "project":Lcom/iperceptions/iperceptionssdk/Project;
    const/16 v36, 0x0

    move-object/from16 v0, v24

    move/from16 v1, v31

    move/from16 v2, v32

    move/from16 v3, v36

    invoke-direct {v0, v1, v2, v3}, Lcom/iperceptions/iperceptionssdk/Project;-><init>(IIZ)V

    .line 197
    .restart local v24    # "project":Lcom/iperceptions/iperceptionssdk/Project;
    :cond_2
    :goto_3
    return-object v24

    .line 56
    .end local v24    # "project":Lcom/iperceptions/iperceptionssdk/Project;
    .restart local v13    # "jsonProject":Lorg/json/JSONObject;
    .restart local v25    # "projectId":I
    :cond_3
    const/16 v26, 0x0

    goto :goto_2

    .line 69
    .restart local v26    # "projectIsCommentCard":Z
    :cond_4
    if-eqz v26, :cond_6

    if-lez v5, :cond_6

    .line 49
    .end local v26    # "projectIsCommentCard":Z
    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 74
    .restart local v26    # "projectIsCommentCard":Z
    :cond_6
    const-string v36, "ProjectInviteTriggers"

    move-object/from16 v0, v36

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v17

    .line 76
    .local v17, "jsonTriggerArray":Lorg/json/JSONArray;
    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    .line 77
    .local v19, "jsonTriggerList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/json/JSONObject;>;"
    const/4 v11, 0x0

    .local v11, "j":I
    :goto_4
    invoke-virtual/range {v17 .. v17}, Lorg/json/JSONArray;->length()I

    move-result v36

    move/from16 v0, v36

    if-ge v11, v0, :cond_7

    .line 79
    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v36

    check-cast v36, Lorg/json/JSONObject;

    move-object/from16 v0, v19

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 81
    :cond_7
    invoke-static/range {v19 .. v19}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    .line 83
    const/4 v11, 0x0

    :goto_5
    invoke-virtual/range {v19 .. v19}, Ljava/util/ArrayList;->size()I

    move-result v36

    move/from16 v0, v36

    if-ge v11, v0, :cond_5

    .line 85
    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lorg/json/JSONObject;

    .line 86
    .local v16, "jsonTrigger":Lorg/json/JSONObject;
    const-string v36, "InviteTypeId"

    move-object/from16 v0, v16

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v36

    const/16 v37, 0x2

    move/from16 v0, v36

    move/from16 v1, v37

    if-ne v0, v1, :cond_8

    .line 89
    if-nez v26, :cond_9

    if-nez v31, :cond_9

    .line 91
    const-string v36, "ReInviteProject"

    move-object/from16 v0, v36

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v29

    .line 92
    .local v29, "reInviteDays":I
    const-string v36, "ReInviteOtherProject"

    move-object/from16 v0, v36

    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v30

    .line 93
    .local v30, "reInviteOtherDays":I
    move-object/from16 v0, p0

    move/from16 v1, v25

    move/from16 v2, v29

    move/from16 v3, v30

    invoke-direct {v0, v1, v2, v3}, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;->evaluateReInvite(III)Z

    move-result v36

    if-nez v36, :cond_9

    .line 95
    const-string v36, "iPerceptions SDK"

    const-string v37, "Cannot be re-invited"

    invoke-static/range {v36 .. v37}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    .end local v29    # "reInviteDays":I
    .end local v30    # "reInviteOtherDays":I
    :cond_8
    :goto_6
    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 102
    :cond_9
    const-string v36, "IsActive"

    move-object/from16 v0, v16

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v9

    .line 103
    .local v9, "isActive":Z
    const-wide/16 v22, 0x0

    .line 104
    .local v22, "mobileRate":D
    const-wide/16 v34, 0x0

    .line 107
    .local v34, "tabletRate":D
    :try_start_0
    const-string v36, "MobileRate"

    move-object/from16 v0, v16

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v22

    .line 108
    const-string v36, "TabletRate"

    move-object/from16 v0, v16

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v34

    .line 113
    :goto_7
    const-string v36, "LanguageId"

    move-object/from16 v0, v16

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v21

    .line 114
    .local v21, "langId":I
    const-string v36, "Id"

    move-object/from16 v0, v16

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v33

    .line 115
    .local v33, "triggerId":I
    if-eqz v9, :cond_8

    .line 117
    const/high16 v28, -0x40800000    # -1.0f

    .line 118
    .local v28, "randomRate":F
    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    move-object/from16 v0, p3

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v36

    if-eqz v36, :cond_a

    .line 120
    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    move-object/from16 v0, p3

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v36

    check-cast v36, Ljava/lang/Float;

    invoke-virtual/range {v36 .. v36}, Ljava/lang/Float;->floatValue()F

    move-result v28

    .line 123
    :cond_a
    if-nez v26, :cond_b

    const/16 v36, 0x0

    cmpg-float v36, v28, v36

    if-gez v36, :cond_b

    .line 126
    invoke-virtual/range {v27 .. v27}, Ljava/util/Random;->nextFloat()F

    move-result v36

    const/high16 v37, 0x42c80000    # 100.0f

    mul-float v28, v36, v37

    .line 127
    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    invoke-static/range {v28 .. v28}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v37

    move-object/from16 v0, p3

    move-object/from16 v1, v36

    move-object/from16 v2, v37

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    :cond_b
    if-nez v26, :cond_d

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;->config:Lcom/iperceptions/iperceptionssdk/Config;

    move-object/from16 v36, v0

    .line 131
    invoke-virtual/range {v36 .. v36}, Lcom/iperceptions/iperceptionssdk/Config;->isTablet()Z

    move-result v36

    if-nez v36, :cond_c

    move/from16 v0, v28

    float-to-double v0, v0

    move-wide/from16 v36, v0

    cmpg-double v36, v36, v22

    if-lez v36, :cond_d

    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;->config:Lcom/iperceptions/iperceptionssdk/Config;

    move-object/from16 v36, v0

    .line 132
    invoke-virtual/range {v36 .. v36}, Lcom/iperceptions/iperceptionssdk/Config;->isTablet()Z

    move-result v36

    if-eqz v36, :cond_14

    move/from16 v0, v28

    float-to-double v0, v0

    move-wide/from16 v36, v0

    cmpg-double v36, v36, v34

    if-gtz v36, :cond_14

    .line 135
    :cond_d
    const-string v36, "ProjectInviteTriggerConditions"

    .line 136
    move-object/from16 v0, v16

    move-object/from16 v1, v36

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v18

    .line 137
    .local v18, "jsonTriggerConditions":Lorg/json/JSONArray;
    const/4 v4, 0x0

    .line 138
    .local v4, "canTrigger":Z
    const/16 v20, 0x0

    .local v20, "k":I
    :goto_8
    invoke-virtual/range {v18 .. v18}, Lorg/json/JSONArray;->length()I

    move-result v36

    move/from16 v0, v20

    move/from16 v1, v36

    if-ge v0, v1, :cond_12

    .line 141
    move-object/from16 v0, v18

    move/from16 v1, v20

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 142
    .local v12, "jsonCondition":Lorg/json/JSONObject;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-direct {v0, v12, v1}, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;->evaluateCondition(Lorg/json/JSONObject;Ljava/util/Hashtable;)Z

    move-result v7

    .line 144
    .local v7, "conditionResult":Z
    const-string v36, "IsAnd"

    .line 145
    move-object/from16 v0, v36

    invoke-virtual {v12, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v10

    .line 146
    .local v10, "isAnd":Z
    if-eqz v10, :cond_f

    invoke-virtual/range {v18 .. v18}, Lorg/json/JSONArray;->length()I

    move-result v36

    const/16 v37, 0x1

    move/from16 v0, v36

    move/from16 v1, v37

    if-le v0, v1, :cond_f

    .line 148
    if-eqz v4, :cond_e

    if-eqz v7, :cond_e

    const/4 v4, 0x1

    .line 138
    :goto_9
    add-int/lit8 v20, v20, 0x1

    goto :goto_8

    .line 148
    :cond_e
    const/4 v4, 0x0

    goto :goto_9

    .line 152
    :cond_f
    if-nez v4, :cond_10

    if-eqz v7, :cond_11

    :cond_10
    const/4 v4, 0x1

    :goto_a
    goto :goto_9

    :cond_11
    const/4 v4, 0x0

    goto :goto_a

    .line 156
    .end local v7    # "conditionResult":Z
    .end local v10    # "isAnd":Z
    .end local v12    # "jsonCondition":Lorg/json/JSONObject;
    :cond_12
    if-eqz v4, :cond_8

    .line 160
    if-eqz v26, :cond_13

    .line 163
    move/from16 v5, v25

    .line 164
    move/from16 v6, v21

    goto/16 :goto_6

    .line 168
    :cond_13
    move/from16 v31, v25

    .line 169
    move/from16 v32, v21

    goto/16 :goto_6

    .line 175
    .end local v4    # "canTrigger":Z
    .end local v18    # "jsonTriggerConditions":Lorg/json/JSONArray;
    .end local v20    # "k":I
    :cond_14
    if-nez v26, :cond_8

    goto/16 :goto_6

    .line 192
    .end local v9    # "isActive":Z
    .end local v11    # "j":I
    .end local v13    # "jsonProject":Lorg/json/JSONObject;
    .end local v16    # "jsonTrigger":Lorg/json/JSONObject;
    .end local v17    # "jsonTriggerArray":Lorg/json/JSONArray;
    .end local v19    # "jsonTriggerList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/json/JSONObject;>;"
    .end local v21    # "langId":I
    .end local v22    # "mobileRate":D
    .end local v25    # "projectId":I
    .end local v26    # "projectIsCommentCard":Z
    .end local v28    # "randomRate":F
    .end local v33    # "triggerId":I
    .end local v34    # "tabletRate":D
    .restart local v24    # "project":Lcom/iperceptions/iperceptionssdk/Project;
    :cond_15
    if-lez v5, :cond_2

    .line 194
    new-instance v24, Lcom/iperceptions/iperceptionssdk/Project;

    .end local v24    # "project":Lcom/iperceptions/iperceptionssdk/Project;
    const/16 v36, 0x1

    move-object/from16 v0, v24

    move/from16 v1, v36

    invoke-direct {v0, v5, v6, v1}, Lcom/iperceptions/iperceptionssdk/Project;-><init>(IIZ)V

    .restart local v24    # "project":Lcom/iperceptions/iperceptionssdk/Project;
    goto/16 :goto_3

    .line 110
    .end local v24    # "project":Lcom/iperceptions/iperceptionssdk/Project;
    .restart local v9    # "isActive":Z
    .restart local v11    # "j":I
    .restart local v13    # "jsonProject":Lorg/json/JSONObject;
    .restart local v16    # "jsonTrigger":Lorg/json/JSONObject;
    .restart local v17    # "jsonTriggerArray":Lorg/json/JSONArray;
    .restart local v19    # "jsonTriggerList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/json/JSONObject;>;"
    .restart local v22    # "mobileRate":D
    .restart local v25    # "projectId":I
    .restart local v26    # "projectIsCommentCard":Z
    .restart local v34    # "tabletRate":D
    :catch_0
    move-exception v36

    goto/16 :goto_7
.end method

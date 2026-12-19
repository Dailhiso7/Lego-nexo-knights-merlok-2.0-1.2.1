.class Lcom/iperceptions/iperceptionssdk/Config;
.super Ljava/lang/Object;
.source "Config.java"


# static fields
.field protected static final COMMENT_CARD_TEMPLATE_ID:I = -0xa

.field protected static final DEBUG_BROADCAST_ACTION_NAME:Ljava/lang/String; = "com.iperceptions.iperceptionssdk.debugbroadcast"

.field protected static final FROM_LOCAL_DAYS:I = 0xa

.field protected static final JSON_COLLECTION_IS_LIVE:Ljava/lang/String; = "IsCollectionEvoLive"

.field protected static final JSON_DATA_URL:Ljava/lang/String; = "DataUrl"

.field protected static final JSON_INVITES:Ljava/lang/String; = "Invites"

.field protected static final NOTIFICATION_BROADCAST_ACTION_NAME:Ljava/lang/String; = "com.iperceptions.iperceptionssdk.notificationbroadcast"

.field protected static final PREFERENCE_FROM_LOCAL:Ljava/lang/String; = "iPerceptions_FromLocal"

.field protected static final PREFERENCE_JSON_TRIGGERS:Ljava/lang/String; = "iPerceptions_JsonTriggers"

.field protected static final PREFERENCE_LAST_EVALUATION_DATE:Ljava/lang/String; = "iPerceptions_LastEvaluationDate"

.field protected static final PREFERENCE_LAST_LOAD_TRIGGERS_DATE:Ljava/lang/String; = "iPerceptions_LastLoadTriggersDate"

.field protected static final PREFERENCE_LAST_TRIGGERED_DATE:Ljava/lang/String; = "iPerceptions_LastTriggeredDate"

.field protected static final PREFERENCE_NOTIFICATION_ID:Ljava/lang/String; = "iPerceptions_NotificationId"

.field protected static final PREFERENCE_OPEN_SURVEY_DATE:Ljava/lang/String; = "iPerceptions_OpenSurveyDate"

.field protected static final PREFERENCE_PROJECTS_SHOWN_MAP:Ljava/lang/String; = "iPerceptions_Projects_shown_map"

.field protected static final PREFERENCE_SESSION_RATE:Ljava/lang/String; = "iPerceptions_SessionRate"

.field protected static final SHARED_PREFERENCE_NAME:Ljava/lang/String; = "iPerceptions"

.field protected static final TAG:Ljava/lang/String; = "iPerceptions SDK"


# instance fields
.field private context:Landroid/content/Context;

.field private dateFormatter:Ljava/text/SimpleDateFormat;

.field private today:Ljava/util/Date;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/iperceptions/iperceptionssdk/Config;->dateFormatter:Ljava/text/SimpleDateFormat;

    .line 48
    iput-object p1, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    .line 49
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/iperceptions/iperceptionssdk/Config;->today:Ljava/util/Date;

    .line 50
    return-void
.end method


# virtual methods
.method public addOrUpdateProjectShownDate(ILjava/util/Date;)V
    .locals 8
    .param p1, "projectId"    # I
    .param p2, "date"    # Ljava/util/Date;

    .prologue
    .line 164
    :try_start_0
    iget-object v4, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v5, "iPerceptions"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 166
    .local v3, "sp":Landroid/content/SharedPreferences;
    const-string v4, "iPerceptions_Projects_shown_map"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 168
    .local v1, "mapString":Ljava/lang/String;
    if-nez v1, :cond_0

    .line 169
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 170
    .local v0, "emptyMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Long;>;"
    invoke-static {v0}, Lcom/iperceptions/iperceptionssdk/ObjectSerializer;->serialize(Ljava/io/Serializable;)Ljava/lang/String;

    move-result-object v1

    .line 172
    .end local v0    # "emptyMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Long;>;"
    :cond_0
    invoke-static {v1}, Lcom/iperceptions/iperceptionssdk/ObjectSerializer;->deserialize(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/HashMap;

    .line 174
    .local v2, "projects":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Long;>;"
    if-eqz v2, :cond_1

    .line 175
    if-eqz p2, :cond_1

    .line 176
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p2}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "iPerceptions_Projects_shown_map"

    invoke-static {v2}, Lcom/iperceptions/iperceptionssdk/ObjectSerializer;->serialize(Ljava/io/Serializable;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 184
    .end local v1    # "mapString":Ljava/lang/String;
    .end local v2    # "projects":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Long;>;"
    .end local v3    # "sp":Landroid/content/SharedPreferences;
    :cond_1
    :goto_0
    return-void

    .line 181
    :catch_0
    move-exception v4

    goto :goto_0
.end method

.method public clearCache()V
    .locals 5

    .prologue
    .line 54
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v3, "iPerceptions"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 56
    .local v1, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 57
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 58
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 59
    return-void
.end method

.method public getAllPreferences()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation

    .prologue
    .line 137
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v2, "iPerceptions"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 139
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    return-object v1
.end method

.method public getLastTriggeredDate(I)Ljava/lang/String;
    .locals 6
    .param p1, "projectId"    # I

    .prologue
    .line 127
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v2, "iPerceptions"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 131
    .local v0, "sp":Landroid/content/SharedPreferences;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "iPerceptions_LastTriggeredDate_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/Config;->dateFormatter:Ljava/text/SimpleDateFormat;

    new-instance v3, Ljava/util/Date;

    const-wide/16 v4, 0x0

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    .line 133
    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 131
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getSessionRate(I)F
    .locals 4
    .param p1, "triggerId"    # I

    .prologue
    .line 155
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v2, "iPerceptions"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 159
    .local v0, "sp":Landroid/content/SharedPreferences;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "iPerceptions_SessionRate_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, -0x40800000    # -1.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    return v1
.end method

.method public isTablet()Z
    .locals 2

    .prologue
    .line 143
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/iperceptions/iperceptionssdk/R$bool;->iperceptions_is_tablet:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    return v0
.end method

.method public setPreferenceFromLocal(IIZ)V
    .locals 5
    .param p1, "projectId"    # I
    .param p2, "langId"    # I
    .param p3, "fromLocal"    # Z

    .prologue
    .line 63
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v3, "iPerceptions"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 65
    .local v1, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 66
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "iPerceptions_FromLocal_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 68
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 69
    return-void
.end method

.method public setPreferenceJsonTriggers(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "preferenceKey"    # Ljava/lang/String;
    .param p2, "jsonTriggers"    # Ljava/lang/String;

    .prologue
    .line 118
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v3, "iPerceptions"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 120
    .local v1, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 121
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 122
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 124
    return-void
.end method

.method public setPreferenceLastLoadTriggersDate(Ljava/lang/String;Ljava/util/Date;)V
    .locals 5
    .param p1, "preferenceKey"    # Ljava/lang/String;
    .param p2, "date"    # Ljava/util/Date;

    .prologue
    .line 108
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v3, "iPerceptions"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 110
    .local v1, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 111
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/Config;->dateFormatter:Ljava/text/SimpleDateFormat;

    invoke-virtual {v2, p2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 112
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 114
    return-void
.end method

.method public setPreferenceNotificationId(Ljava/lang/String;II)V
    .locals 5
    .param p1, "preferenceKey"    # Ljava/lang/String;
    .param p2, "projectId"    # I
    .param p3, "notificationId"    # I

    .prologue
    .line 98
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v3, "iPerceptions"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 100
    .local v1, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 101
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 102
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 104
    return-void
.end method

.method public setPreferenceOpenSurveyDate(IZ)V
    .locals 6
    .param p1, "projectId"    # I
    .param p2, "removeKey"    # Z

    .prologue
    .line 73
    iget-object v3, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v4, "iPerceptions"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 75
    .local v2, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 76
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "iPerceptions_OpenSurveyDate_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 77
    .local v1, "key":Ljava/lang/String;
    if-eqz p2, :cond_0

    .line 78
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 82
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 83
    return-void

    .line 80
    :cond_0
    iget-object v3, p0, Lcom/iperceptions/iperceptionssdk/Config;->dateFormatter:Ljava/text/SimpleDateFormat;

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0
.end method

.method public setPreferenceOperationDate(Ljava/lang/String;I)V
    .locals 5
    .param p1, "preferenceKey"    # Ljava/lang/String;
    .param p2, "projectId"    # I

    .prologue
    .line 87
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v3, "iPerceptions"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 89
    .local v1, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 90
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/iperceptions/iperceptionssdk/Config;->dateFormatter:Ljava/text/SimpleDateFormat;

    iget-object v4, p0, Lcom/iperceptions/iperceptionssdk/Config;->today:Ljava/util/Date;

    .line 91
    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    .line 90
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 92
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 94
    return-void
.end method

.method public setPreferenceSessionRate(IF)V
    .locals 5
    .param p1, "triggerId"    # I
    .param p2, "rate"    # F

    .prologue
    .line 147
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/Config;->context:Landroid/content/Context;

    const-string v3, "iPerceptions"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 149
    .local v1, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 150
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "iPerceptions_SessionRate_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 151
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 152
    return-void
.end method

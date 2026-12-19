.class public Lcom/lego/android/sdk/core/CoreHelper;
.super Ljava/lang/Object;
.source "CoreHelper.java"


# static fields
.field static final appKey:Ljava/lang/String; = "UniqueAppKey"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static helperCompareVersionNumbers(Ljava/lang/String;Ljava/lang/String;)I
    .locals 10
    .param p0, "appVersionName"    # Ljava/lang/String;
    .param p1, "minimumVersion"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 43
    if-eqz p1, :cond_0

    const-string v8, ""

    invoke-virtual {p1, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    :cond_0
    move v6, v7

    .line 60
    :cond_1
    :goto_0
    return v6

    .line 46
    :cond_2
    const-string v8, "\\."

    invoke-virtual {p1, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 47
    .local v5, "minimumVersionParts":[Ljava/lang/String;
    const-string v8, "\\."

    invoke-virtual {p0, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 49
    .local v1, "appVersionParts":[Ljava/lang/String;
    array-length v8, v1

    array-length v9, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 50
    .local v3, "length":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v3, :cond_1

    .line 51
    array-length v8, v1

    if-ge v2, v8, :cond_3

    aget-object v8, v1, v2

    .line 52
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 53
    .local v0, "appVersionPart":I
    :goto_2
    array-length v8, v5

    if-ge v2, v8, :cond_4

    aget-object v8, v5, v2

    .line 54
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 55
    .local v4, "minimumVersionPart":I
    :goto_3
    if-ge v0, v4, :cond_5

    .line 56
    const/4 v6, -0x1

    goto :goto_0

    .end local v0    # "appVersionPart":I
    .end local v4    # "minimumVersionPart":I
    :cond_3
    move v0, v6

    .line 52
    goto :goto_2

    .restart local v0    # "appVersionPart":I
    :cond_4
    move v4, v6

    .line 54
    goto :goto_3

    .line 57
    .restart local v4    # "minimumVersionPart":I
    :cond_5
    if-le v0, v4, :cond_6

    move v6, v7

    .line 58
    goto :goto_0

    .line 50
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method static helperGetAppID(Landroid/content/Context;)Ljava/lang/String;
    .locals 5
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 14
    const-string v3, "LEGOSDK"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 16
    .local v1, "prefs":Landroid/content/SharedPreferences;
    const-string v3, "UniqueAppKey"

    const-string v4, ""

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 18
    .local v2, "uuidString":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_0

    .line 19
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    .line 20
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 21
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v3, "UniqueAppKey"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 22
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 24
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_0
    return-object v2
.end method

.method public static helperGetHeaderString(Landroid/content/Context;)Ljava/lang/String;
    .locals 6
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 28
    invoke-static {p0}, Lcom/lego/android/sdk/core/CoreHelper;->helperGetAppID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 29
    .local v1, "appID":Ljava/lang/String;
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKVersion;->LEGOGetSDKVersion()Ljava/lang/String;

    move-result-object v3

    .line 30
    .local v3, "appVersion":Ljava/lang/String;
    sget-object v0, Lcom/lego/android/sdk/core/CoreSettings;->EXPERIENCE:Ljava/lang/String;

    .line 31
    .local v0, "appExperience":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "android"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 32
    .local v2, "appOS":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

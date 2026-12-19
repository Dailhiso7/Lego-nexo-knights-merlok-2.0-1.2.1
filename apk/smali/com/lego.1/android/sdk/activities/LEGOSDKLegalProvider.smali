.class public Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;
.super Ljava/lang/Object;
.source "LEGOSDKLegalProvider.java"


# static fields
.field private static mapIdentifierLanguages:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Lcom/lego/android/sdk/legal/Language;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static LEGOSDKLegalGetLegalHtmlInLanguage(Lcom/lego/android/sdk/legal/Language;Landroid/content/Context;)Ljava/lang/String;
    .locals 7
    .param p0, "legalLanguages"    # Lcom/lego/android/sdk/legal/Language;
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 19
    invoke-static {}, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->SetupAllLanguageIdentifiers()V

    .line 21
    sget-object v6, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    invoke-virtual {v6, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 22
    .local v5, "identifier":Ljava/lang/String;
    invoke-static {p1, v5}, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->getPrivacyPolicyString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 24
    .local v0, "base64PrivacyPolicy":Ljava/lang/String;
    const/4 v1, 0x0

    .line 25
    .local v1, "base64PrivacyPolicyDecoded":Ljava/lang/String;
    const/4 v6, 0x0

    invoke-static {v0, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    .line 27
    .local v3, "data":[B
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-direct {v2, v3, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v1    # "base64PrivacyPolicyDecoded":Ljava/lang/String;
    .local v2, "base64PrivacyPolicyDecoded":Ljava/lang/String;
    move-object v1, v2

    .line 31
    .end local v2    # "base64PrivacyPolicyDecoded":Ljava/lang/String;
    .restart local v1    # "base64PrivacyPolicyDecoded":Ljava/lang/String;
    :goto_0
    return-object v1

    .line 28
    :catch_0
    move-exception v4

    .line 29
    .local v4, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v4}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0
.end method

.method private static SetupAllLanguageIdentifiers()V
    .locals 3

    .prologue
    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    .line 43
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_csCZ:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_csCZ"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_daDK:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_daDK"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_deDE:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_deDE"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_enGB:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_enGB"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_enUS:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_enUS"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_esAR:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_esAR"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_esES:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_esES"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_fiFI:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_fiFI"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_frBE:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_frBE"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_frFR:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_frFR"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_huHU:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_huHU"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_itIT:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_itIT"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_jaJP:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_jaJP"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_koKR:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_koKR"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_nbNO:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_nbNO"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_nlBE:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_nlBE"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_nlNL:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_nlNL"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_plPL:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_plPL"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_ruRU:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_ruRU"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_svSE:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_svSE"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/lego/android/sdk/activities/LEGOSDKLegalProvider;->mapIdentifierLanguages:Ljava/util/HashMap;

    sget-object v1, Lcom/lego/android/sdk/legal/Language;->LEGO_zhCN:Lcom/lego/android/sdk/legal/Language;

    const-string v2, "privacy_zhCN"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    return-void
.end method

.method private static getPrivacyPolicyString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "identifier"    # Ljava/lang/String;

    .prologue
    .line 36
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 37
    .local v0, "languageId":I
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

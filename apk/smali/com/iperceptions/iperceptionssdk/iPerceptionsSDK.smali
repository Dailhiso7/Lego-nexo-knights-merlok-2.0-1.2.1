.class public Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;
.super Ljava/lang/Object;
.source "iPerceptionsSDK.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;
    }
.end annotation


# static fields
.field private static CLOSE:Ljava/lang/String;

.field private static EXTERNAL_URL:Ljava/lang/String;

.field private static KEY_IS_FROM_NOTIFICATION:Ljava/lang/String;

.field private static SCHEME_IPERCEPTION:Ljava/lang/String;

.field private static instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;


# instance fields
.field protected apiToken:Ljava/lang/String;

.field private commentCardIconPosition:Lcom/iperceptions/iperceptionssdk/IconPosition;

.field protected config:Lcom/iperceptions/iperceptionssdk/Config;

.field private context:Landroid/app/Activity;

.field private dateFormatter:Ljava/text/SimpleDateFormat;

.field private floatingButtonView:Landroid/view/View;

.field private hasCommentCard:Z

.field private initialOrientation:I

.field protected jsonTriggers:Ljava/lang/String;

.field private showNotification:Z

.field private surveyIconPosition:Lcom/iperceptions/iperceptionssdk/IconPosition;

.field private today:Ljava/util/Date;

.field private triggerRates:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private urlVariables:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private variables:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 65
    const-string v0, "iperceptionssdk://"

    sput-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->SCHEME_IPERCEPTION:Ljava/lang/String;

    .line 66
    const-string v0, "externalurl"

    sput-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->EXTERNAL_URL:Ljava/lang/String;

    .line 67
    const-string v0, "close"

    sput-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->CLOSE:Ljava/lang/String;

    .line 68
    const-string v0, "inan"

    sput-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->KEY_IS_FROM_NOTIFICATION:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    sget-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->BOTTOM_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    iput-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->surveyIconPosition:Lcom/iperceptions/iperceptionssdk/IconPosition;

    .line 62
    sget-object v0, Lcom/iperceptions/iperceptionssdk/IconPosition;->BOTTOM_RIGHT:Lcom/iperceptions/iperceptionssdk/IconPosition;

    iput-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->commentCardIconPosition:Lcom/iperceptions/iperceptionssdk/IconPosition;

    .line 69
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showNotification:Z

    .line 81
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->dateFormatter:Ljava/text/SimpleDateFormat;

    .line 84
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->hasCommentCard:Z

    return-void
.end method

.method static synthetic access$000(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;IIZ)V
    .locals 0
    .param p0, "x0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # Z

    .prologue
    .line 47
    invoke-direct {p0, p1, p2, p3}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showSurvey(IIZ)V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .prologue
    .line 47
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->SCHEME_IPERCEPTION:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .prologue
    .line 47
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->EXTERNAL_URL:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)Landroid/app/Activity;
    .locals 1
    .param p0, "x0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    .prologue
    .line 47
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .prologue
    .line 47
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->CLOSE:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)V
    .locals 0
    .param p0, "x0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    .prologue
    .line 47
    invoke-direct {p0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->enableScreenRotation()V

    return-void
.end method

.method static synthetic access$600(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;IIZ)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # Z

    .prologue
    .line 47
    invoke-direct {p0, p1, p2, p3}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getCollectUrl(IIZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$700(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)Z
    .locals 1
    .param p0, "x0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    .prologue
    .line 47
    iget-boolean v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showNotification:Z

    return v0
.end method

.method static synthetic access$800(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;ILjava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;
    .param p1, "x1"    # I
    .param p2, "x2"    # Ljava/lang/String;

    .prologue
    .line 47
    invoke-direct {p0, p1, p2}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showNotification(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;II)V
    .locals 0
    .param p0, "x0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .prologue
    .line 47
    invoke-direct {p0, p1, p2}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showSurveyButton(II)V

    return-void
.end method

.method public static clearCache(Landroid/content/Context;)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 153
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    if-nez v0, :cond_0

    .line 154
    const-string v0, "iPerceptions SDK"

    const-string v1, "iPerceptions SDK has not been initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    :goto_0
    return-void

    .line 158
    :cond_0
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    new-instance v1, Lcom/iperceptions/iperceptionssdk/Config;

    invoke-direct {v1, p0}, Lcom/iperceptions/iperceptionssdk/Config;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    .line 159
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    invoke-virtual {v0}, Lcom/iperceptions/iperceptionssdk/Config;->clearCache()V

    .line 162
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->triggerRates:Ljava/util/Hashtable;

    if-eqz v0, :cond_1

    .line 163
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->triggerRates:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 168
    :goto_1
    const-string v0, "iPerceptions SDK"

    const-string v1, "Cache cleared"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 165
    :cond_1
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    new-instance v1, Ljava/util/Hashtable;

    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    iput-object v1, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->triggerRates:Ljava/util/Hashtable;

    goto :goto_1
.end method

.method public static destroy()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 140
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    if-nez v0, :cond_1

    .line 141
    const-string v0, "iPerceptions SDK"

    const-string v1, "iPerceptions SDK has not been initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    :cond_0
    :goto_0
    return-void

    .line 145
    :cond_1
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->windowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 146
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->windowManager:Landroid/view/WindowManager;

    sget-object v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget-object v1, v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    .line 147
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iput-object v2, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    .line 148
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iput-object v2, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->windowManager:Landroid/view/WindowManager;

    goto :goto_0
.end method

.method private enableScreenRotation()V
    .locals 2

    .prologue
    .line 643
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    iget v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->initialOrientation:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 644
    return-void
.end method

.method private getCollectUrl(IIZ)Ljava/lang/String;
    .locals 8
    .param p1, "projectId"    # I
    .param p2, "languageId"    # I
    .param p3, "isFromNotification"    # Z

    .prologue
    const/4 v7, 0x1

    .line 566
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 568
    .local v3, "url":Ljava/lang/StringBuilder;
    const-string v5, "http://ips-invite.iperceptions.com/wUniversal.aspx"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "?lid="

    .line 569
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 570
    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "&inav="

    .line 571
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 572
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getSdkVersion()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 574
    iget-object v5, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->urlVariables:Ljava/util/Hashtable;

    if-eqz v5, :cond_0

    .line 575
    iget-object v5, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->urlVariables:Ljava/util/Hashtable;

    invoke-virtual {v5}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v2

    .line 576
    .local v2, "keys":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 577
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 578
    .local v1, "key":Ljava/lang/String;
    const-string v5, "&"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 579
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "="

    .line 580
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v5, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->urlVariables:Ljava/util/Hashtable;

    .line 581
    invoke-virtual {v5, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 585
    .end local v1    # "key":Ljava/lang/String;
    .end local v2    # "keys":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/String;>;"
    :cond_0
    if-eqz p3, :cond_1

    .line 586
    const-string v5, "&"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->KEY_IS_FROM_NOTIFICATION:Ljava/lang/String;

    .line 587
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "=1"

    .line 588
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 591
    :cond_1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 592
    .local v0, "generatedUUID":Ljava/lang/String;
    const-string v5, "-"

    invoke-static {v5}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 594
    .local v4, "uuid":[Ljava/lang/String;
    array-length v5, v4

    if-lt v5, v7, :cond_2

    .line 595
    aget-object v5, v4, v7

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 596
    const-string v5, "&sdfc="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 597
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 600
    :cond_2
    const-string v5, "&source=217143"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 602
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5
.end method

.method private getGravity(Lcom/iperceptions/iperceptionssdk/IconPosition;)I
    .locals 2
    .param p1, "iconPosition"    # Lcom/iperceptions/iperceptionssdk/IconPosition;

    .prologue
    .line 606
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$7;->$SwitchMap$com$iperceptions$iperceptionssdk$IconPosition:[I

    invoke-virtual {p1}, Lcom/iperceptions/iperceptionssdk/IconPosition;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 623
    const/16 v0, 0x55

    :goto_0
    return v0

    .line 608
    :pswitch_0
    const/16 v0, 0x33

    goto :goto_0

    .line 610
    :pswitch_1
    const/16 v0, 0x31

    goto :goto_0

    .line 612
    :pswitch_2
    const/16 v0, 0x35

    goto :goto_0

    .line 614
    :pswitch_3
    const/16 v0, 0x13

    goto :goto_0

    .line 616
    :pswitch_4
    const/16 v0, 0x15

    goto :goto_0

    .line 618
    :pswitch_5
    const/16 v0, 0x53

    goto :goto_0

    .line 620
    :pswitch_6
    const/16 v0, 0x51

    goto :goto_0

    .line 606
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
    .end packed-switch
.end method

.method protected static getInstance()Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;
    .locals 1

    .prologue
    .line 100
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    return-object v0
.end method

.method private static getProjectsShown(Landroid/content/Context;)Ljava/util/HashMap;
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    .line 697
    :try_start_0
    const-string v4, "iPerceptions"

    const/4 v6, 0x0

    invoke-virtual {p0, v4, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 698
    .local v3, "sp":Landroid/content/SharedPreferences;
    const-string v4, "iPerceptions_Projects_shown_map"

    const/4 v6, 0x0

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 699
    .local v2, "mapString":Ljava/lang/String;
    if-nez v2, :cond_0

    .line 700
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 701
    .local v1, "emptyMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Long;>;"
    invoke-static {v1}, Lcom/iperceptions/iperceptionssdk/ObjectSerializer;->serialize(Ljava/io/Serializable;)Ljava/lang/String;

    move-result-object v2

    .line 703
    .end local v1    # "emptyMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Long;>;"
    :cond_0
    invoke-static {v2}, Lcom/iperceptions/iperceptionssdk/ObjectSerializer;->deserialize(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/HashMap;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 705
    .end local v2    # "mapString":Ljava/lang/String;
    .end local v3    # "sp":Landroid/content/SharedPreferences;
    :goto_0
    return-object v4

    .line 704
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/io/IOException;
    move-object v4, v5

    .line 705
    goto :goto_0
.end method

.method public static getSdkVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 104
    const-string v0, "InApp-Android-SDK-2.1.0"

    return-object v0
.end method

.method public static init(Ljava/lang/String;)V
    .locals 2
    .param p0, "apiToken"    # Ljava/lang/String;

    .prologue
    .line 89
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    if-nez v0, :cond_0

    .line 91
    new-instance v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    invoke-direct {v0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;-><init>()V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    .line 94
    :cond_0
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iput-object p0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->apiToken:Ljava/lang/String;

    .line 95
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    new-instance v1, Ljava/util/Hashtable;

    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    iput-object v1, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->triggerRates:Ljava/util/Hashtable;

    .line 97
    return-void
.end method

.method public static isAnyInviteShownedSince(Ljava/util/Date;Landroid/content/Context;)Z
    .locals 10
    .param p0, "date"    # Ljava/util/Date;
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v4, 0x0

    .line 654
    sget-object v5, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    if-nez v5, :cond_1

    .line 655
    const-string v5, "iPerceptions SDK"

    const-string v6, "iPerceptions SDK has not been initialized"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    :cond_0
    :goto_0
    return v4

    .line 658
    :cond_1
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 659
    .local v3, "sinceDate":Ljava/lang/Long;
    invoke-static {p1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getProjectsShown(Landroid/content/Context;)Ljava/util/HashMap;

    move-result-object v2

    .line 660
    .local v2, "projects":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Long;>;"
    if-eqz v2, :cond_0

    .line 661
    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 662
    .local v0, "projectId":Ljava/lang/Integer;
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 663
    .local v1, "projectShownedDate":Ljava/lang/Long;
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-lez v6, :cond_2

    .line 664
    const/4 v4, 0x1

    goto :goto_0
.end method

.method public static isInviteShownedSince(ILjava/util/Date;Landroid/content/Context;)Z
    .locals 8
    .param p0, "projectId"    # I
    .param p1, "date"    # Ljava/util/Date;
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    const/4 v3, 0x0

    .line 680
    sget-object v4, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    if-nez v4, :cond_1

    .line 681
    const-string v4, "iPerceptions SDK"

    const-string v5, "iPerceptions SDK has not been initialized"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    :cond_0
    :goto_0
    return v3

    .line 684
    :cond_1
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 685
    .local v2, "sinceDate":Ljava/lang/Long;
    invoke-static {p2}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getProjectsShown(Landroid/content/Context;)Ljava/util/HashMap;

    move-result-object v1

    .line 686
    .local v1, "projects":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Integer;Ljava/lang/Long;>;"
    if-eqz v1, :cond_0

    .line 687
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 688
    .local v0, "projectShownedDate":Ljava/lang/Long;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-lez v4, :cond_0

    .line 689
    const/4 v3, 0x1

    goto :goto_0
.end method

.method private lockScreenRotation()V
    .locals 2

    .prologue
    .line 628
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v0

    iput v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->initialOrientation:I

    .line 629
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    packed-switch v0, :pswitch_data_0

    .line 637
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 640
    :goto_0
    return-void

    .line 631
    :pswitch_0
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    .line 634
    :pswitch_1
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    .line 629
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected static removeFloatingButton()V
    .locals 2

    .prologue
    .line 173
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    if-nez v0, :cond_1

    .line 174
    const-string v0, "iPerceptions SDK"

    const-string v1, "iPerceptions SDK has not been initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    :cond_0
    :goto_0
    return-void

    .line 178
    :cond_1
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 179
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method public static setIconPosition(Lcom/iperceptions/iperceptionssdk/ProjectType;Lcom/iperceptions/iperceptionssdk/IconPosition;)V
    .locals 2
    .param p0, "projectType"    # Lcom/iperceptions/iperceptionssdk/ProjectType;
    .param p1, "iconPosition"    # Lcom/iperceptions/iperceptionssdk/IconPosition;

    .prologue
    .line 118
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    if-nez v0, :cond_0

    .line 119
    const-string v0, "iPerceptions SDK"

    const-string v1, "iPerceptions SDK has not been initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    :goto_0
    return-void

    .line 123
    :cond_0
    sget-object v0, Lcom/iperceptions/iperceptionssdk/ProjectType;->SURVEY:Lcom/iperceptions/iperceptionssdk/ProjectType;

    if-ne p0, v0, :cond_1

    .line 124
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iput-object p1, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->surveyIconPosition:Lcom/iperceptions/iperceptionssdk/IconPosition;

    goto :goto_0

    .line 126
    :cond_1
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iput-object p1, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->commentCardIconPosition:Lcom/iperceptions/iperceptionssdk/IconPosition;

    goto :goto_0
.end method

.method public static setShowNotification(Z)V
    .locals 2
    .param p0, "showNotification"    # Z

    .prologue
    .line 131
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    if-nez v0, :cond_0

    .line 132
    const-string v0, "iPerceptions SDK"

    const-string v1, "iPerceptions SDK has not been initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    :goto_0
    return-void

    .line 136
    :cond_0
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iput-boolean p0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showNotification:Z

    goto :goto_0
.end method

.method public static setUrlVariables(Ljava/util/Hashtable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 109
    .local p0, "urlVariables":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    if-nez v0, :cond_0

    .line 110
    const-string v0, "iPerceptions SDK"

    const-string v1, "iPerceptions SDK has not been initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    :goto_0
    return-void

    .line 114
    :cond_0
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iput-object p0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->urlVariables:Ljava/util/Hashtable;

    goto :goto_0
.end method

.method private showCommentCardButton(II)V
    .locals 2
    .param p1, "commentCardId"    # I
    .param p2, "commentCardLangId"    # I

    .prologue
    .line 475
    sget v0, Lcom/iperceptions/iperceptionssdk/R$layout;->iperceptions_layout_commentcard:I

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showFloatingButton(IIIZ)V

    .line 476
    return-void
.end method

.method private showFloatingButton(IIIZ)V
    .locals 7
    .param p1, "layoutResourceId"    # I
    .param p2, "projectId"    # I
    .param p3, "langId"    # I
    .param p4, "isCommentCard"    # Z

    .prologue
    const/4 v4, 0x0

    const/4 v1, -0x2

    .line 273
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->windowManager:Landroid/view/WindowManager;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 274
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->windowManager:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    invoke-interface {v2, v3}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    .line 275
    iput-object v4, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    .line 276
    iput-object v4, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->windowManager:Landroid/view/WindowManager;

    .line 279
    :cond_0
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    .line 280
    .local v6, "inflater":Landroid/view/LayoutInflater;
    invoke-virtual {v6, p1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    .line 282
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    new-instance v3, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;

    invoke-direct {v3, p0, p2, p3, p4}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$1;-><init>(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;IIZ)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v3, 0x2

    const/16 v4, 0x28

    move v2, v1

    move v5, v1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 304
    .local v0, "params":Landroid/view/WindowManager$LayoutParams;
    if-eqz p4, :cond_2

    .line 305
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->commentCardIconPosition:Lcom/iperceptions/iperceptionssdk/IconPosition;

    invoke-direct {p0, v1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getGravity(Lcom/iperceptions/iperceptionssdk/IconPosition;)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 311
    :goto_0
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->windowManager:Landroid/view/WindowManager;

    .line 313
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->windowManager:Landroid/view/WindowManager;

    if-eqz v1, :cond_1

    .line 314
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->windowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->floatingButtonView:Landroid/view/View;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    :cond_1
    return-void

    .line 307
    :cond_2
    iget-object v1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->surveyIconPosition:Lcom/iperceptions/iperceptionssdk/IconPosition;

    invoke-direct {p0, v1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getGravity(Lcom/iperceptions/iperceptionssdk/IconPosition;)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    goto :goto_0
.end method

.method private showInvitation(IIZLjava/util/EnumSet;)V
    .locals 9
    .param p1, "projectId"    # I
    .param p2, "langId"    # I
    .param p3, "hasCommentCard"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIZ",
            "Ljava/util/EnumSet",
            "<",
            "Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 424
    .local p4, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;>;"
    new-instance v7, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    invoke-direct {v7, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 427
    .local v7, "alertDialogBuilder":Landroid/app/AlertDialog$Builder;
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/UnityBridge;->instance()Lcom/iperceptions/iperceptionssdk/UnityBridge;

    move-result-object v0

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationTitle:Ljava/lang/String;

    invoke-virtual {v7, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 430
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/UnityBridge;->instance()Lcom/iperceptions/iperceptionssdk/UnityBridge;

    move-result-object v0

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationMessage:Ljava/lang/String;

    invoke-virtual {v7, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 432
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/UnityBridge;->instance()Lcom/iperceptions/iperceptionssdk/UnityBridge;

    move-result-object v0

    iget-object v8, v0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationYes:Ljava/lang/String;

    new-instance v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p4

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$6;-><init>(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;IILjava/util/EnumSet;Z)V

    invoke-virtual {v7, v8, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 456
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/UnityBridge;->instance()Lcom/iperceptions/iperceptionssdk/UnityBridge;

    move-result-object v1

    iget-object v1, v1, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationNo:Ljava/lang/String;

    new-instance v2, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$5;

    invoke-direct {v2, p0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$5;-><init>(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 463
    invoke-virtual {v7}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    .line 466
    .local v6, "alertDialog":Landroid/app/AlertDialog;
    invoke-virtual {v6}, Landroid/app/AlertDialog;->show()V

    .line 467
    return-void
.end method

.method private showNotification(ILjava/lang/String;)V
    .locals 12
    .param p1, "projectId"    # I
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 480
    :try_start_0
    const-string v0, "App"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 482
    .local v0, "appName":Ljava/lang/String;
    :try_start_1
    iget-object v9, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/app/Activity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v9

    iget v8, v9, Landroid/content/pm/ApplicationInfo;->labelRes:I

    .line 483
    .local v8, "stringId":I
    iget-object v9, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    invoke-virtual {v9, v8}, Landroid/app/Activity;->getString(I)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v0

    .line 488
    .end local v8    # "stringId":I
    :goto_0
    :try_start_2
    new-instance v9, Landroid/support/v4/app/NotificationCompat$Builder;

    iget-object v10, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    invoke-direct {v9, v10}, Landroid/support/v4/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    sget v10, Lcom/iperceptions/iperceptionssdk/R$drawable;->iperceptions_logo:I

    .line 490
    invoke-virtual {v9, v10}, Landroid/support/v4/app/NotificationCompat$Builder;->setSmallIcon(I)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v9

    iget-object v10, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    sget v11, Lcom/iperceptions/iperceptionssdk/R$string;->iperceptions_notification_text:I

    .line 492
    invoke-virtual {v10, v11}, Landroid/app/Activity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v9

    const/4 v10, 0x1

    .line 493
    invoke-virtual {v9, v10}, Landroid/support/v4/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v3

    .line 496
    .local v3, "mBuilder":Landroid/support/v4/app/NotificationCompat$Builder;
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x15

    if-lt v9, v10, :cond_0

    .line 497
    const/4 v9, -0x1

    invoke-virtual {v3, v9}, Landroid/support/v4/app/NotificationCompat$Builder;->setVisibility(I)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v9

    const/4 v10, 0x2

    .line 498
    invoke-virtual {v9, v10}, Landroid/support/v4/app/NotificationCompat$Builder;->setDefaults(I)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v9

    const/4 v10, 0x1

    .line 499
    invoke-virtual {v9, v10}, Landroid/support/v4/app/NotificationCompat$Builder;->setPriority(I)Landroid/support/v4/app/NotificationCompat$Builder;

    .line 502
    :cond_0
    const/4 v9, 0x1

    invoke-virtual {v3, v9}, Landroid/support/v4/app/NotificationCompat$Builder;->setPriority(I)Landroid/support/v4/app/NotificationCompat$Builder;

    .line 505
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2

    .line 506
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    sget v11, Lcom/iperceptions/iperceptionssdk/R$string;->iperceptions_notification_title:I

    invoke-virtual {v10, v11}, Landroid/app/Activity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    .line 511
    :goto_1
    new-instance v6, Landroid/content/Intent;

    const-string v9, "com.iperceptions.iperceptionssdk.notificationbroadcast"

    invoke-direct {v6, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 512
    .local v6, "notificationIntent":Landroid/content/Intent;
    const-string v9, "projectId"

    invoke-virtual {v6, v9, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 513
    const-string v9, "url"

    invoke-virtual {v6, v9, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 516
    iget-object v9, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    const-string v10, "iPerceptions"

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 518
    .local v7, "sp":Landroid/content/SharedPreferences;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "iPerceptions_NotificationId_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 520
    .local v5, "notificationId":I
    if-nez v5, :cond_1

    .line 521
    iget-object v9, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    const/high16 v10, 0x8000000

    invoke-static {v9, v5, v6, v10}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 522
    .local v1, "contentIntent":Landroid/app/PendingIntent;
    invoke-virtual {v3, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/support/v4/app/NotificationCompat$Builder;

    .line 524
    iget-object v9, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    const-string v10, "notification"

    .line 525
    invoke-virtual {v9, v10}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/NotificationManager;

    .line 527
    .local v4, "mNotifyMgr":Landroid/app/NotificationManager;
    new-instance v9, Ljava/util/Random;

    invoke-direct {v9}, Ljava/util/Random;-><init>()V

    const v10, 0xf423f

    invoke-virtual {v9, v10}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    .line 528
    iget-object v9, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    const-string v10, "iPerceptions_NotificationId"

    invoke-virtual {v9, v10, p1, v5}, Lcom/iperceptions/iperceptionssdk/Config;->setPreferenceNotificationId(Ljava/lang/String;II)V

    .line 529
    invoke-virtual {v3}, Landroid/support/v4/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v9

    invoke-virtual {v4, v5, v9}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 535
    .end local v0    # "appName":Ljava/lang/String;
    .end local v1    # "contentIntent":Landroid/app/PendingIntent;
    .end local v3    # "mBuilder":Landroid/support/v4/app/NotificationCompat$Builder;
    .end local v4    # "mNotifyMgr":Landroid/app/NotificationManager;
    .end local v5    # "notificationId":I
    .end local v6    # "notificationIntent":Landroid/content/Intent;
    .end local v7    # "sp":Landroid/content/SharedPreferences;
    :cond_1
    :goto_2
    return-void

    .line 508
    .restart local v0    # "appName":Ljava/lang/String;
    .restart local v3    # "mBuilder":Landroid/support/v4/app/NotificationCompat$Builder;
    :cond_2
    iget-object v9, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    sget v10, Lcom/iperceptions/iperceptionssdk/R$string;->iperceptions_notification_title:I

    invoke-virtual {v9, v10}, Landroid/app/Activity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 532
    .end local v0    # "appName":Ljava/lang/String;
    .end local v3    # "mBuilder":Landroid/support/v4/app/NotificationCompat$Builder;
    :catch_0
    move-exception v2

    .line 533
    .local v2, "ex":Ljava/lang/Exception;
    const-string v9, "iPerceptions SDK"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Error : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 484
    .end local v2    # "ex":Ljava/lang/Exception;
    .restart local v0    # "appName":Ljava/lang/String;
    :catch_1
    move-exception v9

    goto/16 :goto_0
.end method

.method private showSurvey(IIZ)V
    .locals 11
    .param p1, "projectId"    # I
    .param p2, "langId"    # I
    .param p3, "isCommentCard"    # Z

    .prologue
    const/4 v10, 0x1

    const/4 v9, 0x0

    .line 321
    iget-object v7, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    invoke-virtual {v7, p1, p2, v9}, Lcom/iperceptions/iperceptionssdk/Config;->setPreferenceFromLocal(IIZ)V

    .line 323
    iget-object v7, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    const-string v8, "iPerceptions"

    invoke-virtual {v7, v8, v9}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 327
    .local v4, "sp":Landroid/content/SharedPreferences;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "iPerceptions_NotificationId_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 328
    .local v2, "notificationId":I
    if-lez v2, :cond_0

    .line 329
    iget-object v7, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    const-string v8, "notification"

    invoke-virtual {v7, v8}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 330
    .local v1, "nMgr":Landroid/app/NotificationManager;
    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->cancel(I)V

    .line 334
    .end local v1    # "nMgr":Landroid/app/NotificationManager;
    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "iPerceptions_OpenSurveyDate_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, ""

    invoke-interface {v4, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 335
    .local v3, "openSurveyDate":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    if-nez p3, :cond_1

    .line 337
    iget-object v7, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    invoke-virtual {v7, p1, v10}, Lcom/iperceptions/iperceptionssdk/Config;->setPreferenceOpenSurveyDate(IZ)V

    .line 420
    :goto_0
    return-void

    .line 340
    :cond_1
    if-nez p3, :cond_2

    .line 341
    iget-object v7, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    invoke-virtual {v7, p1, v9}, Lcom/iperceptions/iperceptionssdk/Config;->setPreferenceOpenSurveyDate(IZ)V

    .line 345
    :cond_2
    invoke-direct {p0, p1, p2, v9}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->getCollectUrl(IIZ)Ljava/lang/String;

    move-result-object v5

    .line 350
    .local v5, "url":Ljava/lang/String;
    new-instance v0, Landroid/app/Dialog;

    iget-object v7, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    const v8, 0x103000c

    invoke-direct {v0, v7, v8}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 351
    .local v0, "dialog":Landroid/app/Dialog;
    invoke-virtual {v0, v10}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 352
    sget v7, Lcom/iperceptions/iperceptionssdk/R$layout;->iperceptions_layout_webview:I

    invoke-virtual {v0, v7}, Landroid/app/Dialog;->setContentView(I)V

    .line 353
    sget v7, Lcom/iperceptions/iperceptionssdk/R$id;->iperceptions_webview:I

    invoke-virtual {v0, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/webkit/WebView;

    .line 354
    .local v6, "wb":Landroid/webkit/WebView;
    new-instance v7, Lcom/iperceptions/iperceptionssdk/WebViewInterface;

    iget-object v8, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    invoke-direct {v7, v8, v0}, Lcom/iperceptions/iperceptionssdk/WebViewInterface;-><init>(Landroid/content/Context;Landroid/app/Dialog;)V

    const-string v8, "Android_iPerceptions"

    invoke-virtual {v6, v7, v8}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 355
    invoke-virtual {v6}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v7

    invoke-virtual {v7, v10}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 356
    invoke-virtual {v6, v5}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 357
    new-instance v7, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$2;

    invoke-direct {v7, p0, v0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$2;-><init>(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;Landroid/app/Dialog;)V

    invoke-virtual {v6, v7}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 400
    invoke-virtual {v0, v10}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 401
    new-instance v7, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$3;

    invoke-direct {v7, p0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$3;-><init>(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)V

    invoke-virtual {v0, v7}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 407
    new-instance v7, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$4;

    invoke-direct {v7, p0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$4;-><init>(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)V

    invoke-virtual {v0, v7}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 413
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 415
    invoke-direct {p0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->lockScreenRotation()V

    goto :goto_0
.end method

.method private showSurveyButton(II)V
    .locals 2
    .param p1, "surveyId"    # I
    .param p2, "surveyLangId"    # I

    .prologue
    .line 471
    sget v0, Lcom/iperceptions/iperceptionssdk/R$layout;->iperceptions_layout_survey:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showFloatingButton(IIIZ)V

    .line 472
    return-void
.end method

.method public static triggerEvent(Ljava/util/Hashtable;Landroid/app/Activity;)V
    .locals 1
    .param p1, "context"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    .prologue
    .line 184
    .local p0, "eventVariables":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->DEFAULT:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    invoke-static {v0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->triggerEvent(Ljava/util/Hashtable;Landroid/app/Activity;Ljava/util/EnumSet;)V

    .line 185
    return-void
.end method

.method public static triggerEvent(Ljava/util/Hashtable;Landroid/app/Activity;Ljava/util/EnumSet;)V
    .locals 22
    .param p1, "context"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/app/Activity;",
            "Ljava/util/EnumSet",
            "<",
            "Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 189
    .local p0, "eventVariables":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/String;>;"
    .local p2, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;>;"
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    if-nez v16, :cond_0

    .line 190
    const-string v16, "iPerceptions SDK"

    const-string v17, "iPerceptions SDK has not been initialized"

    invoke-static/range {v16 .. v17}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    :goto_0
    return-void

    .line 194
    :cond_0
    if-nez p2, :cond_1

    .line 195
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->DEFAULT:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    invoke-static/range {v16 .. v16}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object p2

    .line 197
    :cond_1
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    new-instance v17, Lcom/iperceptions/iperceptionssdk/Config;

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Lcom/iperceptions/iperceptionssdk/Config;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    .line 198
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, p1

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    .line 200
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    new-instance v17, Ljava/util/Date;

    invoke-direct/range {v17 .. v17}, Ljava/util/Date;-><init>()V

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->today:Ljava/util/Date;

    .line 201
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->variables:Ljava/util/Hashtable;

    .line 203
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->context:Landroid/app/Activity;

    move-object/from16 v16, v0

    const-string v17, "iPerceptions"

    const/16 v18, 0x0

    invoke-virtual/range {v16 .. v18}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v14

    .line 206
    .local v14, "sp":Landroid/content/SharedPreferences;
    const/4 v9, 0x0

    .line 208
    .local v9, "isFromLocal":Z
    invoke-interface {v14}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v4

    .line 209
    .local v4, "allEntries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    const/4 v13, 0x0

    .line 210
    .local v13, "projectId":I
    const/4 v11, 0x0

    .line 212
    .local v11, "langId":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :cond_2
    :goto_1
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_3

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 213
    .local v8, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 214
    .local v10, "key":Ljava/lang/String;
    const-string v16, "iPerceptions_FromLocal"

    move-object/from16 v0, v16

    invoke-virtual {v10, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_2

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Boolean;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v16

    const/16 v18, 0x1

    move/from16 v0, v16

    move/from16 v1, v18

    if-ne v0, v1, :cond_2

    .line 215
    const-string v16, "_"

    move-object/from16 v0, v16

    invoke-virtual {v10, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15

    .line 216
    .local v15, "temp":[Ljava/lang/String;
    array-length v0, v15

    move/from16 v16, v0

    add-int/lit8 v16, v16, -0x2

    aget-object v16, v15, v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    .line 217
    array-length v0, v15

    move/from16 v16, v0

    add-int/lit8 v16, v16, -0x1

    aget-object v16, v15, v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 218
    goto :goto_1

    .line 222
    .end local v8    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v10    # "key":Ljava/lang/String;
    .end local v15    # "temp":[Ljava/lang/String;
    :cond_3
    if-lez v13, :cond_5

    if-lez v11, :cond_5

    .line 223
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :cond_4
    :goto_2
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_5

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 224
    .restart local v8    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 226
    .restart local v10    # "key":Ljava/lang/String;
    const-string v16, "iPerceptions_LastTriggeredDate"

    move-object/from16 v0, v16

    invoke-virtual {v10, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_4

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    const-string v18, "_"

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v10, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_4

    .line 228
    :try_start_0
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->dateFormatter:Ljava/text/SimpleDateFormat;

    move-object/from16 v18, v0

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/String;

    move-object/from16 v0, v18

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v16

    sget-object v18, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->today:Ljava/util/Date;

    move-object/from16 v18, v0

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    invoke-static {v0, v1}, Lcom/iperceptions/iperceptionssdk/Helper;->getDifferenceDays(Ljava/util/Date;Ljava/util/Date;)J
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v6

    .line 230
    .local v6, "differenceDays":J
    const-wide/16 v18, 0xa

    cmp-long v16, v6, v18

    if-gtz v16, :cond_4

    .line 231
    const/4 v9, 0x1

    goto :goto_2

    .line 233
    .end local v6    # "differenceDays":J
    :catch_0
    move-exception v5

    .line 234
    .local v5, "e":Ljava/text/ParseException;
    invoke-virtual {v5}, Ljava/text/ParseException;->printStackTrace()V

    goto :goto_2

    .line 241
    .end local v5    # "e":Ljava/text/ParseException;
    .end local v8    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v10    # "key":Ljava/lang/String;
    :cond_5
    if-eqz v9, :cond_6

    .line 242
    const-string v16, "iPerceptions SDK"

    const-string v17, "From local"

    invoke-static/range {v16 .. v17}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    sget v17, Lcom/iperceptions/iperceptionssdk/R$layout;->iperceptions_layout_survey:I

    const/16 v18, 0x0

    move-object/from16 v0, v16

    move/from16 v1, v17

    move/from16 v2, v18

    invoke-direct {v0, v1, v13, v11, v2}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showFloatingButton(IIIZ)V

    goto/16 :goto_0

    .line 248
    :cond_6
    const-string v16, "iPerceptions_LastLoadTriggersDate"

    sget-object v17, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->dateFormatter:Ljava/text/SimpleDateFormat;

    move-object/from16 v17, v0

    new-instance v18, Ljava/util/Date;

    const-wide/16 v20, 0x0

    move-object/from16 v0, v18

    move-wide/from16 v1, v20

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual/range {v17 .. v18}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    invoke-interface {v14, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 250
    .local v12, "lastLoadTriggersDate":Ljava/lang/String;
    :try_start_1
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->dateFormatter:Ljava/text/SimpleDateFormat;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    invoke-virtual {v0, v12}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v16

    sget-object v17, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->today:Ljava/util/Date;

    move-object/from16 v17, v0

    invoke-static/range {v16 .. v17}, Lcom/iperceptions/iperceptionssdk/Helper;->getDifferenceDays(Ljava/util/Date;Ljava/util/Date;)J

    move-result-wide v16

    const-wide/16 v18, 0x0

    cmp-long v16, v16, v18

    if-lez v16, :cond_7

    .line 251
    new-instance v16, Lcom/iperceptions/iperceptionssdk/GetJsonTask;

    move-object/from16 v0, v16

    move-object/from16 v1, p2

    invoke-direct {v0, v1}, Lcom/iperceptions/iperceptionssdk/GetJsonTask;-><init>(Ljava/util/EnumSet;)V

    const/16 v17, 0x2

    move/from16 v0, v17

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    const-string v19, "http://api.iperceptions.com/ServicesStatus"

    aput-object v19, v17, v18

    const/16 v18, 0x1

    const-string v19, "withHeaders"

    aput-object v19, v17, v18

    invoke-virtual/range {v16 .. v17}, Lcom/iperceptions/iperceptionssdk/GetJsonTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 252
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    move-object/from16 v16, v0

    const-string v17, "iPerceptions_LastLoadTriggersDate"

    sget-object v18, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->today:Ljava/util/Date;

    move-object/from16 v18, v0

    invoke-virtual/range {v16 .. v18}, Lcom/iperceptions/iperceptionssdk/Config;->setPreferenceLastLoadTriggersDate(Ljava/lang/String;Ljava/util/Date;)V
    :try_end_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_0

    .line 264
    :catch_1
    move-exception v5

    .line 265
    .restart local v5    # "e":Ljava/text/ParseException;
    invoke-virtual {v5}, Ljava/text/ParseException;->printStackTrace()V

    goto/16 :goto_0

    .line 255
    .end local v5    # "e":Ljava/text/ParseException;
    :cond_7
    :try_start_2
    const-string v16, "iPerceptions SDK"

    const-string v17, "Load Triggers From local"

    invoke-static/range {v16 .. v17}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    const-string v17, "iPerceptions_JsonTriggers"

    const-string v18, ""

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-interface {v14, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    move-object/from16 v1, v16

    iput-object v0, v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->jsonTriggers:Ljava/lang/String;
    :try_end_2
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_1

    .line 258
    :try_start_3
    sget-object v16, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    new-instance v17, Lorg/json/JSONObject;

    sget-object v18, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->instance:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->jsonTriggers:Ljava/lang/String;

    move-object/from16 v18, v0

    invoke-direct/range {v17 .. v18}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->evaluateProjectTriggers(Lorg/json/JSONObject;Ljava/util/EnumSet;)V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/text/ParseException; {:try_start_3 .. :try_end_3} :catch_1

    goto/16 :goto_0

    .line 259
    :catch_2
    move-exception v5

    .line 260
    .local v5, "e":Lorg/json/JSONException;
    :try_start_4
    const-string v16, "iPerceptions SDK"

    const-string v17, "Parse Invitation Triggers From Local Failed"

    invoke-static/range {v16 .. v17}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    invoke-virtual {v5}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_4
    .catch Ljava/text/ParseException; {:try_start_4 .. :try_end_4} :catch_1

    goto/16 :goto_0
.end method


# virtual methods
.method protected evaluateProjectTriggers(Lorg/json/JSONObject;Ljava/util/EnumSet;)V
    .locals 5
    .param p1, "json"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/EnumSet",
            "<",
            "Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/text/ParseException;
        }
    .end annotation

    .prologue
    .line 541
    .local p2, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;>;"
    new-instance v0, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;

    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    invoke-direct {v0, v2}, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;-><init>(Lcom/iperceptions/iperceptionssdk/Config;)V

    .line 543
    .local v0, "evaluation":Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->variables:Ljava/util/Hashtable;

    iget-object v3, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->triggerRates:Ljava/util/Hashtable;

    invoke-virtual {v0, p1, v2, v3}, Lcom/iperceptions/iperceptionssdk/TriggerEvaluation;->evaluate(Lorg/json/JSONObject;Ljava/util/Hashtable;Ljava/util/Hashtable;)Lcom/iperceptions/iperceptionssdk/Project;

    move-result-object v1

    .line 545
    .local v1, "project":Lcom/iperceptions/iperceptionssdk/Project;
    if-eqz v1, :cond_1

    .line 546
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    iget v3, v1, Lcom/iperceptions/iperceptionssdk/Project;->projectId:I

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3, v4}, Lcom/iperceptions/iperceptionssdk/Config;->addOrUpdateProjectShownDate(ILjava/util/Date;)V

    .line 547
    iget-boolean v2, v1, Lcom/iperceptions/iperceptionssdk/Project;->isCommentCard:Z

    if-nez v2, :cond_0

    .line 549
    iget-object v2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->config:Lcom/iperceptions/iperceptionssdk/Config;

    const-string v3, "iPerceptions_LastTriggeredDate"

    iget v4, v1, Lcom/iperceptions/iperceptionssdk/Project;->projectId:I

    invoke-virtual {v2, v3, v4}, Lcom/iperceptions/iperceptionssdk/Config;->setPreferenceOperationDate(Ljava/lang/String;I)V

    .line 552
    iget v2, v1, Lcom/iperceptions/iperceptionssdk/Project;->projectId:I

    iget v3, v1, Lcom/iperceptions/iperceptionssdk/Project;->projectLanguageId:I

    iget-boolean v4, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->hasCommentCard:Z

    invoke-direct {p0, v2, v3, v4, p2}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showInvitation(IIZLjava/util/EnumSet;)V

    .line 561
    :goto_0
    return-void

    .line 555
    :cond_0
    iget v2, v1, Lcom/iperceptions/iperceptionssdk/Project;->projectId:I

    iget v3, v1, Lcom/iperceptions/iperceptionssdk/Project;->projectLanguageId:I

    invoke-direct {p0, v2, v3}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showCommentCardButton(II)V

    goto :goto_0

    .line 558
    :cond_1
    const-string v2, "iPerceptions SDK"

    const-string v3, "No triggers fired"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

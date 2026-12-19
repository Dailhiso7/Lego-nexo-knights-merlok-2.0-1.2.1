.class public Lcom/iperceptions/iperceptionssdk/UnityBridge;
.super Ljava/lang/Object;
.source "UnityBridge.java"


# static fields
.field private static instance:Lcom/iperceptions/iperceptionssdk/UnityBridge;


# instance fields
.field public InvitationMessage:Ljava/lang/String;

.field public InvitationNo:Ljava/lang/String;

.field public InvitationTitle:Ljava/lang/String;

.field public InvitationYes:Ljava/lang/String;

.field private context:Landroid/content/Context;

.field private triggers:Ljava/util/Hashtable;

.field private urlVariables:Ljava/util/Hashtable;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-string v1, "Invitation Title To Localize"

    iput-object v1, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationTitle:Ljava/lang/String;

    .line 18
    const-string v1, "Invitation Message To Localize"

    iput-object v1, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationMessage:Ljava/lang/String;

    .line 19
    const-string v1, "Yes To Localize"

    iput-object v1, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationYes:Ljava/lang/String;

    .line 20
    const-string v1, "No To Localize"

    iput-object v1, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationNo:Ljava/lang/String;

    .line 29
    move-object v0, p0

    .line 30
    .local v0, "_tmp":Lcom/iperceptions/iperceptionssdk/UnityBridge;
    sput-object p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->instance:Lcom/iperceptions/iperceptionssdk/UnityBridge;

    .line 31
    return-void
.end method

.method public static instance()Lcom/iperceptions/iperceptionssdk/UnityBridge;
    .locals 1

    .prologue
    .line 35
    sget-object v0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->instance:Lcom/iperceptions/iperceptionssdk/UnityBridge;

    if-nez v0, :cond_0

    .line 36
    new-instance v0, Lcom/iperceptions/iperceptionssdk/UnityBridge;

    invoke-direct {v0}, Lcom/iperceptions/iperceptionssdk/UnityBridge;-><init>()V

    sput-object v0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->instance:Lcom/iperceptions/iperceptionssdk/UnityBridge;

    .line 37
    :cond_0
    sget-object v0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->instance:Lcom/iperceptions/iperceptionssdk/UnityBridge;

    return-object v0
.end method


# virtual methods
.method public AddTriggers(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "aKey"    # Ljava/lang/String;
    .param p2, "aValue"    # Ljava/lang/String;

    .prologue
    .line 129
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    .line 131
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "UnityBridge::AddTriggers() Triggers Hashtable is null. Did you InitTriggers()?"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 136
    :goto_0
    return-void

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    invoke-virtual {v0, p1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public AddUrlVariables(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "aKey"    # Ljava/lang/String;
    .param p2, "aValue"    # Ljava/lang/String;

    .prologue
    .line 168
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->urlVariables:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    .line 170
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "UnityBridge::AddUrlVariables() Triggers urlVariables is null. Did you InitUrlVariables()?"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 175
    :goto_0
    return-void

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->urlVariables:Ljava/util/Hashtable;

    invoke-virtual {v0, p1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public ClearTriggers()V
    .locals 2

    .prologue
    .line 116
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    .line 118
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "UnityBridge::ClearTriggers() Triggers Hashtable is null. Did you InitTriggers()?"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 123
    :goto_0
    return-void

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    goto :goto_0
.end method

.method public ClearUrlVariables()V
    .locals 2

    .prologue
    .line 155
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->urlVariables:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    .line 157
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "UnityBridge::ClearUrlVariables() urlVariables Hashtable is null. Did you InitUrlVariables()?"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 162
    :goto_0
    return-void

    .line 161
    :cond_0
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->urlVariables:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    goto :goto_0
.end method

.method public DebugPrintTriggers()V
    .locals 6

    .prologue
    .line 181
    iget-object v3, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    if-nez v3, :cond_1

    .line 183
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v4, "UnityBridge::DebugPrintTriggerValueAtKey() Triggers Hashtable is null. Did you InitTriggers()?"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 191
    :cond_0
    return-void

    .line 186
    :cond_1
    iget-object v3, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    invoke-virtual {v3}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v2

    .line 188
    .local v2, "keys":Ljava/util/Set;
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "iterator":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 189
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 188
    .local v1, "key":Ljava/lang/String;
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Value of "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " is: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v3, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    invoke-virtual {v3, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public DebugPrintUrlVariables()V
    .locals 2

    .prologue
    .line 195
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->urlVariables:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    .line 197
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "UnityBridge::DebugPrintUrlVariables() urlVariables Hashtable is null. Did you InitUrlVariables()?"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 202
    :goto_0
    return-void

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->urlVariables:Ljava/util/Hashtable;

    invoke-virtual {p0, v0}, Lcom/iperceptions/iperceptionssdk/UnityBridge;->PrintHashTable(Ljava/util/Hashtable;)V

    goto :goto_0
.end method

.method public InitTriggers()V
    .locals 2

    .prologue
    .line 103
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    .line 105
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    .line 110
    :goto_0
    return-void

    .line 109
    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "UnityBridge::InitTriggers() Triggers Hashtable is already initiated."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public InitUrlVariables()V
    .locals 2

    .prologue
    .line 142
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->urlVariables:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    .line 144
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->urlVariables:Ljava/util/Hashtable;

    .line 149
    :goto_0
    return-void

    .line 148
    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "UnityBridge::InitUrlVariables() urlVariables Hashtable is already initiated."

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public PrintHashTable(Ljava/util/Hashtable;)V
    .locals 6
    .param p1, "aHashtable"    # Ljava/util/Hashtable;

    .prologue
    .line 208
    invoke-virtual {p1}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v2

    .line 210
    .local v2, "keys":Ljava/util/Set;
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "iterator":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 211
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 210
    .local v1, "key":Ljava/lang/String;
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Value of "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " is: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p1, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 213
    .end local v1    # "key":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method public iPerceptionTriggerEvent(Landroid/app/Activity;)V
    .locals 2
    .param p1, "aActivity"    # Landroid/app/Activity;

    .prologue
    .line 52
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    .line 54
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "UnityBridge::iPerceptionTriggerEvent() Triggers Hashtable is null. Did you InitTriggers()?"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 59
    :goto_0
    return-void

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->triggers:Ljava/util/Hashtable;

    sget-object v1, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;->SKIP_SURVEY_ICON_DISPLAY:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$Options;

    invoke-static {v1}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->triggerEvent(Ljava/util/Hashtable;Landroid/app/Activity;Ljava/util/EnumSet;)V

    goto :goto_0
.end method

.method public iPerceptionsClearCache(Landroid/content/Context;)V
    .locals 0
    .param p1, "aContext"    # Landroid/content/Context;

    .prologue
    .line 90
    invoke-static {p1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->clearCache(Landroid/content/Context;)V

    .line 91
    return-void
.end method

.method public iPerceptionsInit(Ljava/lang/String;)V
    .locals 0
    .param p1, "aApiToken"    # Ljava/lang/String;

    .prologue
    .line 47
    invoke-static {p1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->init(Ljava/lang/String;)V

    .line 48
    return-void
.end method

.method public iPerceptionsSetIconPosition(II)V
    .locals 3
    .param p1, "aProjectType"    # I
    .param p2, "aIconPosition"    # I

    .prologue
    .line 65
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/ProjectType;->values()[Lcom/iperceptions/iperceptionssdk/ProjectType;

    move-result-object v2

    aget-object v1, v2, p1

    .line 66
    .local v1, "projectType":Lcom/iperceptions/iperceptionssdk/ProjectType;
    invoke-static {}, Lcom/iperceptions/iperceptionssdk/IconPosition;->values()[Lcom/iperceptions/iperceptionssdk/IconPosition;

    move-result-object v2

    aget-object v0, v2, p2

    .line 67
    .local v0, "iconPosition":Lcom/iperceptions/iperceptionssdk/IconPosition;
    invoke-static {v1, v0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->setIconPosition(Lcom/iperceptions/iperceptionssdk/ProjectType;Lcom/iperceptions/iperceptionssdk/IconPosition;)V

    .line 68
    return-void
.end method

.method public iPerceptionsSetInvitationPopUp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "aTitle"    # Ljava/lang/String;
    .param p2, "aMessage"    # Ljava/lang/String;
    .param p3, "aYesText"    # Ljava/lang/String;
    .param p4, "aNoText"    # Ljava/lang/String;

    .prologue
    .line 95
    iput-object p1, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationTitle:Ljava/lang/String;

    .line 96
    iput-object p2, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationMessage:Ljava/lang/String;

    .line 97
    iput-object p3, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationYes:Ljava/lang/String;

    .line 98
    iput-object p4, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->InvitationNo:Ljava/lang/String;

    .line 99
    return-void
.end method

.method public iPerceptionsSetShowNotification(Z)V
    .locals 0
    .param p1, "aShowNotification"    # Z

    .prologue
    .line 85
    invoke-static {p1}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->setShowNotification(Z)V

    .line 86
    return-void
.end method

.method public iPerceptionsSetUrlVariables()V
    .locals 2

    .prologue
    .line 72
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->urlVariables:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    .line 74
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "UnityBridge::iPerceptionsSetUrlVariables() urlVariables Hashtable is null. Did you InitUrlVariables()?"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 79
    :goto_0
    return-void

    .line 78
    :cond_0
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->urlVariables:Ljava/util/Hashtable;

    invoke-static {v0}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->setUrlVariables(Ljava/util/Hashtable;)V

    goto :goto_0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0
    .param p1, "aContext"    # Landroid/content/Context;

    .prologue
    .line 42
    iput-object p1, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->context:Landroid/content/Context;

    .line 43
    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .locals 2
    .param p1, "aMessage"    # Ljava/lang/String;

    .prologue
    .line 217
    iget-object v0, p0, Lcom/iperceptions/iperceptionssdk/UnityBridge;->context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 218
    return-void
.end method

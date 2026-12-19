.class public Lcom/crittercism/app/CritterJSInterface;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcrittercism/android/ar;


# direct methods
.method constructor <init>(Lcrittercism/android/ar;)V
    .locals 1
    .param p1, "instance"    # Lcrittercism/android/ar;

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    if-nez p1, :cond_0

    .line 24
    const-string v0, "CritterJSInterface"

    invoke-static {v0}, Lcom/crittercism/app/CritterJSInterface;->a(Ljava/lang/String;)V

    .line 26
    :cond_0
    iput-object p1, p0, Lcom/crittercism/app/CritterJSInterface;->a:Lcrittercism/android/ar;

    .line 27
    return-void
.end method

.method private static a(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 564
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/crittercism/app/CritterJSInterface;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "() badly initialized: null instance."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 567
    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    invoke-static {v0, v1}, Lcrittercism/android/dp;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 568
    return-void
.end method


# virtual methods
.method public logError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "errorMsg"    # Ljava/lang/String;
    .param p2, "stackStr"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    const/4 v4, 0x1

    .line 33
    .line 1042
    :try_start_0
    iget-object v0, p0, Lcom/crittercism/app/CritterJSInterface;->a:Lcrittercism/android/ar;

    if-nez v0, :cond_1

    .line 1043
    const-string v0, "logError"

    invoke-static {v0}, Lcom/crittercism/app/CritterJSInterface;->a(Ljava/lang/String;)V

    .line 1065
    :cond_0
    :goto_0
    return-void

    .line 1056
    :cond_1
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1062
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1068
    const-string v1, ""

    .line 1069
    const-string v0, ""

    .line 1070
    const-string v2, ":"

    const/4 v3, 0x2

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 1071
    array-length v3, v2

    if-lez v3, :cond_2

    .line 1072
    const/4 v1, 0x0

    aget-object v1, v2, v1

    const-string v3, "Uncaught "

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 1073
    if-gez v1, :cond_4

    .line 1074
    const/4 v1, 0x0

    aget-object v1, v2, v1

    .line 1078
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1081
    :cond_2
    array-length v3, v2

    if-le v3, v4, :cond_3

    .line 1082
    const/4 v0, 0x1

    aget-object v0, v2, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1085
    :cond_3
    new-instance v2, Lcrittercism/android/ci;

    invoke-direct {v2, v1, v0, p2}, Lcrittercism/android/ci;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1086
    iget-object v0, p0, Lcom/crittercism/app/CritterJSInterface;->a:Lcrittercism/android/ar;

    invoke-virtual {v0, v2}, Lcrittercism/android/ar;->b(Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 35
    :catch_0
    move-exception v0

    throw v0

    .line 1076
    :cond_4
    const/4 v1, 0x0

    :try_start_1
    aget-object v1, v2, v1

    const/16 v3, 0x9

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v1

    goto :goto_1

    .line 37
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

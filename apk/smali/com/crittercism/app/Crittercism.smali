.class public Lcom/crittercism/app/Crittercism;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static _logCrashException(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "msg"    # Ljava/lang/String;
    .param p1, "stack"    # Ljava/lang/String;

    .prologue
    .line 566
    if-eqz p0, :cond_0

    if-nez p1, :cond_1

    .line 567
    :cond_0
    :try_start_0
    const-string v0, "Unable to handle application crash. Missing parameters"

    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    .line 576
    :goto_0
    return-void

    .line 570
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_logCrashException(msg, stack) called: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 571
    new-instance v0, Lcom/crittercism/integrations/PluginException;

    invoke-direct {v0, p0, p1}, Lcom/crittercism/integrations/PluginException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->_logCrashException(Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 574
    :catch_0
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static _logCrashException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "stack"    # Ljava/lang/String;

    .prologue
    .line 552
    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-nez p2, :cond_1

    .line 553
    :cond_0
    :try_start_0
    const-string v0, "Unable to handle application crash. Missing parameters"

    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    .line 562
    :goto_0
    return-void

    .line 556
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_logCrashException(name, msg, stack) called: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 557
    new-instance v0, Lcom/crittercism/integrations/PluginException;

    invoke-direct {v0, p0, p1, p2}, Lcom/crittercism/integrations/PluginException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->_logCrashException(Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 560
    :catch_0
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static _logCrashException(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[I)V
    .locals 7
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "classStackElems"    # [Ljava/lang/String;
    .param p3, "methodStackElems"    # [Ljava/lang/String;
    .param p4, "fileStackElems"    # [Ljava/lang/String;
    .param p5, "lineNumberStackElems"    # [I

    .prologue
    .line 585
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_logCrashException(String, String, String[], String[], String[], int[]) called: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 586
    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    if-eqz p4, :cond_0

    if-nez p5, :cond_1

    .line 589
    :cond_0
    const-string v0, "Unable to handle application crash. Missing parameters"

    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    .line 605
    :goto_0
    return-void

    .line 593
    :cond_1
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 v1, 0x1

    aput-object p3, v0, v1

    const/4 v1, 0x2

    aput-object p4, v0, v1

    const/4 v1, 0x3

    aput-object p5, v0, v1

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->a([Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 595
    const-string v0, "Unable to handle application crash. Missing stack elements"

    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 603
    :catch_0
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 599
    :cond_2
    :try_start_1
    new-instance v0, Lcom/crittercism/integrations/PluginException;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/crittercism/integrations/PluginException;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[I)V

    .line 601
    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->_logCrashException(Ljava/lang/Throwable;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0
.end method

.method public static _logCrashException(Ljava/lang/Throwable;)V
    .locals 2
    .param p0, "exception"    # Ljava/lang/Throwable;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .prologue
    .line 643
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_logCrashException(Throwable) called with throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 14654
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 15018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 14656
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 14657
    const-string v0, "_logCrashException"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 14661
    :goto_0
    return-void

    .line 15186
    :cond_0
    iget-boolean v1, v0, Lcrittercism/android/ar;->b:Z

    .line 14659
    if-nez v1, :cond_1

    .line 14660
    const-string v0, "_logCrashException"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 646
    :catch_0
    move-exception v0

    throw v0

    .line 14663
    :cond_1
    :try_start_1
    invoke-virtual {v0, p0}, Lcrittercism/android/ar;->a(Ljava/lang/Throwable;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 648
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static _logHandledException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "stack"    # Ljava/lang/String;

    .prologue
    .line 258
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_logHandledException(name, msg, stack) called: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 259
    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-nez p2, :cond_1

    .line 260
    :cond_0
    const-string v0, "Calling logHandledException with null parameter(s). Nothing will be reported to Crittercism"

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 270
    :goto_0
    return-void

    .line 263
    :cond_1
    new-instance v0, Lcom/crittercism/integrations/PluginException;

    invoke-direct {v0, p0, p1, p2}, Lcom/crittercism/integrations/PluginException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->logHandledException(Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 266
    :catch_0
    move-exception v0

    throw v0

    .line 268
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static _logHandledException(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[I)V
    .locals 7
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "classStackElems"    # [Ljava/lang/String;
    .param p3, "methodStackElems"    # [Ljava/lang/String;
    .param p4, "fileStackElems"    # [Ljava/lang/String;
    .param p5, "lineNumberStackElems"    # [I

    .prologue
    .line 279
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_logHandledException(name, msg, classes, methods, files, lines) called: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 280
    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-nez p2, :cond_1

    .line 281
    :cond_0
    const-string v0, "Calling logHandledException with null parameter(s). Nothing will be reported to Crittercism"

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 291
    :goto_0
    return-void

    .line 284
    :cond_1
    new-instance v0, Lcom/crittercism/integrations/PluginException;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/crittercism/integrations/PluginException;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[I)V

    .line 285
    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->logHandledException(Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 287
    :catch_0
    move-exception v0

    throw v0

    .line 289
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method private static a(Lcrittercism/android/bf$a;)V
    .locals 2

    .prologue
    .line 1089
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Crittercism cannot be initialized. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcrittercism/android/bf$a;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1090
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static a(Ljava/lang/String;)V
    .locals 4

    .prologue
    .line 177
    const-string v0, "Crittercism cannot be initialized"

    new-instance v1, Ljava/lang/NullPointerException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " was null"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcrittercism/android/dp;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 178
    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/net/URL;JJJILjava/lang/Exception;)V
    .locals 14

    .prologue
    .line 352
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 10018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 354
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 355
    const-string v0, "logNetworkRequest"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 10501
    :goto_0
    return-void

    .line 10186
    :cond_0
    iget-boolean v0, v0, Lcrittercism/android/ar;->b:Z

    .line 357
    if-nez v0, :cond_1

    .line 358
    const-string v0, "logNetworkRequest"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V

    goto :goto_0

    .line 376
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long v12, v0, p2

    .line 10492
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v1

    .line 11018
    iget-object v0, v1, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 10496
    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 10497
    const-string v0, "logNetworkRequest"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    goto :goto_0

    .line 11186
    :cond_2
    iget-boolean v0, v1, Lcrittercism/android/ar;->b:Z

    .line 10499
    if-nez v0, :cond_3

    .line 10500
    const-string v0, "logNetworkRequest"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v2, p0

    move-object v3, p1

    move-wide/from16 v4, p2

    move-wide/from16 v6, p4

    move-wide/from16 v8, p6

    move/from16 v10, p8

    move-object/from16 v11, p9

    .line 10503
    invoke-virtual/range {v1 .. v13}, Lcrittercism/android/ar;->a(Ljava/lang/String;Ljava/net/URL;JJJILjava/lang/Exception;J)V

    goto :goto_0
.end method

.method private static varargs a([Ljava/lang/Object;)Z
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 611
    aget-object v2, p0, v0

    if-nez v2, :cond_1

    .line 624
    :cond_0
    :goto_0
    return v0

    .line 614
    :cond_1
    aget-object v2, p0, v0

    invoke-static {v2}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v3

    move v2, v1

    .line 615
    :goto_1
    const/4 v4, 0x4

    if-ge v2, v4, :cond_2

    .line 616
    aget-object v4, p0, v2

    if-eqz v4, :cond_0

    .line 619
    aget-object v4, p0, v2

    invoke-static {v4}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v4

    .line 620
    if-ne v4, v3, :cond_0

    .line 615
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    move v0, v1

    .line 624
    goto :goto_0
.end method

.method private static b(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 1075
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Must initialize Crittercism before calling "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v1, Lcom/crittercism/app/Crittercism;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(). Request is being ignored..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1078
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    invoke-static {v0, v1}, Lcrittercism/android/dp;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1079
    return-void
.end method

.method public static beginTransaction(Ljava/lang/String;)V
    .locals 5
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 860
    .line 24869
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v1

    .line 25018
    iget-object v0, v1, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 24871
    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 24872
    const-string v0, "beginTransaction"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 25563
    :cond_0
    :goto_0
    return-void

    .line 25186
    :cond_1
    iget-boolean v0, v1, Lcrittercism/android/ar;->b:Z

    .line 24874
    if-nez v0, :cond_2

    .line 24875
    const-string v0, "beginTransaction"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 862
    :catch_0
    move-exception v0

    throw v0

    .line 25536
    :cond_2
    :try_start_1
    iget-boolean v0, v1, Lcrittercism/android/ar;->v:Z

    if-eqz v0, :cond_3

    .line 25537
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Transactions are not supported for services. Ignoring Crittercism.beginTransaction() call for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 864
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 25545
    :cond_3
    :try_start_2
    invoke-static {p0}, Lcom/crittercism/app/Transaction;->a(Ljava/lang/String;)Lcom/crittercism/app/Transaction;

    move-result-object v2

    .line 25546
    instance-of v0, v2, Lcrittercism/android/ay;

    if-eqz v0, :cond_0

    .line 25548
    iget-object v3, v1, Lcrittercism/android/ar;->C:Ljava/util/Map;

    monitor-enter v3
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 25549
    :try_start_3
    iget-object v0, v1, Lcrittercism/android/ar;->C:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/crittercism/app/Transaction;

    .line 25550
    if-eqz v0, :cond_4

    .line 25551
    check-cast v0, Lcrittercism/android/ay;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 25679
    :try_start_4
    invoke-virtual {v0}, Lcrittercism/android/ay;->i()V
    :try_end_4
    .catch Ljava/lang/ThreadDeath; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 25555
    :cond_4
    :goto_1
    :try_start_5
    iget-object v0, v1, Lcrittercism/android/ar;->C:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v4, 0x32

    if-le v0, v4, :cond_5

    .line 25556
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Crittercism only supports a maximum of 50 concurrent transactions. Ignoring Crittercism.beginTransaction() call for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 25558
    monitor-exit v3

    goto :goto_0

    .line 25563
    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catch Ljava/lang/ThreadDeath; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1

    .line 25681
    :catch_2
    move-exception v0

    :try_start_7
    throw v0

    .line 25683
    :catch_3
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_1

    .line 25561
    :cond_5
    iget-object v0, v1, Lcrittercism/android/ar;->C:Ljava/util/Map;

    invoke-interface {v0, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25562
    invoke-virtual {v2}, Lcom/crittercism/app/Transaction;->a()V

    .line 25563
    monitor-exit v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_0
.end method

.method private static c(Ljava/lang/String;)V
    .locals 2

    .prologue
    .line 1082
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "User has opted out of Crittercism. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v1, Lcom/crittercism/app/Crittercism;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "() call is being ignored..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1085
    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 1086
    return-void
.end method

.method public static didCrashOnLastLoad()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 12527
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v1

    .line 13018
    iget-object v2, v1, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 12529
    invoke-virtual {v2}, Lcrittercism/android/dk;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 12530
    const-string v1, "didCrashOnLastLoad"

    invoke-static {v1}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V

    .line 14030
    :cond_0
    :goto_0
    return v0

    .line 13186
    :cond_1
    iget-boolean v2, v1, Lcrittercism/android/ar;->b:Z

    .line 12532
    if-nez v2, :cond_2

    .line 12535
    const-string v1, "didCrashOnLoad"

    invoke-static {v1}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 519
    :catch_0
    move-exception v0

    throw v0

    .line 14029
    :cond_2
    :try_start_1
    iget-object v2, v1, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    invoke-virtual {v2}, Lcrittercism/android/dk;->a()Z

    move-result v2

    if-nez v2, :cond_0

    .line 14033
    iget-object v1, v1, Lcrittercism/android/ar;->e:Landroid/os/ConditionVariable;

    invoke-virtual {v1}, Landroid/os/ConditionVariable;->block()V

    .line 14034
    sget-boolean v0, Lcrittercism/android/di;->a:Z
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 521
    :catch_1
    move-exception v1

    invoke-static {v1}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static endTransaction(Ljava/lang/String;)V
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 883
    .line 25892
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 26018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 25894
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 25895
    const-string v0, "endTransaction"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 26572
    :cond_0
    :goto_0
    return-void

    .line 26186
    :cond_1
    iget-boolean v1, v0, Lcrittercism/android/ar;->b:Z

    .line 25897
    if-nez v1, :cond_2

    .line 25898
    const-string v0, "endTransaction"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 885
    :catch_0
    move-exception v0

    throw v0

    .line 26569
    :cond_2
    :try_start_1
    iget-boolean v1, v0, Lcrittercism/android/ar;->v:Z

    if-eqz v1, :cond_3

    .line 26570
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Transactions are not supported for services. Ignoring Crittercism.endTransaction() call for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 887
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 26576
    :cond_3
    :try_start_2
    iget-object v1, v0, Lcrittercism/android/ar;->C:Ljava/util/Map;

    monitor-enter v1
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 26577
    :try_start_3
    iget-object v0, v0, Lcrittercism/android/ar;->C:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/crittercism/app/Transaction;

    .line 26578
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 26580
    if-eqz v0, :cond_0

    .line 26581
    :try_start_4
    invoke-virtual {v0}, Lcom/crittercism/app/Transaction;->b()V
    :try_end_4
    .catch Ljava/lang/ThreadDeath; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_0

    .line 26578
    :catchall_0
    move-exception v0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catch Ljava/lang/ThreadDeath; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1
.end method

.method public static failTransaction(Ljava/lang/String;)V
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 906
    .line 26915
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 27018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 26917
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 26918
    const-string v0, "failTransaction"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 27590
    :cond_0
    :goto_0
    return-void

    .line 27186
    :cond_1
    iget-boolean v1, v0, Lcrittercism/android/ar;->b:Z

    .line 26920
    if-nez v1, :cond_2

    .line 26921
    const-string v0, "failTransaction"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 908
    :catch_0
    move-exception v0

    throw v0

    .line 27587
    :cond_2
    :try_start_1
    iget-boolean v1, v0, Lcrittercism/android/ar;->v:Z

    if-eqz v1, :cond_3

    .line 27588
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Transactions are not supported for services. Ignoring Crittercism.failTransaction() call for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 910
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 27594
    :cond_3
    :try_start_2
    iget-object v1, v0, Lcrittercism/android/ar;->C:Ljava/util/Map;

    monitor-enter v1
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 27595
    :try_start_3
    iget-object v0, v0, Lcrittercism/android/ar;->C:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/crittercism/app/Transaction;

    .line 27596
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 27598
    if-eqz v0, :cond_0

    .line 27599
    :try_start_4
    invoke-virtual {v0}, Lcom/crittercism/app/Transaction;->c()V
    :try_end_4
    .catch Ljava/lang/ThreadDeath; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_0

    .line 27596
    :catchall_0
    move-exception v0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catch Ljava/lang/ThreadDeath; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1
.end method

.method public static generateRateMyAppAlertDialog(Landroid/content/Context;)Landroid/app/AlertDialog;
    .locals 4
    .param p0, "activityContext"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0

    .line 135
    .line 4146
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v3

    .line 4393
    iget-object v1, v3, Lcrittercism/android/ar;->D:Lcrittercism/android/dl;

    if-eqz v1, :cond_0

    .line 4394
    iget-object v1, v3, Lcrittercism/android/ar;->D:Lcrittercism/android/dl;

    invoke-virtual {v1}, Lcrittercism/android/dl;->b()Ljava/lang/String;

    move-result-object v2

    .line 4395
    iget-object v1, v3, Lcrittercism/android/ar;->D:Lcrittercism/android/dl;

    invoke-virtual {v1}, Lcrittercism/android/dl;->c()Ljava/lang/String;

    move-result-object v1

    .line 4398
    :goto_0
    invoke-virtual {v3, p0, v1, v2}, Lcrittercism/android/ar;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v0

    .line 142
    :goto_1
    return-object v0

    .line 137
    :catch_0
    move-exception v0

    throw v0

    .line 139
    :catch_1
    move-exception v1

    invoke-static {v1}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    move-object v1, v0

    move-object v2, v0

    goto :goto_0
.end method

.method public static generateRateMyAppAlertDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/AlertDialog;
    .locals 1
    .param p0, "activityContext"    # Landroid/content/Context;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;

    .prologue
    .line 92
    .line 4107
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcrittercism/android/ar;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v0

    .line 99
    :goto_0
    return-object v0

    .line 94
    :catch_0
    move-exception v0

    throw v0

    .line 96
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    .line 99
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getOptOutStatus()Z
    .locals 1

    .prologue
    .line 17719
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 18018
    iget-object v0, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 17721
    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    move-result v0

    .line 714
    :goto_0
    return v0

    .line 711
    :catch_0
    move-exception v0

    throw v0

    .line 713
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    .line 714
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getTransactionValue(Ljava/lang/String;)I
    .locals 3
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    const/4 v0, -0x1

    .line 953
    .line 28963
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v1

    .line 29018
    iget-object v2, v1, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 28965
    invoke-virtual {v2}, Lcrittercism/android/dk;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 28966
    const-string v1, "getTransactionValue"

    invoke-static {v1}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 28970
    :goto_0
    return v0

    .line 29186
    :cond_0
    iget-boolean v2, v1, Lcrittercism/android/ar;->b:Z

    .line 28968
    if-nez v2, :cond_1

    .line 28969
    const-string v1, "getTransactionValue"

    invoke-static {v1}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 955
    :catch_0
    move-exception v0

    throw v0

    .line 28973
    :cond_1
    :try_start_1
    invoke-virtual {v1, p0}, Lcrittercism/android/ar;->b(Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    move-result v0

    goto :goto_0

    .line 957
    :catch_1
    move-exception v1

    invoke-static {v1}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static declared-synchronized initialize(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "appID"    # Ljava/lang/String;

    .prologue
    .line 173
    const-class v1, Lcom/crittercism/app/Crittercism;

    monitor-enter v1

    :try_start_0
    new-instance v0, Lcom/crittercism/app/CrittercismConfig;

    invoke-direct {v0}, Lcom/crittercism/app/CrittercismConfig;-><init>()V

    invoke-static {p0, p1, v0}, Lcom/crittercism/app/Crittercism;->initialize(Landroid/content/Context;Ljava/lang/String;Lcom/crittercism/app/CrittercismConfig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    monitor-exit v1

    return-void

    .line 173
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized initialize(Landroid/content/Context;Ljava/lang/String;Lcom/crittercism/app/CrittercismConfig;)V
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "appID"    # Ljava/lang/String;
    .param p2, "config"    # Lcom/crittercism/app/CrittercismConfig;

    .prologue
    .line 162
    const-class v1, Lcom/crittercism/app/Crittercism;

    monitor-enter v1

    .line 5181
    if-nez p1, :cond_1

    .line 5182
    :try_start_0
    const-class v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Lcrittercism/android/bf$a; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5189
    :cond_0
    :goto_0
    monitor-exit v1

    return-void

    .line 5184
    :cond_1
    if-nez p0, :cond_2

    .line 5185
    :try_start_1
    const-class v0, Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->a(Ljava/lang/String;)V
    :try_end_1
    .catch Lcrittercism/android/bf$a; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 164
    :catch_0
    move-exception v0

    :try_start_2
    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->a(Lcrittercism/android/bf$a;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 162
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 5187
    :cond_2
    if-nez p2, :cond_3

    .line 5188
    :try_start_3
    const-class v0, Lcom/crittercism/app/CrittercismConfig;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->a(Ljava/lang/String;)V
    :try_end_3
    .catch Lcrittercism/android/bf$a; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/ThreadDeath; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 166
    :catch_1
    move-exception v0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 5192
    :cond_3
    :try_start_5
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 6186
    iget-boolean v0, v0, Lcrittercism/android/ar;->b:Z

    .line 5192
    if-nez v0, :cond_0

    .line 5193
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 5194
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 6191
    iput-object p1, v0, Lcrittercism/android/ar;->d:Ljava/lang/String;

    .line 6192
    iput-object p0, v0, Lcrittercism/android/ar;->c:Landroid/content/Context;

    .line 6193
    iput-object p2, v0, Lcrittercism/android/ar;->w:Lcom/crittercism/app/CrittercismConfig;

    .line 6195
    iget-object v4, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    invoke-virtual {v4}, Lcrittercism/android/dk;->a()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 6207
    const-string v0, "User opted out. Not initializing Crittercism"

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 5195
    :goto_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long v2, v4, v2

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    .line 5196
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Crittercism finished initializing in "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V
    :try_end_5
    .catch Lcrittercism/android/bf$a; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/ThreadDeath; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0

    .line 168
    :catch_2
    move-exception v0

    :try_start_6
    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_0

    .line 6198
    :cond_4
    :try_start_7
    invoke-virtual {v0}, Lcrittercism/android/ar;->D()V
    :try_end_7
    .catch Lcrittercism/android/bf$a; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/ThreadDeath; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_1
.end method

.method public static instrumentWebView(Landroid/webkit/WebView;)V
    .locals 4
    .param p0, "webView"    # Landroid/webkit/WebView;

    .prologue
    .line 672
    .line 15681
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v1

    .line 16018
    iget-object v0, v1, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 15683
    invoke-virtual {v0}, Lcrittercism/android/dk;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 15684
    const-string v0, "instrumentWebView"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 16615
    :cond_0
    :goto_0
    return-void

    .line 16186
    :cond_1
    iget-boolean v0, v1, Lcrittercism/android/ar;->b:Z

    .line 15686
    if-nez v0, :cond_2

    .line 15687
    const-string v0, "instrumentWebView"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 674
    :catch_0
    move-exception v0

    throw v0

    .line 15690
    :cond_2
    if-nez p0, :cond_3

    .line 15691
    :try_start_1
    const-string v0, "WebView was null. Skipping instrumentation."

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 676
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 16566
    :cond_3
    :try_start_2
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v0, v2, :cond_4

    .line 16567
    const-string v0, "Crittercism.instrumentWebView(WebView) not called on the UI thread. Skipping instrumentation"

    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 16593
    :cond_4
    iget-object v2, v1, Lcrittercism/android/ar;->G:Ljava/util/Set;

    monitor-enter v2
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 16594
    :try_start_3
    iget-object v0, v1, Lcrittercism/android/ar;->G:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 16595
    monitor-exit v2

    goto :goto_0

    .line 16599
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/ThreadDeath; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    .line 16597
    :cond_5
    :try_start_5
    iget-object v0, v1, Lcrittercism/android/ar;->G:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 16599
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 16603
    :try_start_6
    new-instance v0, Lcrittercism/android/ap;

    invoke-direct {v0}, Lcrittercism/android/ap;-><init>()V
    :try_end_6
    .catch Lcrittercism/android/cd; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/ThreadDeath; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1

    .line 17037
    :try_start_7
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xf

    if-gt v0, v2, :cond_6

    .line 17039
    invoke-static {p0}, Lcrittercism/android/ap;->a(Landroid/webkit/WebView;)Landroid/webkit/WebViewClient;
    :try_end_7
    .catch Lcrittercism/android/cd; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/lang/ThreadDeath; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_1

    move-result-object v0

    .line 16618
    :goto_1
    :try_start_8
    new-instance v2, Lcrittercism/android/ao;

    iget-object v3, v1, Lcrittercism/android/ar;->c:Landroid/content/Context;

    invoke-direct {v2, v3, v0}, Lcrittercism/android/ao;-><init>(Landroid/content/Context;Landroid/webkit/WebViewClient;)V

    .line 16619
    invoke-virtual {p0, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 16620
    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getJavaScriptEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 16621
    new-instance v0, Lcom/crittercism/app/CritterJSInterface;

    invoke-direct {v0, v1}, Lcom/crittercism/app/CritterJSInterface;-><init>(Lcrittercism/android/ar;)V

    const-string v1, "_crttr"

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 16605
    :catch_2
    move-exception v0

    invoke-virtual {v0}, Lcrittercism/android/cd;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/ThreadDeath; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_1

    goto :goto_0

    .line 17040
    :cond_6
    :try_start_9
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x12

    if-gt v0, v2, :cond_7

    .line 17042
    invoke-static {p0}, Lcrittercism/android/ap;->b(Landroid/webkit/WebView;)Landroid/webkit/WebViewClient;

    move-result-object v0

    goto :goto_1

    .line 17045
    :cond_7
    invoke-static {p0}, Lcrittercism/android/ap;->c(Landroid/webkit/WebView;)Landroid/webkit/WebViewClient;
    :try_end_9
    .catch Lcrittercism/android/cd; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/lang/ThreadDeath; {:try_start_9 .. :try_end_9} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_1

    move-result-object v0

    goto :goto_1

    .line 16613
    :catch_3
    move-exception v0

    :try_start_a
    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    .line 16614
    const-string v0, "Failed to find WebViewClient. WebView will not be instrumented."

    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/ThreadDeath; {:try_start_a .. :try_end_a} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_a} :catch_1

    goto/16 :goto_0
.end method

.method public static leaveBreadcrumb(Ljava/lang/String;)V
    .locals 4
    .param p0, "breadcrumb"    # Ljava/lang/String;

    .prologue
    .line 829
    .line 22838
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 23018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 22840
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 22841
    const-string v0, "leaveBreadcrumb"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 22849
    :cond_0
    :goto_0
    return-void

    .line 23186
    :cond_1
    iget-boolean v1, v0, Lcrittercism/android/ar;->b:Z

    .line 22843
    if-nez v1, :cond_2

    .line 22844
    const-string v0, "leaveBreadcrumb"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 831
    :catch_0
    move-exception v0

    throw v0

    .line 22847
    :cond_2
    if-nez p0, :cond_3

    .line 22848
    :try_start_1
    const-string v0, "Cannot leave null breadcrumb"

    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    invoke-static {v0, v1}, Lcrittercism/android/dp;->b(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 833
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 23855
    :cond_3
    :try_start_2
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-nez v1, :cond_0

    .line 23859
    new-instance v1, Lcrittercism/android/bx;

    sget v2, Lcrittercism/android/bx$a;->a:I

    invoke-direct {v1, p0, v2}, Lcrittercism/android/bx;-><init>(Ljava/lang/String;I)V

    .line 23861
    new-instance v2, Lcrittercism/android/ar$7;

    invoke-direct {v2, v0, v1}, Lcrittercism/android/ar$7;-><init>(Lcrittercism/android/ar;Lcrittercism/android/bx;)V

    .line 23868
    iget-object v1, v0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    invoke-virtual {v1, v2}, Lcrittercism/android/cz;->a(Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 23869
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "SENDING "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " TO EXECUTOR"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 23870
    iget-object v0, v0, Lcrittercism/android/ar;->t:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0
.end method

.method public static logHandledException(Ljava/lang/Throwable;)V
    .locals 2
    .param p0, "t"    # Ljava/lang/Throwable;

    .prologue
    .line 245
    .line 8294
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 9018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 8296
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 8297
    const-string v0, "logHandledException"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 8301
    :goto_0
    return-void

    .line 9186
    :cond_0
    iget-boolean v1, v0, Lcrittercism/android/ar;->b:Z

    .line 8299
    if-nez v1, :cond_1

    .line 8300
    const-string v0, "logHandledException"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 247
    :catch_0
    move-exception v0

    throw v0

    .line 8303
    :cond_1
    :try_start_1
    invoke-virtual {v0, p0}, Lcrittercism/android/ar;->b(Ljava/lang/Throwable;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 249
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static logNetworkRequest(Ljava/lang/String;Ljava/lang/String;JJJII)V
    .locals 10
    .param p0, "method"    # Ljava/lang/String;
    .param p1, "urlString"    # Ljava/lang/String;
    .param p2, "responseTime"    # J
    .param p4, "bytesRead"    # J
    .param p6, "bytesSent"    # J
    .param p8, "responseCode"    # I
    .param p9, "errorCode"    # I

    .prologue
    .line 411
    .line 11424
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 12018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 11426
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 11427
    const-string v0, "logNetworkRequest"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 11439
    :goto_0
    return-void

    .line 12186
    :cond_0
    iget-boolean v0, v0, Lcrittercism/android/ar;->b:Z

    .line 11429
    if-nez v0, :cond_1

    .line 11430
    const-string v0, "logNetworkRequest"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2

    goto :goto_0

    .line 415
    :catch_0
    move-exception v0

    throw v0

    .line 11434
    :cond_1
    :try_start_1
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 11435
    new-instance v9, Lcom/crittercism/error/CRXMLHttpRequestException;

    invoke-static/range {p9 .. p9}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v9, v0}, Lcom/crittercism/error/CRXMLHttpRequestException;-><init>(Ljava/lang/String;)V

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move-wide/from16 v6, p6

    move/from16 v8, p8

    .line 11436
    invoke-static/range {v0 .. v9}, Lcom/crittercism/app/Crittercism;->a(Ljava/lang/String;Ljava/net/URL;JJJILjava/lang/Exception;)V
    :try_end_1
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    .line 11437
    :catch_1
    move-exception v0

    .line 11438
    :try_start_2
    const-string v1, "MalformedURLException"

    invoke-static {v1, v0}, Lcrittercism/android/dp;->a(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_0

    .line 417
    :catch_2
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static logNetworkRequest(Ljava/lang/String;Ljava/net/URL;JJJILjava/lang/Exception;)V
    .locals 2
    .param p0, "method"    # Ljava/lang/String;
    .param p1, "url"    # Ljava/net/URL;
    .param p2, "responseTime"    # J
    .param p4, "bytesRead"    # J
    .param p6, "bytesSent"    # J
    .param p8, "responseCode"    # I
    .param p9, "error"    # Ljava/lang/Exception;

    .prologue
    .line 338
    :try_start_0
    invoke-static/range {p0 .. p9}, Lcom/crittercism/app/Crittercism;->a(Ljava/lang/String;Ljava/net/URL;JJJILjava/lang/Exception;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 345
    :goto_0
    return-void

    .line 341
    :catch_0
    move-exception v0

    throw v0

    .line 343
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static performRateMyAppButtonAction(Lcom/crittercism/app/CritterRateMyAppButtons;)V
    .locals 4
    .param p0, "button"    # Lcom/crittercism/app/CritterRateMyAppButtons;

    .prologue
    .line 43
    .line 2052
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 3018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 2054
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2055
    const-string v0, "performRateMyAppButtonAction"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 3375
    :goto_0
    return-void

    .line 3186
    :cond_0
    iget-boolean v1, v0, Lcrittercism/android/ar;->b:Z

    .line 2057
    if-nez v1, :cond_1

    .line 2058
    const-string v0, "preformRateMyAppButtonAction"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 45
    :catch_0
    move-exception v0

    throw v0

    .line 3349
    :cond_1
    :try_start_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_2

    .line 3350
    const-string v0, "Rate my app not supported below api level 5"

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 47
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 3354
    :cond_2
    :try_start_2
    invoke-virtual {v0}, Lcrittercism/android/ar;->F()Ljava/lang/String;

    move-result-object v1

    .line 3355
    if-nez v1, :cond_3

    .line 3356
    const-string v0, "Cannot create proper URI to open app market.  Returning null."

    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 3360
    :cond_3
    sget-object v2, Lcrittercism/android/ar$4;->a:[I

    invoke-virtual {p0}, Lcom/crittercism/app/CritterRateMyAppButtons;->ordinal()I

    move-result v3

    aget v2, v2, v3
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 3363
    :pswitch_0
    :try_start_3
    invoke-virtual {v0, v1}, Lcrittercism/android/ar;->a(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/ThreadDeath; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    .line 3364
    :catch_2
    move-exception v0

    .line 3365
    :try_start_4
    const-string v1, "performRateMyAppButtonAction(CritterRateMyAppButtons.YES) failed.  Email support@crittercism.com."

    invoke-static {v1}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 3366
    invoke-static {v0}, Lcrittercism/android/dp;->a(Ljava/lang/Throwable;)V
    :try_end_4
    .catch Ljava/lang/ThreadDeath; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_0

    .line 3371
    :pswitch_1
    :try_start_5
    invoke-virtual {v0}, Lcrittercism/android/ar;->E()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/ThreadDeath; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_0

    .line 3373
    :catch_3
    move-exception v0

    :try_start_6
    const-string v0, "performRateMyAppButtonAction(CritterRateMyAppButtons.NO) failed.  Email support@crittercism.com."

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/ThreadDeath; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_0

    .line 3360
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static sendAppLoadData()V
    .locals 3

    .prologue
    .line 6217
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 7018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 6219
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 6220
    const-string v0, "sendAppLoadData"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 7655
    :cond_0
    :goto_0
    return-void

    .line 7186
    :cond_1
    iget-boolean v1, v0, Lcrittercism/android/ar;->b:Z

    .line 6222
    if-nez v1, :cond_2

    .line 6223
    const-string v0, "sendAppLoadData"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 208
    :catch_0
    move-exception v0

    throw v0

    .line 7649
    :cond_2
    :try_start_1
    iget-object v1, v0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    .line 6229
    invoke-virtual {v1}, Lcom/crittercism/app/CrittercismConfig;->delaySendingAppLoad()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 7653
    iget-object v1, v0, Lcrittercism/android/ar;->x:Lcrittercism/android/at;

    invoke-virtual {v1}, Lcrittercism/android/at;->delaySendingAppLoad()Z

    move-result v1

    if-nez v1, :cond_3

    .line 7654
    const-string v0, "CrittercismConfig instance not set to delay sending app loads."

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 210
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 7659
    :cond_3
    :try_start_2
    iget-boolean v1, v0, Lcrittercism/android/ar;->v:Z

    if-nez v1, :cond_0

    .line 7663
    iget-boolean v1, v0, Lcrittercism/android/ar;->F:Z

    if-nez v1, :cond_0

    .line 7667
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcrittercism/android/ar;->F:Z

    .line 7669
    new-instance v1, Lcrittercism/android/ar$1;

    invoke-direct {v1, v0}, Lcrittercism/android/ar$1;-><init>(Lcrittercism/android/ar;)V

    .line 7722
    iget-object v2, v0, Lcrittercism/android/ar;->q:Lcrittercism/android/cz;

    invoke-virtual {v2, v1}, Lcrittercism/android/cz;->a(Ljava/lang/Runnable;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 7723
    iget-object v0, v0, Lcrittercism/android/ar;->t:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 6232
    :cond_4
    const-string v0, "sendAppLoadData() will only send data to Crittercism if \"delaySendingAppLoad\" is set to true in the configuration settings you include in the init call."

    .line 6235
    invoke-static {v0}, Lcrittercism/android/dp;->c(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0
.end method

.method public static setMetadata(Lorg/json/JSONObject;)V
    .locals 2
    .param p0, "metadata"    # Lorg/json/JSONObject;

    .prologue
    .line 758
    .line 20767
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 21018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 20769
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 20770
    const-string v0, "setMetadata"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 20774
    :goto_0
    return-void

    .line 21186
    :cond_0
    iget-boolean v1, v0, Lcrittercism/android/ar;->b:Z

    .line 20772
    if-nez v1, :cond_1

    .line 20773
    const-string v0, "setMetadata"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 760
    :catch_0
    move-exception v0

    throw v0

    .line 20776
    :cond_1
    :try_start_1
    invoke-virtual {v0, p0}, Lcrittercism/android/ar;->a(Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 762
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static setOptOutStatus(Z)V
    .locals 2
    .param p0, "isOptedOut"    # Z

    .prologue
    .line 18746
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 19018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 19196
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 19060
    invoke-interface {v0}, Lcrittercism/android/an;->B()Z

    move-result v0

    if-nez v0, :cond_0

    .line 19061
    const-string v0, "Crittercism has not been initialized with a context and cannot save opt out status to disk. Ignoring request to set opt out status..."

    .line 19064
    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 19086
    :goto_0
    return-void

    .line 19067
    :cond_0
    monitor-enter v1
    :try_end_0
    .catch Lcrittercism/android/bf$a; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2

    .line 19068
    :try_start_1
    iget-boolean v0, v1, Lcrittercism/android/dk;->a:Z

    if-eq v0, p0, :cond_2

    .line 19069
    iget-boolean v0, v1, Lcrittercism/android/dk;->b:Z

    if-eqz v0, :cond_1

    .line 19070
    const-string v0, "Opt out status can only be changed once per session. setOptOutStatus() call is being ignored..."

    .line 19073
    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V

    .line 19074
    monitor-exit v1

    goto :goto_0

    .line 19086
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catch Lcrittercism/android/bf$a; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    .line 736
    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->a(Lcrittercism/android/bf$a;)V

    goto :goto_0

    .line 19076
    :cond_1
    :try_start_3
    invoke-virtual {v1, p0}, Lcrittercism/android/dk;->a(Z)Z

    move-result v0

    .line 19077
    if-eqz v0, :cond_4

    .line 19078
    iput-boolean p0, v1, Lcrittercism/android/dk;->a:Z

    .line 19079
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcrittercism/android/dk;->b:Z

    .line 19206
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 19207
    if-eqz p0, :cond_3

    .line 20207
    const-string v0, "User opted out. Not initializing Crittercism"

    invoke-static {v0}, Lcrittercism/android/dp;->d(Ljava/lang/String;)V

    .line 19086
    :cond_2
    :goto_1
    monitor-exit v1

    goto :goto_0

    .line 19210
    :cond_3
    invoke-virtual {v0}, Lcrittercism/android/ar;->D()V

    goto :goto_1

    .line 19083
    :cond_4
    const/4 v0, 0x0

    iput-boolean v0, v1, Lcrittercism/android/dk;->b:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 738
    :catch_1
    move-exception v0

    throw v0

    .line 740
    :catch_2
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static setTransactionValue(Ljava/lang/String;I)V
    .locals 2
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "value"    # I

    .prologue
    .line 929
    .line 27938
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 28018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 27940
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 27941
    const-string v0, "setTransactionValue"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 28616
    :goto_0
    return-void

    .line 28186
    :cond_0
    iget-boolean v1, v0, Lcrittercism/android/ar;->b:Z

    .line 27943
    if-nez v1, :cond_1

    .line 27944
    const-string v0, "setTransactionValue"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 931
    :catch_0
    move-exception v0

    throw v0

    .line 28605
    :cond_1
    :try_start_1
    iget-boolean v1, v0, Lcrittercism/android/ar;->v:Z

    if-eqz v1, :cond_2

    .line 28606
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Transactions are not supported for services. Ignoring Crittercism.setTransactionValue() call for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 933
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 28611
    :cond_2
    :try_start_2
    iget-object v1, v0, Lcrittercism/android/ar;->C:Ljava/util/Map;

    monitor-enter v1
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 28612
    :try_start_3
    iget-object v0, v0, Lcrittercism/android/ar;->C:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/crittercism/app/Transaction;

    .line 28613
    if-eqz v0, :cond_3

    .line 28614
    invoke-virtual {v0, p1}, Lcom/crittercism/app/Transaction;->a(I)V

    .line 28616
    :cond_3
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/ThreadDeath; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
.end method

.method public static setUsername(Ljava/lang/String;)V
    .locals 3
    .param p0, "username"    # Ljava/lang/String;

    .prologue
    .line 781
    .line 21790
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 22018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 21792
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 21793
    const-string v0, "setUsername"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 21813
    :goto_0
    return-void

    .line 22186
    :cond_0
    iget-boolean v1, v0, Lcrittercism/android/ar;->b:Z

    .line 21795
    if-nez v1, :cond_1

    .line 21796
    const-string v0, "setUsername"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 783
    :catch_0
    move-exception v0

    throw v0

    .line 21800
    :cond_1
    if-nez p0, :cond_2

    .line 21801
    :try_start_1
    const-string v0, "Crittercism.setUsername() given invalid parameter: null"

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 785
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 21805
    :cond_2
    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 21808
    :try_start_3
    const-string v2, "username"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/ThreadDeath; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    .line 21815
    :try_start_4
    invoke-virtual {v0, v1}, Lcrittercism/android/ar;->a(Lorg/json/JSONObject;)V

    goto :goto_0

    .line 21809
    :catch_2
    move-exception v0

    .line 21811
    const-string v1, "Crittercism.setUsername()"

    invoke-static {v1, v0}, Lcrittercism/android/dp;->b(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catch Ljava/lang/ThreadDeath; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_0
.end method

.method public static updateLocation(Landroid/location/Location;)V
    .locals 2
    .param p0, "curLocation"    # Landroid/location/Location;

    .prologue
    .line 990
    .line 29999
    :try_start_0
    invoke-static {}, Lcrittercism/android/ar;->C()Lcrittercism/android/ar;

    move-result-object v0

    .line 30018
    iget-object v1, v0, Lcrittercism/android/ar;->f:Lcrittercism/android/dk;

    .line 30001
    invoke-virtual {v1}, Lcrittercism/android/dk;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 30002
    const-string v0, "updateLocation"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->c(Ljava/lang/String;)V

    .line 30011
    :goto_0
    return-void

    .line 30186
    :cond_0
    iget-boolean v0, v0, Lcrittercism/android/ar;->b:Z

    .line 30004
    if-nez v0, :cond_1

    .line 30005
    const-string v0, "updateLocation"

    invoke-static {v0}, Lcom/crittercism/app/Crittercism;->b(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ThreadDeath; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 992
    :catch_0
    move-exception v0

    throw v0

    .line 30009
    :cond_1
    if-nez p0, :cond_2

    .line 30010
    :try_start_1
    const-string v0, "Cannot leave null location"

    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    invoke-static {v0, v1}, Lcrittercism/android/dp;->b(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catch Ljava/lang/ThreadDeath; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 994
    :catch_1
    move-exception v0

    invoke-static {v0}, Lcrittercism/android/dp;->b(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 30014
    :cond_2
    :try_start_2
    invoke-static {p0}, Lcrittercism/android/au;->a(Landroid/location/Location;)V
    :try_end_2
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0
.end method

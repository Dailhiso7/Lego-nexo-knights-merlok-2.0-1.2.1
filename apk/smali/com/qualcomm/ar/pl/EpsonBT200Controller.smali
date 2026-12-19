.class public Lcom/qualcomm/ar/pl/EpsonBT200Controller;
.super Ljava/lang/Object;
.source "EpsonBT200Controller.java"


# static fields
.field private static final MODULENAME:Ljava/lang/String; = "EpsonBT200Controller"


# instance fields
.field private stereoEnabled:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/qualcomm/ar/pl/EpsonBT200Controller;->stereoEnabled:Z

    .line 34
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    .line 35
    .local v0, "activity":Landroid/app/Activity;
    new-instance v1, Lcom/qualcomm/ar/pl/EpsonBT200Controller$1;

    invoke-direct {v1, p0, v0}, Lcom/qualcomm/ar/pl/EpsonBT200Controller$1;-><init>(Lcom/qualcomm/ar/pl/EpsonBT200Controller;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 44
    return-void
.end method


# virtual methods
.method public getStereo()Z
    .locals 1

    .prologue
    .line 91
    iget-boolean v0, p0, Lcom/qualcomm/ar/pl/EpsonBT200Controller;->stereoEnabled:Z

    return v0
.end method

.method public setStereo(Z)Z
    .locals 14
    .param p1, "enable"    # Z

    .prologue
    .line 49
    const/4 v4, 0x0

    .line 50
    .local v4, "newDisplayMode":I
    if-eqz p1, :cond_0

    .line 52
    const/4 v4, 0x1

    .line 57
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    .line 58
    .local v0, "activity":Landroid/app/Activity;
    const-string v9, "window"

    invoke-virtual {v0, v9}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/WindowManager;

    .line 59
    .local v8, "wm":Landroid/view/WindowManager;
    invoke-interface {v8}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 62
    .local v1, "display":Landroid/view/Display;
    const-class v9, Landroid/view/Display;

    const-string v10, "setDisplayMode"

    const/4 v11, 0x1

    new-array v11, v11, [Ljava/lang/Class;

    const/4 v12, 0x0

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v13, v11, v12

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 64
    .local v7, "setDisplayModeMethod":Ljava/lang/reflect/Method;
    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v9, v10

    invoke-virtual {v7, v1, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    .line 65
    .local v6, "result":Z
    if-eqz v6, :cond_1

    .line 67
    iput-boolean p1, p0, Lcom/qualcomm/ar/pl/EpsonBT200Controller;->stereoEnabled:Z
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_2

    .line 84
    .end local v0    # "activity":Landroid/app/Activity;
    .end local v1    # "display":Landroid/view/Display;
    .end local v6    # "result":Z
    .end local v7    # "setDisplayModeMethod":Ljava/lang/reflect/Method;
    .end local v8    # "wm":Landroid/view/WindowManager;
    :cond_1
    :goto_0
    return v6

    .line 71
    :catch_0
    move-exception v5

    .line 74
    .local v5, "nsme":Ljava/lang/NoSuchMethodException;
    const/4 v6, 0x0

    goto :goto_0

    .line 76
    .end local v5    # "nsme":Ljava/lang/NoSuchMethodException;
    :catch_1
    move-exception v2

    .line 79
    .local v2, "iae":Ljava/lang/IllegalAccessException;
    const/4 v6, 0x0

    goto :goto_0

    .line 81
    .end local v2    # "iae":Ljava/lang/IllegalAccessException;
    :catch_2
    move-exception v3

    .line 84
    .local v3, "ite":Ljava/lang/reflect/InvocationTargetException;
    const/4 v6, 0x0

    goto :goto_0
.end method

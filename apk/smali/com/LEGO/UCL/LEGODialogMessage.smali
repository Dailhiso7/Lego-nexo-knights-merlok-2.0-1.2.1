.class public Lcom/LEGO/UCL/LEGODialogMessage;
.super Ljava/lang/Object;
.source "LEGODialogMessage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;
    }
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$com$LEGO$UCL$LEGO_WINDOW_TYPE:[I


# instance fields
.field protected callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

.field protected dialog:Landroid/app/Dialog;

.field protected dialogType:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

.field protected dismissListener:Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;

.field protected handler:Ljava/lang/Object;

.field protected height:F

.field protected left:F

.field protected parent:Landroid/app/Activity;

.field protected top:F

.field protected width:F


# direct methods
.method static synthetic $SWITCH_TABLE$com$LEGO$UCL$LEGO_WINDOW_TYPE()[I
    .locals 3

    .prologue
    .line 21
    sget-object v0, Lcom/LEGO/UCL/LEGODialogMessage;->$SWITCH_TABLE$com$LEGO$UCL$LEGO_WINDOW_TYPE:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->values()[Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->GENERIC:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    invoke-virtual {v1}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_3

    :goto_1
    :try_start_1
    sget-object v1, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->LOG_IN:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    invoke-virtual {v1}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_2

    :goto_2
    :try_start_2
    sget-object v1, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->REGISTER:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    invoke-virtual {v1}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_1

    :goto_3
    :try_start_3
    sget-object v1, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->TYPES:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    invoke-virtual {v1}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_0

    :goto_4
    sput-object v0, Lcom/LEGO/UCL/LEGODialogMessage;->$SWITCH_TABLE$com$LEGO$UCL$LEGO_WINDOW_TYPE:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_4

    :catch_1
    move-exception v1

    goto :goto_3

    :catch_2
    move-exception v1

    goto :goto_2

    :catch_3
    move-exception v1

    goto :goto_1
.end method

.method public constructor <init>(Lcom/LEGO/UCL/LEGOIDCommLayer;Landroid/app/Activity;Lcom/LEGO/UCL/LEGOIDEventHandler;FFFFLcom/LEGO/UCL/LEGO_WINDOW_TYPE;)V
    .locals 0
    .param p1, "comm"    # Lcom/LEGO/UCL/LEGOIDCommLayer;
    .param p2, "parent"    # Landroid/app/Activity;
    .param p3, "callbackHandler"    # Lcom/LEGO/UCL/LEGOIDEventHandler;
    .param p4, "top"    # F
    .param p5, "left"    # F
    .param p6, "width"    # F
    .param p7, "height"    # F
    .param p8, "windowType"    # Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    .prologue
    .line 48
    invoke-direct {p0, p1, p2, p3, p8}, Lcom/LEGO/UCL/LEGODialogMessage;-><init>(Lcom/LEGO/UCL/LEGOIDCommLayer;Landroid/app/Activity;Lcom/LEGO/UCL/LEGOIDEventHandler;Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;)V

    .line 50
    invoke-virtual {p0, p4, p5, p6, p7}, Lcom/LEGO/UCL/LEGODialogMessage;->SetUpLocation(FFFF)V

    .line 51
    return-void
.end method

.method public constructor <init>(Lcom/LEGO/UCL/LEGOIDCommLayer;Landroid/app/Activity;Lcom/LEGO/UCL/LEGOIDEventHandler;Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;)V
    .locals 1
    .param p1, "comm"    # Lcom/LEGO/UCL/LEGOIDCommLayer;
    .param p2, "parent"    # Landroid/app/Activity;
    .param p3, "callbackHandler"    # Lcom/LEGO/UCL/LEGOIDEventHandler;
    .param p4, "windowType"    # Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;

    invoke-direct {v0, p0, p1}, Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;-><init>(Lcom/LEGO/UCL/LEGODialogMessage;Lcom/LEGO/UCL/LEGOIDCommLayer;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dismissListener:Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;

    .line 40
    iput-object p2, p0, Lcom/LEGO/UCL/LEGODialogMessage;->parent:Landroid/app/Activity;

    .line 41
    iput-object p3, p0, Lcom/LEGO/UCL/LEGODialogMessage;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    .line 42
    iput-object p4, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialogType:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    .line 43
    return-void
.end method

.method private LaunchHandler(Landroid/view/ViewGroup;)V
    .locals 3
    .param p1, "vg"    # Landroid/view/ViewGroup;

    .prologue
    .line 155
    invoke-static {}, Lcom/LEGO/UCL/LEGODialogMessage;->$SWITCH_TABLE$com$LEGO$UCL$LEGO_WINDOW_TYPE()[I

    move-result-object v0

    iget-object v1, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialogType:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    invoke-virtual {v1}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 170
    :goto_0
    return-void

    .line 157
    :pswitch_0
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGODialogMessage;->parent:Landroid/app/Activity;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGODialogMessage;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    invoke-direct {v0, p1, v1, v2}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;-><init>(Landroid/view/ViewGroup;Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdLogin;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->handler:Ljava/lang/Object;

    .line 158
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->handler:Ljava/lang/Object;

    check-cast v0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->StartLoginProcedure()V

    goto :goto_0

    .line 162
    :pswitch_1
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGODialogMessage;->parent:Landroid/app/Activity;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGODialogMessage;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    invoke-direct {v0, p1, v1, v2}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;-><init>(Landroid/view/ViewGroup;Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdRegister;)V

    iput-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->handler:Ljava/lang/Object;

    .line 163
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->handler:Ljava/lang/Object;

    check-cast v0, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdRegisterHandler;->executeRequest()V

    goto :goto_0

    .line 155
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method protected BuildWindow()Landroid/view/ViewGroup;
    .locals 10

    .prologue
    const/4 v9, 0x1

    .line 119
    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5}, Landroid/graphics/Point;-><init>()V

    .line 120
    .local v5, "screenSize":Landroid/graphics/Point;
    iget-object v6, p0, Lcom/LEGO/UCL/LEGODialogMessage;->parent:Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v6

    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 121
    new-instance v6, Landroid/app/Dialog;

    iget-object v7, p0, Lcom/LEGO/UCL/LEGODialogMessage;->parent:Landroid/app/Activity;

    const v8, 0x1030059

    invoke-direct {v6, v7, v8}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v6, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    .line 123
    iget-object v6, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    invoke-virtual {v6, v9}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 124
    iget-object v6, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    iget-object v7, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dismissListener:Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;

    invoke-virtual {v6, v7}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 125
    iget-object v6, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 127
    iget v6, v5, Landroid/graphics/Point;->x:I

    int-to-float v6, v6

    iget v7, p0, Lcom/LEGO/UCL/LEGODialogMessage;->width:F

    mul-float/2addr v6, v7

    float-to-int v4, v6

    .line 128
    .local v4, "relativeWidth":I
    iget v6, v5, Landroid/graphics/Point;->y:I

    int-to-float v6, v6

    iget v7, p0, Lcom/LEGO/UCL/LEGODialogMessage;->height:F

    mul-float/2addr v6, v7

    float-to-int v3, v6

    .line 130
    .local v3, "relativeHeight":I
    iget-object v6, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    invoke-virtual {v6}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 132
    .local v2, "params":Landroid/view/WindowManager$LayoutParams;
    const/16 v6, 0x33

    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 133
    iget v6, v5, Landroid/graphics/Point;->x:I

    int-to-float v6, v6

    iget v7, p0, Lcom/LEGO/UCL/LEGODialogMessage;->left:F

    mul-float/2addr v6, v7

    float-to-int v6, v6

    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 134
    iget v6, v5, Landroid/graphics/Point;->y:I

    int-to-float v6, v6

    iget v7, p0, Lcom/LEGO/UCL/LEGODialogMessage;->top:F

    mul-float/2addr v6, v7

    float-to-int v6, v6

    iput v6, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 138
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/LEGO/UCL/LEGODialogMessage;->parent:Landroid/app/Activity;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 139
    .local v1, "mainDialogLayout":Landroid/widget/LinearLayout;
    const/16 v6, 0x104

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setSystemUiVisibility(I)V

    .line 140
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 141
    new-instance v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v6, v4, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    iget-object v6, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    invoke-virtual {v6, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 146
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/LEGO/UCL/LEGODialogMessage;->parent:Landroid/app/Activity;

    invoke-direct {v0, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 147
    .local v0, "frameLayout":Landroid/widget/FrameLayout;
    new-instance v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v6, v4, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    return-object v0
.end method

.method public CancelHTTPRequest()V
    .locals 2

    .prologue
    .line 98
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->handler:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 100
    invoke-static {}, Lcom/LEGO/UCL/LEGODialogMessage;->$SWITCH_TABLE$com$LEGO$UCL$LEGO_WINDOW_TYPE()[I

    move-result-object v0

    iget-object v1, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialogType:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    invoke-virtual {v1}, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 115
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 102
    :pswitch_1
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->handler:Ljava/lang/Object;

    check-cast v0, Lcom/lego/android/api/legoid/LegoIdLogInHandler;

    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdLogInHandler;->cancelRequest()V

    goto :goto_0

    .line 100
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public ChangeCallbackHandler(Lcom/LEGO/UCL/LEGOIDEventHandler;)V
    .locals 0
    .param p1, "callbackHandler"    # Lcom/LEGO/UCL/LEGOIDEventHandler;

    .prologue
    .line 72
    iput-object p1, p0, Lcom/LEGO/UCL/LEGODialogMessage;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    .line 73
    return-void
.end method

.method public Close()V
    .locals 1

    .prologue
    .line 63
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 66
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    .line 68
    :cond_0
    return-void
.end method

.method public OnRotationDetected()V
    .locals 1

    .prologue
    .line 88
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    .line 90
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->parent:Landroid/app/Activity;

    invoke-virtual {v0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 94
    :cond_1
    return-void
.end method

.method public RemoveListener()V
    .locals 2

    .prologue
    .line 77
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 78
    return-void
.end method

.method public SetUpLocation(FFFF)V
    .locals 0
    .param p1, "top"    # F
    .param p2, "left"    # F
    .param p3, "width"    # F
    .param p4, "height"    # F

    .prologue
    .line 55
    iput p3, p0, Lcom/LEGO/UCL/LEGODialogMessage;->width:F

    .line 56
    iput p4, p0, Lcom/LEGO/UCL/LEGODialogMessage;->height:F

    .line 57
    iput p1, p0, Lcom/LEGO/UCL/LEGODialogMessage;->top:F

    .line 58
    iput p2, p0, Lcom/LEGO/UCL/LEGODialogMessage;->left:F

    .line 59
    return-void
.end method

.method public run()V
    .locals 1

    .prologue
    .line 82
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGODialogMessage;->BuildWindow()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/LEGO/UCL/LEGODialogMessage;->LaunchHandler(Landroid/view/ViewGroup;)V

    .line 83
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 84
    return-void
.end method

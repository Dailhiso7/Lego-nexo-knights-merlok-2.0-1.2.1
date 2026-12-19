.class public Lcom/LEGO/UCL/LEGOGenericDialogMessage;
.super Lcom/LEGO/UCL/LEGODialogMessage;
.source "LEGOGenericDialogMessage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private buttonHeight:F

.field private buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

.field private buttonLeft:F

.field private buttonText:Ljava/lang/String;

.field private buttonTexture:Landroid/graphics/drawable/Drawable;

.field private buttonTop:F

.field private buttonWidth:F

.field private theRandomButton:Landroid/widget/Button;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/LEGO/UCL/LEGOIDCommLayer;Landroid/app/Activity;Lcom/LEGO/UCL/LEGOIDEventHandler;FFFFLjava/lang/String;FFFF[BLjava/lang/String;)V
    .locals 11
    .param p1, "comm"    # Lcom/LEGO/UCL/LEGOIDCommLayer;
    .param p2, "parent"    # Landroid/app/Activity;
    .param p3, "callbackHandler"    # Lcom/LEGO/UCL/LEGOIDEventHandler;
    .param p4, "top"    # F
    .param p5, "left"    # F
    .param p6, "width"    # F
    .param p7, "height"    # F
    .param p8, "url"    # Ljava/lang/String;
    .param p9, "buttonWidth"    # F
    .param p10, "buttonHeight"    # F
    .param p11, "buttonLeft"    # F
    .param p12, "buttonTop"    # F
    .param p13, "imageData"    # [B
    .param p14, "buttonText"    # Ljava/lang/String;

    .prologue
    .line 29
    sget-object v9, Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;->GENERIC:Lcom/LEGO/UCL/LEGO_WINDOW_TYPE;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v1 .. v9}, Lcom/LEGO/UCL/LEGODialogMessage;-><init>(Lcom/LEGO/UCL/LEGOIDCommLayer;Landroid/app/Activity;Lcom/LEGO/UCL/LEGOIDEventHandler;FFFFLcom/LEGO/UCL/LEGO_WINDOW_TYPE;)V

    .line 31
    move-object/from16 v0, p14

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonText:Ljava/lang/String;

    .line 32
    move-object/from16 v0, p8

    iput-object v0, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->url:Ljava/lang/String;

    .line 33
    move/from16 v0, p10

    iput v0, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonHeight:F

    .line 34
    move/from16 v0, p9

    iput v0, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonWidth:F

    .line 35
    move/from16 v0, p11

    iput v0, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonLeft:F

    .line 36
    move/from16 v0, p12

    iput v0, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonTop:F

    .line 38
    if-eqz p13, :cond_0

    .line 40
    new-instance v10, Ljava/io/ByteArrayInputStream;

    move-object/from16 v0, p13

    invoke-direct {v10, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 41
    .local v10, "stream":Ljava/io/ByteArrayInputStream;
    const-string v1, "genericViewButton"

    invoke-static {v10, v1}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonTexture:Landroid/graphics/drawable/Drawable;

    .line 43
    .end local v10    # "stream":Ljava/io/ByteArrayInputStream;
    :cond_0
    return-void
.end method

.method private BuildButton()V
    .locals 5

    .prologue
    .line 65
    new-instance v1, Landroid/widget/Button;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->parent:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->theRandomButton:Landroid/widget/Button;

    .line 66
    iget-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonTexture:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_0

    .line 68
    iget-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->theRandomButton:Landroid/widget/Button;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonTexture:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 71
    :cond_0
    iget-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonText:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 73
    iget-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->theRandomButton:Landroid/widget/Button;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonText:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 76
    :cond_1
    iget-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->theRandomButton:Landroid/widget/Button;

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 79
    .local v0, "screenSize":Landroid/graphics/Point;
    iget-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->parent:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 81
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v2, v0, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget v3, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonWidth:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iget v3, v0, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    iget v4, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonHeight:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    .line 82
    iget-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x33

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 84
    iget-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->theRandomButton:Landroid/widget/Button;

    iget v2, v0, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget v3, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonLeft:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setX(F)V

    .line 85
    iget-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->theRandomButton:Landroid/widget/Button;

    iget v2, v0, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    iget v3, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonTop:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setY(F)V

    .line 86
    return-void
.end method

.method private LaunchHandler(Landroid/view/ViewGroup;)V
    .locals 7
    .param p1, "vg"    # Landroid/view/ViewGroup;

    .prologue
    .line 59
    new-instance v0, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;

    iget-object v2, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->parent:Landroid/app/Activity;

    iget-object v3, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->callbackHandler:Lcom/LEGO/UCL/LEGOIDEventHandler;

    iget-object v4, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->url:Ljava/lang/String;

    iget-object v5, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->theRandomButton:Landroid/widget/Button;

    iget-object v6, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->buttonLayoutParams:Landroid/widget/FrameLayout$LayoutParams;

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;-><init>(Landroid/view/ViewGroup;Landroid/content/Context;Lcom/lego/android/api/legoid/Interfaces/ILegoIdGenericWebviewHandler;Ljava/lang/String;Landroid/widget/Button;Landroid/widget/FrameLayout$LayoutParams;)V

    .line 60
    .local v0, "handler":Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;
    invoke-virtual {v0}, Lcom/lego/android/api/legoid/LegoIdGenericWebviewHandler;->executeRequest()V

    .line 61
    return-void
.end method


# virtual methods
.method public CancelHTTPRequest()V
    .locals 0

    .prologue
    .line 55
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 89
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->dismissListener:Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;

    iget-object v1, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0, v1}, Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;->onDismiss(Landroid/content/DialogInterface;)V

    .line 90
    return-void
.end method

.method public run()V
    .locals 1

    .prologue
    .line 47
    invoke-direct {p0}, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->BuildButton()V

    .line 48
    invoke-virtual {p0}, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->BuildWindow()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->LaunchHandler(Landroid/view/ViewGroup;)V

    .line 49
    iget-object v0, p0, Lcom/LEGO/UCL/LEGOGenericDialogMessage;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 50
    return-void
.end method

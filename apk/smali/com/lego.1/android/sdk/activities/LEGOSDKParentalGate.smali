.class public Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;
.super Landroid/app/Activity;
.source "LEGOSDKParentalGate.java"


# instance fields
.field private correctAnswer:Ljava/lang/String;

.field private lblCalc:Landroid/widget/TextView;

.field private txtAnswer:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;

    .prologue
    .line 23
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->correctAnswer:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;)Landroid/widget/EditText;
    .locals 1
    .param p0, "x0"    # Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;

    .prologue
    .line 23
    iget-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->txtAnswer:Landroid/widget/EditText;

    return-object v0
.end method

.method private buttonActionDoneCalc()Landroid/view/View$OnClickListener;
    .locals 1

    .prologue
    .line 68
    new-instance v0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate$1;

    invoke-direct {v0, p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate$1;-><init>(Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;)V

    return-object v0
.end method

.method private setupCalculation()V
    .locals 8

    .prologue
    const/16 v7, 0x9

    .line 86
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    .line 88
    .local v1, "random":Ljava/util/Random;
    const/4 v6, 0x2

    invoke-virtual {v1, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    if-nez v6, :cond_0

    const-string v4, "x"

    .line 90
    .local v4, "randomSign":Ljava/lang/String;
    :goto_0
    const-string v6, "x"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 91
    invoke-virtual {v1, v7}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    add-int/lit8 v2, v6, 0x2

    .line 92
    .local v2, "randomNumberWithOneDigits":I
    const/16 v6, 0xa

    invoke-virtual {v1, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    add-int/lit8 v3, v6, 0x1

    .line 93
    .local v3, "randomNumberWithTwoDigits":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    mul-int v7, v3, v2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->correctAnswer:Ljava/lang/String;

    .line 107
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 108
    .local v0, "calcString":Ljava/lang/String;
    iget-object v6, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->lblCalc:Landroid/widget/TextView;

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    return-void

    .line 88
    .end local v0    # "calcString":Ljava/lang/String;
    .end local v2    # "randomNumberWithOneDigits":I
    .end local v3    # "randomNumberWithTwoDigits":I
    .end local v4    # "randomSign":Ljava/lang/String;
    :cond_0
    const-string v4, "/"

    goto :goto_0

    .line 95
    .restart local v4    # "randomSign":Ljava/lang/String;
    :cond_1
    invoke-virtual {v1, v7}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    add-int/lit8 v2, v6, 0x2

    .line 96
    .restart local v2    # "randomNumberWithOneDigits":I
    mul-int/lit8 v6, v2, 0xa

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v1, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    add-int/lit8 v3, v6, 0x1

    .line 98
    .restart local v3    # "randomNumberWithTwoDigits":I
    rem-int v5, v3, v2

    .line 100
    .local v5, "result":I
    :goto_2
    if-eqz v5, :cond_2

    .line 101
    mul-int/lit8 v6, v2, 0xa

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v1, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    add-int/lit8 v3, v6, 0x1

    .line 102
    rem-int v5, v3, v2

    goto :goto_2

    .line 104
    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    div-int v7, v3, v2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->correctAnswer:Ljava/lang/String;

    goto :goto_1
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 15
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 31
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 34
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const-string v12, "activity_legosdkparental_gate"

    const-string v13, "layout"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v12, v13, v14}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 35
    .local v5, "resourceId":I
    invoke-virtual {p0, v5}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->setContentView(I)V

    .line 37
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    .line 39
    .local v0, "actionBar":Landroid/app/ActionBar;
    if-eqz v0, :cond_0

    .line 40
    const-string v11, "LEGO\u00ae"

    invoke-virtual {v0, v11}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 43
    :cond_0
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const-string v12, "lblCalculationString"

    const-string v13, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v12, v13, v14}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 44
    .local v8, "resourceIdCalcString":I
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const-string v12, "txtanswerInput"

    const-string v13, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v12, v13, v14}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 45
    .local v6, "resourceIdAnswerInput":I
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const-string v12, "btnCalcDone"

    const-string v13, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v12, v13, v14}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 46
    .local v7, "resourceIdCalcDone":I
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const-string v12, "imageView"

    const-string v13, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v12, v13, v14}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 48
    .local v10, "resourceIdImgView":I
    invoke-virtual {p0, v8}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->lblCalc:Landroid/widget/TextView;

    .line 49
    invoke-virtual {p0, v6}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/EditText;

    iput-object v11, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->txtAnswer:Landroid/widget/EditText;

    .line 50
    invoke-virtual {p0, v7}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 51
    .local v1, "btnDoneCalc":Landroid/widget/Button;
    invoke-virtual {p0, v10}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 53
    .local v4, "imageView":Landroid/widget/ImageView;
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const-string v12, "parentalgate_image"

    const-string v13, "string"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v12, v13, v14}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    .line 54
    .local v9, "resourceIdIMG":I
    invoke-virtual {p0, v9}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    invoke-static {v11, v12}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    .line 55
    .local v3, "decodedString":[B
    const/4 v11, 0x0

    array-length v12, v3

    invoke-static {v3, v11, v12}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 57
    .local v2, "decodedByte":Landroid/graphics/Bitmap;
    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 59
    iget-object v11, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->txtAnswer:Landroid/widget/EditText;

    const/4 v12, 0x3

    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setRawInputType(I)V

    .line 60
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->buttonActionDoneCalc()Landroid/view/View$OnClickListener;

    move-result-object v11

    invoke-virtual {v1, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    if-nez p1, :cond_1

    .line 63
    invoke-direct {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->setupCalculation()V

    .line 65
    :cond_1
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 6
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    .line 139
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "legosdkwebviewmenu"

    const-string v4, "menu"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 140
    .local v1, "resourceId":I
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v2

    invoke-virtual {v2, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 142
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "action_browserBack"

    const-string v4, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 143
    .local v0, "resourceID":I
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 144
    const/4 v2, 0x1

    return v2
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 127
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 128
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsParentalGate()Lcom/lego/android/sdk/legal/interfaces/IParentalGate;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/lego/android/sdk/legal/interfaces/IParentalGate;->onParentalGateCompleted(Ljava/lang/Boolean;)V

    .line 129
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsParentalGate(Lcom/lego/android/sdk/legal/interfaces/IParentalGate;)V

    .line 130
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->finish()V

    .line 132
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 6
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 150
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "action_close"

    const-string v4, "id"

    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 151
    .local v1, "resourceID":I
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    .line 152
    .local v0, "itemId":I
    if-ne v0, v1, :cond_0

    .line 153
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v2

    invoke-virtual {v2}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getObsParentalGate()Lcom/lego/android/sdk/legal/interfaces/IParentalGate;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/lego/android/sdk/legal/interfaces/IParentalGate;->onParentalGateCompleted(Ljava/lang/Boolean;)V

    .line 154
    invoke-static {}, Lcom/lego/android/sdk/core/LEGOSDKCom;->getInstance()Lcom/lego/android/sdk/core/LEGOSDKCom;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/lego/android/sdk/core/LEGOSDKCom;->setObsParentalGate(Lcom/lego/android/sdk/legal/interfaces/IParentalGate;)V

    .line 155
    invoke-virtual {p0}, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->finish()V

    .line 157
    :cond_0
    const/4 v2, 0x1

    return v2
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 114
    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    .line 115
    const-string v0, "calcResult"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->correctAnswer:Ljava/lang/String;

    .line 116
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 121
    const-string v0, "calcResult"

    iget-object v1, p0, Lcom/lego/android/sdk/activities/LEGOSDKParentalGate;->correctAnswer:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 123
    return-void
.end method

.class public Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;
.super Landroid/app/Activity;
.source "CheckUpdateAcitivty.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/content/DialogInterface$OnDismissListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "CheckUpdateAcitivty"


# instance fields
.field mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 36
    return-void
.end method

.method private buildWithSp(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/text/SpannableString;
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "content"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "color"    # I

    .prologue
    .line 91
    new-instance v1, Landroid/text/SpannableString;

    invoke-direct {v1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 92
    .local v1, "result":Landroid/text/SpannableString;
    invoke-virtual {p2, p3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    .line 93
    .local v2, "start":I
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v3

    add-int v0, v2, v3

    .line 94
    .local v0, "end":I
    if-ltz v2, :cond_0

    if-le v0, v2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v0, v3, :cond_0

    .line 95
    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v3, p4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v4, 0x21

    invoke-virtual {v1, v3, v2, v0, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 98
    :cond_0
    return-object v1
.end method

.method private doDirectDownload()V
    .locals 3

    .prologue
    .line 173
    :try_start_0
    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    invoke-static {p0, v1}, Lcom/qihoo/appstore/updatelib/UpdateManager;->doUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 179
    :cond_0
    :goto_0
    return-void

    .line 174
    :catch_0
    move-exception v0

    .line 175
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 176
    const-string v1, "CheckUpdateAcitivty"

    const-string v2, "doDirectDownload fail "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method private doPatchDownload(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 183
    :try_start_0
    const-string v1, "com.qihoo.appstore"

    invoke-static {p1, v1}, Lcom/qihoo/appstore/updatelib/Utils;->isPackageInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 184
    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lcom/qihoo/appstore/updatelib/CheckUpdateService;->startAppStoreToUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Z)V

    .line 193
    :cond_0
    :goto_0
    return-void

    .line 186
    :cond_1
    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    invoke-static {p1, v1}, Lcom/qihoo/appstore/updatelib/UpdateManager;->doPatchUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 188
    :catch_0
    move-exception v0

    .line 189
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {}, Lcom/qihoo/appstore/updatelib/UpdateManager;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 190
    const-string v1, "CheckUpdateAcitivty"

    const-string v2, "doPatchDownload fail "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method private setAlertDialogContent(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Landroid/app/AlertDialog$Builder;)V
    .locals 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "info"    # Lcom/qihoo/appstore/updatelib/AppInfo;
    .param p3, "build"    # Landroid/app/AlertDialog$Builder;

    .prologue
    .line 102
    invoke-virtual/range {p0 .. p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->getApplicationContext()Landroid/content/Context;

    move-result-object v12

    const-string v13, "com.qihoo.appstore"

    invoke-static {v12, v13}, Lcom/qihoo/appstore/updatelib/Utils;->isPackageInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    .line 103
    .local v5, "installedAppstore":Z
    move-object/from16 v0, p2

    iget-wide v12, v0, Lcom/qihoo/appstore/updatelib/AppInfo;->size:J

    move-object/from16 v0, p1

    invoke-static {v0, v12, v13}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v8

    .line 104
    .local v8, "size":Ljava/lang/String;
    move-object/from16 v0, p2

    iget-boolean v12, v0, Lcom/qihoo/appstore/updatelib/AppInfo;->enableUpdateByAppstore:Z

    if-eqz v12, :cond_4

    .line 105
    move-object/from16 v0, p2

    iget-boolean v12, v0, Lcom/qihoo/appstore/updatelib/AppInfo;->isGift:Z

    if-eqz v12, :cond_0

    if-nez v5, :cond_0

    .line 106
    const-string v12, "appstore_dialog_message_update_normal"

    const/4 v13, 0x2

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    move-object/from16 v0, p2

    iget-object v15, v0, Lcom/qihoo/appstore/updatelib/AppInfo;->updateComment:Ljava/lang/String;

    aput-object v15, v13, v14

    const/4 v14, 0x1

    aput-object v8, v13, v14

    move-object/from16 v0, p1

    invoke-static {v0, v12, v13}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 108
    .local v2, "data":Ljava/lang/String;
    const-string v12, "#32c3b7"

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2, v8, v12}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->buildWithSp(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/text/SpannableString;

    move-result-object v9

    .line 110
    .local v9, "sp":Landroid/text/SpannableString;
    const-string v12, "appstore_dialog_message_update_gift"

    move-object/from16 v0, p1

    invoke-static {v0, v12}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 111
    .local v4, "gift":Ljava/lang/String;
    const-string v12, "200"

    const-string v13, "#f35c47"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v4, v12, v13}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->buildWithSp(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Landroid/text/SpannableString;

    move-result-object v10

    .line 113
    .local v10, "spGift":Landroid/text/SpannableString;
    new-instance v6, Landroid/text/SpannableStringBuilder;

    invoke-direct {v6}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 114
    .local v6, "multiWord":Landroid/text/SpannableStringBuilder;
    invoke-virtual {v6, v9}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v12

    move-object/from16 v0, p3

    invoke-virtual {v0, v12}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 155
    .end local v4    # "gift":Ljava/lang/String;
    .end local v6    # "multiWord":Landroid/text/SpannableStringBuilder;
    .end local v9    # "sp":Landroid/text/SpannableString;
    .end local v10    # "spGift":Landroid/text/SpannableString;
    :goto_0
    return-void

    .line 115
    .end local v2    # "data":Ljava/lang/String;
    :cond_0
    move-object/from16 v0, p2

    iget-boolean v12, v0, Lcom/qihoo/appstore/updatelib/AppInfo;->isPatchUpdate:Z

    if-eqz v12, :cond_2

    .line 116
    move-object/from16 v0, p2

    iget-wide v12, v0, Lcom/qihoo/appstore/updatelib/AppInfo;->patchUpdateSize:J

    move-object/from16 v0, p1

    invoke-static {v0, v12, v13}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v7

    .line 117
    .local v7, "savedSize":Ljava/lang/String;
    const-string v12, "appstore_dialog_message_update_patch"

    const/4 v13, 0x3

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    move-object/from16 v0, p2

    iget-object v15, v0, Lcom/qihoo/appstore/updatelib/AppInfo;->updateComment:Ljava/lang/String;

    aput-object v15, v13, v14

    const/4 v14, 0x1

    aput-object v8, v13, v14

    const/4 v14, 0x2

    aput-object v7, v13, v14

    move-object/from16 v0, p1

    invoke-static {v0, v12, v13}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 122
    .restart local v2    # "data":Ljava/lang/String;
    new-instance v9, Landroid/text/SpannableString;

    invoke-direct {v9, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 123
    .restart local v9    # "sp":Landroid/text/SpannableString;
    invoke-virtual {v2, v7}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v11

    .line 124
    .local v11, "start":I
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v12

    add-int v3, v11, v12

    .line 125
    .local v3, "end":I
    if-ltz v11, :cond_1

    if-le v3, v11, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v12

    if-gt v3, v12, :cond_1

    .line 126
    new-instance v12, Landroid/text/style/ForegroundColorSpan;

    const-string v13, "#32c3b7"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    invoke-direct {v12, v13}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v13, 0x21

    invoke-virtual {v9, v12, v11, v3, v13}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 128
    move-object/from16 v0, p3

    invoke-virtual {v0, v9}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 130
    :cond_1
    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 133
    .end local v2    # "data":Ljava/lang/String;
    .end local v3    # "end":I
    .end local v7    # "savedSize":Ljava/lang/String;
    .end local v9    # "sp":Landroid/text/SpannableString;
    .end local v11    # "start":I
    :cond_2
    const-string v12, "appstore_dialog_message_update"

    const/4 v13, 0x2

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    move-object/from16 v0, p2

    iget-object v15, v0, Lcom/qihoo/appstore/updatelib/AppInfo;->updateComment:Ljava/lang/String;

    aput-object v15, v13, v14

    const/4 v14, 0x1

    aput-object v8, v13, v14

    move-object/from16 v0, p1

    invoke-static {v0, v12, v13}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 137
    .restart local v2    # "data":Ljava/lang/String;
    invoke-virtual {v2, v8}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v11

    .line 138
    .restart local v11    # "start":I
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v12

    add-int v3, v11, v12

    .line 139
    .restart local v3    # "end":I
    if-ltz v11, :cond_3

    if-le v3, v11, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v12

    if-gt v3, v12, :cond_3

    .line 140
    new-instance v9, Landroid/text/SpannableString;

    invoke-direct {v9, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 141
    .restart local v9    # "sp":Landroid/text/SpannableString;
    new-instance v12, Landroid/text/style/ForegroundColorSpan;

    const-string v13, "#32c3b7"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    invoke-direct {v12, v13}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v13, 0x21

    invoke-virtual {v9, v12, v11, v3, v13}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 143
    move-object/from16 v0, p3

    invoke-virtual {v0, v9}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto/16 :goto_0

    .line 145
    .end local v9    # "sp":Landroid/text/SpannableString;
    :cond_3
    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto/16 :goto_0

    .line 149
    .end local v2    # "data":Ljava/lang/String;
    .end local v3    # "end":I
    .end local v11    # "start":I
    :cond_4
    const-string v12, "appstore_dialog_message_update_normal"

    const/4 v13, 0x2

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    move-object/from16 v0, p2

    iget-object v15, v0, Lcom/qihoo/appstore/updatelib/AppInfo;->updateComment:Ljava/lang/String;

    aput-object v15, v13, v14

    const/4 v14, 0x1

    aput-object v8, v13, v14

    move-object/from16 v0, p1

    invoke-static {v0, v12, v13}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 153
    .restart local v2    # "data":Ljava/lang/String;
    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto/16 :goto_0
.end method

.method private setThemeWithSdkVersion()V
    .locals 3

    .prologue
    .line 57
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xe

    if-lt v1, v2, :cond_0

    .line 58
    const v1, 0x1030075

    invoke-virtual {p0, v1}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->setTheme(I)V

    .line 63
    :goto_0
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 64
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 65
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 66
    return-void

    .line 60
    .end local v0    # "lp":Landroid/view/WindowManager$LayoutParams;
    :cond_0
    const v1, 0x103000b

    invoke-virtual {p0, v1}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->setTheme(I)V

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 159
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 160
    const/4 v0, -0x2

    if-ne p2, v0, :cond_1

    .line 169
    :cond_0
    :goto_0
    return-void

    .line 162
    :cond_1
    const/4 v0, -0x3

    if-ne p2, v0, :cond_2

    .line 163
    invoke-direct {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->doDirectDownload()V

    .line 164
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    invoke-static {v0, v1}, Lcom/qihoo/appstore/updatelib/Utils;->logForUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)V

    goto :goto_0

    .line 165
    :cond_2
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 166
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->doPatchDownload(Landroid/content/Context;)V

    .line 167
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    invoke-static {v0, v1}, Lcom/qihoo/appstore/updatelib/Utils;->logForMergeUpdate(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)V

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 40
    invoke-direct {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->setThemeWithSdkVersion()V

    .line 41
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 43
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 44
    .local v0, "args":Landroid/os/Bundle;
    const-string v2, "UpdateInfo"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/qihoo/appstore/updatelib/AppInfo;

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    .line 46
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->onCreateDialog()Landroid/app/Dialog;

    move-result-object v1

    .line 47
    .local v1, "dialog":Landroid/app/Dialog;
    invoke-virtual {v1, p0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 48
    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    if-nez v2, :cond_0

    .line 49
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 54
    :goto_0
    return-void

    .line 51
    :cond_0
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 52
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    invoke-static {v2, v3}, Lcom/qihoo/appstore/updatelib/Utils;->logForUpdateDialogShow(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)V

    goto :goto_0
.end method

.method public onCreateDialog()Landroid/app/Dialog;
    .locals 12

    .prologue
    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 70
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 72
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    const-string v5, "%s\uff08%s\uff09"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    iget-object v7, v7, Lcom/qihoo/appstore/updatelib/AppInfo;->versioName:Ljava/lang/String;

    aput-object v7, v6, v10

    iget-object v7, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    iget-wide v8, v7, Lcom/qihoo/appstore/updatelib/AppInfo;->versionCode:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v6, v11

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 73
    .local v4, "title":Ljava/lang/String;
    const-string v5, "appstore_dialog_title_found_new_version"

    new-array v6, v11, [Ljava/lang/Object;

    aput-object v4, v6, v10

    invoke-static {p0, v5, v6}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 75
    iget-object v5, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    invoke-direct {p0, p0, v5, v0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->setAlertDialogContent(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;Landroid/app/AlertDialog$Builder;)V

    .line 77
    iget-object v5, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    iget-boolean v5, v5, Lcom/qihoo/appstore/updatelib/AppInfo;->enableUpdateByAppstore:Z

    if-eqz v5, :cond_0

    .line 78
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "com.qihoo.appstore"

    invoke-static {v5, v6}, Lcom/qihoo/appstore/updatelib/Utils;->isPackageInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 79
    .local v1, "installedAppstore":Z
    if-nez v1, :cond_1

    iget-object v5, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    iget-boolean v5, v5, Lcom/qihoo/appstore/updatelib/AppInfo;->isGift:Z

    if-eqz v5, :cond_1

    const-string v5, "appstore_update_gift"

    :goto_0
    invoke-static {p0, v5}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 80
    .local v2, "posiText":Ljava/lang/String;
    new-instance v3, Landroid/text/SpannableString;

    invoke-direct {v3, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 81
    .local v3, "sp":Landroid/text/SpannableString;
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    const-string v6, "#f35c47"

    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v5, v6}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x21

    invoke-virtual {v3, v5, v10, v6, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 83
    invoke-virtual {v0, v3, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 85
    .end local v1    # "installedAppstore":Z
    .end local v2    # "posiText":Ljava/lang/String;
    .end local v3    # "sp":Landroid/text/SpannableString;
    :cond_0
    const-string v5, "appstore_update"

    invoke-static {p0, v5}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, p0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 86
    const/high16 v5, 0x1040000

    invoke-virtual {v0, v5, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 87
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v5

    return-object v5

    .line 79
    .restart local v1    # "installedAppstore":Z
    :cond_1
    iget-object v5, p0, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->mInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    iget-boolean v5, v5, Lcom/qihoo/appstore/updatelib/AppInfo;->isPatchUpdate:Z

    if-eqz v5, :cond_2

    const-string v5, "appstore_update_patch"

    goto :goto_0

    :cond_2
    const-string v5, "appstore_update_speed"

    goto :goto_0
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 197
    invoke-virtual {p0}, Lcom/qihoo/appstore/updatelib/CheckUpdateAcitivty;->finish()V

    .line 198
    return-void
.end method

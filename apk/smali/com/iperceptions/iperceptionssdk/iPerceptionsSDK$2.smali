.class Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$2;
.super Landroid/webkit/WebViewClient;
.source "iPerceptionsSDK.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->showSurvey(IIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;Landroid/app/Dialog;)V
    .locals 0
    .param p1, "this$0"    # Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    .prologue
    .line 357
    iput-object p1, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$2;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    iput-object p2, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$2;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "handler"    # Landroid/webkit/SslErrorHandler;
    .param p3, "error"    # Landroid/net/http/SslError;

    .prologue
    .line 397
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 398
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 10
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    const/4 v9, 0x0

    const/4 v5, 0x1

    .line 361
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$100()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 363
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$100()Ljava/lang/String;

    move-result-object v7

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    .line 364
    const-string v6, "|"

    invoke-static {v6}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 365
    .local v3, "strArray":[Ljava/lang/String;
    array-length v6, v3

    if-lez v6, :cond_2

    .line 366
    aget-object v6, v3, v9

    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$200()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 367
    array-length v6, v3

    const/4 v7, 0x3

    if-lt v6, v7, :cond_2

    .line 368
    aget-object v6, v3, v5

    const/4 v7, 0x7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 369
    .local v2, "scheme":Ljava/lang/String;
    const/4 v6, 0x2

    aget-object v6, v3, v6

    const/4 v7, 0x4

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 371
    .local v1, "externalUrl":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 373
    .local v4, "stringBuilder":Ljava/lang/StringBuilder;
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 374
    const-string v6, "://"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    new-instance v0, Landroid/content/Intent;

    const-string v6, "android.intent.action.VIEW"

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-direct {v0, v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 379
    .local v0, "browserIntent":Landroid/content/Intent;
    iget-object v6, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$2;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    invoke-static {v6}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$300(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)Landroid/app/Activity;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 380
    iget-object v6, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$2;->this$0:Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;

    invoke-static {v6}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$300(Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;)Landroid/app/Activity;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 392
    .end local v0    # "browserIntent":Landroid/content/Intent;
    .end local v1    # "externalUrl":Ljava/lang/String;
    .end local v2    # "scheme":Ljava/lang/String;
    .end local v3    # "strArray":[Ljava/lang/String;
    .end local v4    # "stringBuilder":Ljava/lang/StringBuilder;
    :cond_0
    :goto_0
    return v5

    .line 385
    .restart local v3    # "strArray":[Ljava/lang/String;
    :cond_1
    aget-object v6, v3, v9

    invoke-static {}, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK;->access$400()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 386
    iget-object v6, p0, Lcom/iperceptions/iperceptionssdk/iPerceptionsSDK$2;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v6}, Landroid/app/Dialog;->dismiss()V

    goto :goto_0

    .line 392
    .end local v3    # "strArray":[Ljava/lang/String;
    :cond_2
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result v5

    goto :goto_0
.end method

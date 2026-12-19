.class Lcom/qihoo/appstore/updatelib/RHelper;
.super Ljava/lang/Object;
.source "RHelper.java"


# static fields
.field private static sStringCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    .line 22
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_title"

    const-string v2, "360\u624b\u673a\u52a9\u624b"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_notification_title_found_new_version"

    const-string v2, "%1$s\u6709\u65b0\u7248\u672c\u4e86"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_notification_message_found_new_version_speed"

    const-string v2, "V%1$s\uff0c\u5927\u5c0f\uff1a%2$s"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_notification_message_found_new_version_patch"

    const-string v2, "V%1$s\uff0c\u53ef\u7701\u6d41\u91cf%2$s"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_notification_title_apk_download_ok"

    const-string v2, "\u66f4\u65b0\u4e0b\u8f7d\u6210\u529f"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_notification_message_apk_download_ok"

    const-string v2, "%s\u4e0b\u8f7d\u6210\u529f"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_notification_title_apk_download_fail"

    const-string v2, "\u66f4\u65b0\u4e0b\u8f7d\u5931\u8d25"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_notification_message_apk_download_fail"

    const-string v2, "%s\u4e0b\u8f7d\u5931\u8d25"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_notification_tickertext_apk_downloading"

    const-string v2, "\u6b63\u5728\u4e0b\u8f7d\u66f4\u65b0"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_notification_title_apk_downloading"

    const-string v2, "\u66f4\u65b0\u4e2d..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_notification_message_apk_downloading"

    const-string v2, "\u6b63\u5728\u4e0b\u8f7d%s"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_update_speed"

    const-string v2, "\u9ad8\u901f\u66f4\u65b0"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_update_patch"

    const-string v2, "\u7701\u6d41\u91cf\u66f4\u65b0"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_update_gift"

    const-string v2, "\u66f4\u65b0\u9886\u7ea2\u5305"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_update"

    const-string v2, "\u76f4\u63a5\u66f4\u65b0"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_dialog_title_found_new_version"

    const-string v2, "\u53d1\u73b0\u65b0\u7248\u672c %1$s"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_dialog_message_update_patch"

    const-string v2, "\u66f4\u65b0\u5185\u5bb9:\n%1$s\n\n\u66f4\u65b0\u5305\u5927\u5c0f:%2$s\n\u4f7f\u7528360\u624b\u673a\u52a9\u624b\u7701\u6d41\u91cf\u66f4\u65b0\u4ec5\u9700\u8981%3$s\n\u5efa\u8bae\u66f4\u65b0"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_dialog_message_update"

    const-string v2, "\u66f4\u65b0\u5185\u5bb9:\n%1$s\n\n\u66f4\u65b0\u5305\u5927\u5c0f:%2$s\n\u4f7f\u7528360\u624b\u673a\u52a9\u624b\u66f4\u65b0\uff0c\u4eab\u53d7\u6781\u901f\u4e0b\u8f7d\u4f53\u9a8c"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_dialog_message_update_normal"

    const-string v2, "\u66f4\u65b0\u5185\u5bb9:\n%1$s\n\n\u66f4\u65b0\u5305\u5927\u5c0f:%2$s"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    const-string v1, "appstore_dialog_message_update_gift"

    const-string v2, "\n\n\u4f7f\u7528360\u624b\u673a\u52a9\u624b\u66f4\u65b0\uff0c\u5373\u53ef\u9886\u53d6\u7ea2\u5305\uff0c\u6700\u9ad8\u53ef\u8fbe200\u5143"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "resName"    # Ljava/lang/String;

    .prologue
    .line 49
    sget-object v1, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 50
    .local v0, "value":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 51
    new-instance v1, Landroid/content/res/Resources$NotFoundException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6ca1\u6709\u627e\u5230\u5bf9\u5e94\u7684\u5b57\u7b26\u4e32\u8d44\u6e90("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")\uff0c\u8bf7\u786e\u4fdd\u5df2\u7ecf\u5c06res\u76ee\u5f55\u4e0b\u5bf9\u5e94\u7684.xml\u6587\u4ef6\u62f7\u8d1d\u5230\u4f60\u7684\u5de5\u7a0b\u4e2d"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 53
    :cond_0
    return-object v0
.end method

.method static varargs getString(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "resName"    # Ljava/lang/String;
    .param p2, "formatArgs"    # [Ljava/lang/Object;

    .prologue
    .line 57
    sget-object v1, Lcom/qihoo/appstore/updatelib/RHelper;->sStringCache:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 58
    .local v0, "value":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 59
    new-instance v1, Landroid/content/res/Resources$NotFoundException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6ca1\u6709\u627e\u5230\u5bf9\u5e94\u7684\u5b57\u7b26\u4e32\u8d44\u6e90("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")\uff0c\u8bf7\u786e\u4fdd\u5df2\u7ecf\u5c06res\u76ee\u5f55\u4e0b\u5bf9\u5e94\u7684.xml\u6587\u4ef6\u62f7\u8d1d\u5230\u4f60\u7684\u5de5\u7a0b\u4e2d"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 61
    :cond_0
    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method static getStringResId(Landroid/content/Context;Ljava/lang/String;)I
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "resName"    # Ljava/lang/String;

    .prologue
    .line 67
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 68
    .local v6, "packageName":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".R$string"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 69
    .local v1, "RClassName":Ljava/lang/String;
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 70
    .local v0, "RClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 71
    .local v4, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v5

    .line 72
    .local v5, "modifiers":I
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {v7, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_0

    and-int/lit8 v7, v5, 0x10

    if-eqz v7, :cond_0

    and-int/lit8 v7, v5, 0x1

    if-eqz v7, :cond_0

    and-int/lit8 v7, v5, 0x8

    if-eqz v7, :cond_0

    .line 74
    invoke-virtual {v4, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v7

    return v7

    .line 76
    :cond_0
    new-instance v7, Landroid/content/res/Resources$NotFoundException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u6ca1\u6709\u627e\u5230\u5bf9\u5e94\u7684\u5b57\u7b26\u4e32\u8d44\u6e90("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")\uff0c\u8bf7\u786e\u4fdd\u5df2\u7ecf\u5c06res\u76ee\u5f55\u4e0b\u5bf9\u5e94\u7684.xml\u6587\u4ef6\u62f7\u8d1d\u5230\u4f60\u7684\u5de5\u7a0b\u4e2d"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    throw v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    .end local v0    # "RClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "RClassName":Ljava/lang/String;
    .end local v4    # "field":Ljava/lang/reflect/Field;
    .end local v5    # "modifiers":I
    .end local v6    # "packageName":Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 79
    .local v3, "e":Ljava/lang/Exception;
    new-instance v2, Landroid/content/res/Resources$NotFoundException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u6ca1\u6709\u627e\u5230\u5bf9\u5e94\u7684\u5b57\u7b26\u4e32\u8d44\u6e90("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")\uff0c\u8bf7\u786e\u4fdd\u5df2\u7ecf\u5c06res\u76ee\u5f55\u4e0b\u5bf9\u5e94\u7684.xml\u6587\u4ef6\u62f7\u8d1d\u5230\u4f60\u7684\u5de5\u7a0b\u4e2d"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v7}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    .line 81
    .local v2, "androidRuntimeException":Landroid/content/res/Resources$NotFoundException;
    invoke-virtual {v2, v3}, Landroid/content/res/Resources$NotFoundException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 82
    throw v2
.end method

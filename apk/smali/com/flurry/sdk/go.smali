.class public Lcom/flurry/sdk/go;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/flurry/sdk/iv;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/flurry/sdk/iv",
        "<",
        "Lcom/flurry/sdk/gc;",
        ">;"
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 30
    const-class v0, Lcom/flurry/sdk/go;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/flurry/sdk/go;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/String;)Lcom/flurry/sdk/gj;
    .locals 2

    .prologue
    .line 132
    sget-object v1, Lcom/flurry/sdk/gj;->a:Lcom/flurry/sdk/gj;

    .line 134
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    const-class v0, Lcom/flurry/sdk/gj;

    invoke-static {v0, p1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/flurry/sdk/gj;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 139
    :goto_0
    return-object v0

    .line 137
    :catch_0
    move-exception v0

    move-object v0, v1

    goto :goto_0

    :cond_0
    move-object v0, v1

    goto :goto_0
.end method

.method private b(Ljava/lang/String;)Lcom/flurry/sdk/gi;
    .locals 2

    .prologue
    .line 144
    sget-object v1, Lcom/flurry/sdk/gi;->f:Lcom/flurry/sdk/gi;

    .line 146
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 147
    const-class v0, Lcom/flurry/sdk/gi;

    invoke-static {v0, p1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/flurry/sdk/gi;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 150
    :goto_0
    return-object v0

    .line 149
    :catch_0
    move-exception v0

    move-object v0, v1

    goto :goto_0

    :cond_0
    move-object v0, v1

    goto :goto_0
.end method


# virtual methods
.method public a(Ljava/io/InputStream;)Lcom/flurry/sdk/gc;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 59
    if-nez p1, :cond_0

    .line 60
    const/4 v0, 0x0

    .line 127
    :goto_0
    return-object v0

    .line 63
    :cond_0
    invoke-static {p1}, Lcom/flurry/sdk/jn;->a(Ljava/io/InputStream;)[B

    move-result-object v0

    .line 64
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v0}, Ljava/lang/String;-><init>([B)V

    .line 66
    const/4 v0, 0x5

    sget-object v2, Lcom/flurry/sdk/go;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Proton response string: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v2, v4}, Lcom/flurry/sdk/ib;->a(ILjava/lang/String;Ljava/lang/String;)V

    .line 68
    new-instance v2, Lcom/flurry/sdk/gc;

    invoke-direct {v2}, Lcom/flurry/sdk/gc;-><init>()V

    .line 70
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 71
    const-string v0, "issued_at"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v2, Lcom/flurry/sdk/gc;->a:J

    .line 72
    const-string v0, "refresh_ttl"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v2, Lcom/flurry/sdk/gc;->b:J

    .line 73
    const-string v0, "expiration_ttl"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v2, Lcom/flurry/sdk/gc;->c:J

    .line 75
    const-string v0, "global_settings"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 76
    if-eqz v0, :cond_1

    .line 77
    new-instance v3, Lcom/flurry/sdk/gh;

    invoke-direct {v3}, Lcom/flurry/sdk/gh;-><init>()V

    .line 78
    const-string v5, "log_level"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/flurry/sdk/go;->b(Ljava/lang/String;)Lcom/flurry/sdk/gi;

    move-result-object v5

    iput-object v5, v3, Lcom/flurry/sdk/gh;->a:Lcom/flurry/sdk/gi;

    .line 79
    const-string v5, "analytics_enabled"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, v3, Lcom/flurry/sdk/gh;->b:Z

    .line 80
    iput-object v3, v2, Lcom/flurry/sdk/gc;->d:Lcom/flurry/sdk/gh;

    .line 83
    :cond_1
    const-string v0, "callbacks"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 84
    if-eqz v0, :cond_8

    .line 85
    new-instance v4, Lcom/flurry/sdk/ga;

    invoke-direct {v4}, Lcom/flurry/sdk/ga;-><init>()V

    .line 86
    const-string v3, "max_callbacks"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v4, Lcom/flurry/sdk/ga;->a:I

    .line 88
    const-string v3, "templates"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 89
    if-eqz v5, :cond_7

    .line 90
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 91
    :goto_1
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v1, v0, :cond_6

    .line 92
    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 93
    if-eqz v0, :cond_5

    .line 94
    new-instance v7, Lcom/flurry/sdk/fz;

    invoke-direct {v7}, Lcom/flurry/sdk/fz;-><init>()V

    .line 96
    const-string v3, "partner"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v7, Lcom/flurry/sdk/fz;->a:Ljava/lang/String;

    .line 99
    const-string v3, "events"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 100
    if-eqz v8, :cond_4

    .line 101
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 102
    const/4 v10, 0x0

    move v3, v1

    :goto_2
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v3, v1, :cond_3

    .line 103
    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 104
    if-eqz v1, :cond_2

    .line 105
    invoke-virtual {v8, v10}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 108
    :cond_3
    iput-object v9, v7, Lcom/flurry/sdk/fz;->b:Ljava/util/List;

    move v1, v3

    .line 111
    :cond_4
    const-string v3, "method"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/flurry/sdk/go;->a(Ljava/lang/String;)Lcom/flurry/sdk/gj;

    move-result-object v3

    iput-object v3, v7, Lcom/flurry/sdk/fz;->c:Lcom/flurry/sdk/gj;

    .line 112
    const-string v3, "uri_template"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v7, Lcom/flurry/sdk/fz;->d:Ljava/lang/String;

    .line 113
    const-string v3, "body_template"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v7, Lcom/flurry/sdk/fz;->e:Ljava/lang/String;

    .line 114
    const-string v3, "max_redirects"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v7, Lcom/flurry/sdk/fz;->f:I

    .line 115
    const-string v3, "connect_timeout"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v7, Lcom/flurry/sdk/fz;->g:I

    .line 116
    const-string v3, "request_timeout"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v7, Lcom/flurry/sdk/fz;->h:I

    .line 117
    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    move v0, v1

    .line 91
    add-int/lit8 v1, v0, 0x1

    goto :goto_1

    .line 120
    :cond_6
    iput-object v6, v4, Lcom/flurry/sdk/ga;->b:Ljava/util/List;

    .line 122
    :cond_7
    iput-object v4, v2, Lcom/flurry/sdk/gc;->e:Lcom/flurry/sdk/ga;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_8
    move-object v0, v2

    .line 127
    goto/16 :goto_0

    .line 124
    :catch_0
    move-exception v0

    .line 125
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Exception while deserialize:"

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public a(Ljava/io/OutputStream;Lcom/flurry/sdk/gc;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 53
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Serialize not supported for response"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic a(Ljava/io/OutputStream;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 29
    check-cast p2, Lcom/flurry/sdk/gc;

    invoke-virtual {p0, p1, p2}, Lcom/flurry/sdk/go;->a(Ljava/io/OutputStream;Lcom/flurry/sdk/gc;)V

    return-void
.end method

.method public synthetic b(Ljava/io/InputStream;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 29
    invoke-virtual {p0, p1}, Lcom/flurry/sdk/go;->a(Ljava/io/InputStream;)Lcom/flurry/sdk/gc;

    move-result-object v0

    return-object v0
.end method

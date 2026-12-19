.class public final Lcrittercism/android/eo;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcrittercism/android/eo$a;
    }
.end annotation


# instance fields
.field public final a:I

.field public b:Lcrittercism/android/fb;

.field public c:Lcrittercism/android/ej;

.field public d:Lcrittercism/android/el;

.field public e:Lcrittercism/android/fc;

.field public f:Lcrittercism/android/ex;

.field private g:Lcrittercism/android/eq;


# direct methods
.method public constructor <init>(ILcrittercism/android/fb;Lcrittercism/android/ej;)V
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    if-nez p2, :cond_0

    .line 84
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "unprocessedInsns == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 91
    :cond_0
    iput p1, p0, Lcrittercism/android/eo;->a:I

    .line 92
    iput-object p2, p0, Lcrittercism/android/eo;->b:Lcrittercism/android/fb;

    .line 93
    iput-object p3, p0, Lcrittercism/android/eo;->c:Lcrittercism/android/ej;

    .line 94
    iput-object v0, p0, Lcrittercism/android/eo;->d:Lcrittercism/android/el;

    .line 95
    iput-object v0, p0, Lcrittercism/android/eo;->e:Lcrittercism/android/fc;

    .line 96
    iput-object v0, p0, Lcrittercism/android/eo;->f:Lcrittercism/android/ex;

    .line 97
    iput-object v0, p0, Lcrittercism/android/eo;->g:Lcrittercism/android/eq;

    .line 98
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 104
    iget-object v0, p0, Lcrittercism/android/eo;->g:Lcrittercism/android/eq;

    if-eqz v0, :cond_0

    .line 116
    :goto_0
    return-void

    .line 108
    :cond_0
    iget-object v0, p0, Lcrittercism/android/eo;->b:Lcrittercism/android/fb;

    .line 1354
    iget v1, v0, Lcrittercism/android/fb;->e:I

    if-ltz v1, :cond_1

    .line 1355
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "already processed"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1358
    :cond_1
    invoke-virtual {v0}, Lcrittercism/android/fb;->a()[Lcrittercism/android/er;

    move-result-object v1

    .line 1359
    invoke-virtual {v0, v1}, Lcrittercism/android/fb;->a([Lcrittercism/android/er;)V

    .line 1360
    invoke-virtual {v0, v1}, Lcrittercism/android/fb;->b([Lcrittercism/android/er;)V

    .line 1361
    invoke-virtual {v0}, Lcrittercism/android/fb;->b()V

    .line 1363
    iget-object v1, v0, Lcrittercism/android/fb;->b:Ljava/util/ArrayList;

    iget v2, v0, Lcrittercism/android/fb;->e:I

    iget v0, v0, Lcrittercism/android/fb;->a:I

    add-int/2addr v0, v2

    invoke-static {v1, v0}, Lcrittercism/android/eq;->a(Ljava/util/ArrayList;I)Lcrittercism/android/eq;

    move-result-object v0

    .line 108
    iput-object v0, p0, Lcrittercism/android/eo;->g:Lcrittercism/android/eq;

    .line 109
    iget-object v0, p0, Lcrittercism/android/eo;->g:Lcrittercism/android/eq;

    iget v1, p0, Lcrittercism/android/eo;->a:I

    invoke-static {v0, v1}, Lcrittercism/android/fc;->a(Lcrittercism/android/eq;I)Lcrittercism/android/fc;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/eo;->e:Lcrittercism/android/fc;

    .line 110
    iget-object v0, p0, Lcrittercism/android/eo;->g:Lcrittercism/android/eq;

    invoke-static {v0}, Lcrittercism/android/ex;->a(Lcrittercism/android/eq;)Lcrittercism/android/ex;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/eo;->f:Lcrittercism/android/ex;

    .line 111
    iget-object v0, p0, Lcrittercism/android/eo;->c:Lcrittercism/android/ej;

    invoke-interface {v0}, Lcrittercism/android/ej;->a()Lcrittercism/android/el;

    move-result-object v0

    iput-object v0, p0, Lcrittercism/android/eo;->d:Lcrittercism/android/el;

    .line 114
    iput-object v3, p0, Lcrittercism/android/eo;->b:Lcrittercism/android/fb;

    .line 115
    iput-object v3, p0, Lcrittercism/android/eo;->c:Lcrittercism/android/ej;

    goto :goto_0
.end method

.method public final b()Lcrittercism/android/eq;
    .locals 1

    .prologue
    .line 185
    invoke-virtual {p0}, Lcrittercism/android/eo;->a()V

    .line 186
    iget-object v0, p0, Lcrittercism/android/eo;->g:Lcrittercism/android/eq;

    return-object v0
.end method

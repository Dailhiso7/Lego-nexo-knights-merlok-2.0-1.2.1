.class public final Lcrittercism/android/iz;
.super Ljava/lang/Object;

# interfaces
.implements Lcrittercism/android/kj;
.implements Lcrittercism/android/lc;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcrittercism/android/iz$a;
    }
.end annotation


# static fields
.field private static final d:Ljava/util/HashMap;

.field private static final e:Lcrittercism/android/iz$a;


# instance fields
.field public final a:I

.field public final b:Lcrittercism/android/kj;

.field public final c:Lcrittercism/android/iv;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 37
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x3e8

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lcrittercism/android/iz;->d:Ljava/util/HashMap;

    .line 41
    new-instance v0, Lcrittercism/android/iz$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcrittercism/android/iz$a;-><init>(B)V

    sput-object v0, Lcrittercism/android/iz;->e:Lcrittercism/android/iz$a;

    return-void
.end method

.method private constructor <init>(ILcrittercism/android/kj;Lcrittercism/android/iv;)V
    .locals 2

    .prologue
    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    if-gez p1, :cond_0

    .line 153
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "reg < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 156
    :cond_0
    if-nez p2, :cond_1

    .line 157
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "type == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 160
    :cond_1
    iput p1, p0, Lcrittercism/android/iz;->a:I

    .line 161
    iput-object p2, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    .line 162
    iput-object p3, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    .line 163
    return-void
.end method

.method private synthetic constructor <init>(ILcrittercism/android/kj;Lcrittercism/android/iv;B)V
    .locals 0

    .prologue
    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcrittercism/android/iz;-><init>(ILcrittercism/android/kj;Lcrittercism/android/iv;)V

    return-void
.end method

.method public static a(ILcrittercism/android/kj;)Lcrittercism/android/iz;
    .locals 1

    .prologue
    .line 91
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcrittercism/android/iz;->c(ILcrittercism/android/kj;Lcrittercism/android/iv;)Lcrittercism/android/iz;

    move-result-object v0

    return-object v0
.end method

.method public static a(ILcrittercism/android/kj;Lcrittercism/android/iv;)Lcrittercism/android/iz;
    .locals 1

    .prologue
    .line 129
    invoke-static {p0, p1, p2}, Lcrittercism/android/iz;->c(ILcrittercism/android/kj;Lcrittercism/android/iv;)Lcrittercism/android/iz;

    move-result-object v0

    return-object v0
.end method

.method private a(Z)Ljava/lang/String;
    .locals 3

    .prologue
    .line 570
    new-instance v1, Ljava/lang/StringBuffer;

    const/16 v0, 0x28

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 572
    invoke-virtual {p0}, Lcrittercism/android/iz;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 573
    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 575
    iget-object v0, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    if-eqz v0, :cond_0

    .line 576
    iget-object v0, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    invoke-virtual {v0}, Lcrittercism/android/iv;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 579
    :cond_0
    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v0}, Lcrittercism/android/kj;->b()Lcrittercism/android/ki;

    move-result-object v0

    .line 580
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 582
    iget-object v2, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    if-eq v0, v2, :cond_1

    .line 583
    const-string v0, "="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 584
    if-eqz p1, :cond_2

    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    instance-of v0, v0, Lcrittercism/android/kd;

    if-eqz v0, :cond_2

    .line 585
    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    check-cast v0, Lcrittercism/android/kd;

    invoke-virtual {v0}, Lcrittercism/android/kd;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 593
    :cond_1
    :goto_0
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 586
    :cond_2
    if-eqz p1, :cond_3

    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    instance-of v0, v0, Lcrittercism/android/ji;

    if-eqz v0, :cond_3

    .line 587
    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v0}, Lcrittercism/android/kj;->a_()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 589
    :cond_3
    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    goto :goto_0
.end method

.method static synthetic a(Lcrittercism/android/iz;ILcrittercism/android/kj;Lcrittercism/android/iv;)Z
    .locals 1

    .prologue
    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcrittercism/android/iz;->d(ILcrittercism/android/kj;Lcrittercism/android/iv;)Z

    move-result v0

    return v0
.end method

.method static synthetic b(ILcrittercism/android/kj;Lcrittercism/android/iv;)I
    .locals 1

    .prologue
    .line 31
    invoke-static {p0, p1, p2}, Lcrittercism/android/iz;->e(ILcrittercism/android/kj;Lcrittercism/android/iv;)I

    move-result v0

    return v0
.end method

.method private static c(ILcrittercism/android/kj;Lcrittercism/android/iv;)Lcrittercism/android/iz;
    .locals 6

    .prologue
    .line 66
    sget-object v1, Lcrittercism/android/iz;->d:Ljava/util/HashMap;

    monitor-enter v1

    .line 67
    :try_start_0
    sget-object v0, Lcrittercism/android/iz;->e:Lcrittercism/android/iz$a;

    .line 1625
    iput p0, v0, Lcrittercism/android/iz$a;->a:I

    .line 1626
    iput-object p1, v0, Lcrittercism/android/iz$a;->b:Lcrittercism/android/kj;

    .line 1627
    iput-object p2, v0, Lcrittercism/android/iz$a;->c:Lcrittercism/android/iv;

    .line 68
    sget-object v0, Lcrittercism/android/iz;->d:Ljava/util/HashMap;

    sget-object v2, Lcrittercism/android/iz;->e:Lcrittercism/android/iz$a;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcrittercism/android/iz;

    .line 70
    if-eqz v0, :cond_0

    .line 71
    monitor-exit v1

    .line 76
    :goto_0
    return-object v0

    .line 74
    :cond_0
    sget-object v2, Lcrittercism/android/iz;->e:Lcrittercism/android/iz$a;

    .line 1637
    new-instance v0, Lcrittercism/android/iz;

    iget v3, v2, Lcrittercism/android/iz$a;->a:I

    iget-object v4, v2, Lcrittercism/android/iz$a;->b:Lcrittercism/android/kj;

    iget-object v2, v2, Lcrittercism/android/iz$a;->c:Lcrittercism/android/iv;

    const/4 v5, 0x0

    invoke-direct {v0, v3, v4, v2, v5}, Lcrittercism/android/iz;-><init>(ILcrittercism/android/kj;Lcrittercism/android/iv;B)V

    .line 75
    sget-object v2, Lcrittercism/android/iz;->d:Ljava/util/HashMap;

    invoke-virtual {v2, v0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    monitor-exit v1

    goto :goto_0

    .line 77
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private d(ILcrittercism/android/kj;Lcrittercism/android/iv;)Z
    .locals 1

    .prologue
    .line 228
    iget v0, p0, Lcrittercism/android/iz;->a:I

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    if-eq v0, p3, :cond_0

    iget-object v0, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    invoke-virtual {v0, p3}, Lcrittercism/android/iv;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static e(ILcrittercism/android/kj;Lcrittercism/android/iv;)I
    .locals 2

    .prologue
    .line 279
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcrittercism/android/iv;->hashCode()I

    move-result v0

    .line 281
    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, p0

    .line 282
    return v0

    .line 279
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public final a(I)Lcrittercism/android/iz;
    .locals 2

    .prologue
    .line 483
    iget v0, p0, Lcrittercism/android/iz;->a:I

    if-ne v0, p1, :cond_0

    .line 487
    :goto_0
    return-object p0

    :cond_0
    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    iget-object v1, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    .line 6129
    invoke-static {p1, v0, v1}, Lcrittercism/android/iz;->c(ILcrittercism/android/kj;Lcrittercism/android/iv;)Lcrittercism/android/iz;

    move-result-object p0

    goto :goto_0
.end method

.method public final a(Lcrittercism/android/iz;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 191
    invoke-virtual {p0, p1}, Lcrittercism/android/iz;->b(Lcrittercism/android/iz;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 195
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcrittercism/android/iz;->a:I

    iget v2, p1, Lcrittercism/android/iz;->a:I

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public final a_()Ljava/lang/String;
    .locals 1

    .prologue
    .line 293
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcrittercism/android/iz;->a(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final b(I)Lcrittercism/android/iz;
    .locals 1

    .prologue
    .line 509
    if-nez p1, :cond_0

    .line 513
    :goto_0
    return-object p0

    :cond_0
    iget v0, p0, Lcrittercism/android/iz;->a:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcrittercism/android/iz;->a(I)Lcrittercism/android/iz;

    move-result-object p0

    goto :goto_0
.end method

.method public final b()Lcrittercism/android/ki;
    .locals 1

    .prologue
    .line 298
    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v0}, Lcrittercism/android/kj;->b()Lcrittercism/android/ki;

    move-result-object v0

    return-object v0
.end method

.method public final b(Lcrittercism/android/iz;)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 208
    if-nez p1, :cond_1

    .line 212
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v1}, Lcrittercism/android/kj;->b()Lcrittercism/android/ki;

    move-result-object v1

    iget-object v2, p1, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v2}, Lcrittercism/android/kj;->b()Lcrittercism/android/ki;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcrittercism/android/ki;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    iget-object v2, p1, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    if-eq v1, v2, :cond_2

    iget-object v1, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    iget-object v2, p1, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    invoke-virtual {v1, v2}, Lcrittercism/android/iv;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public final c()I
    .locals 1

    .prologue
    .line 308
    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v0}, Lcrittercism/android/kj;->c()I

    move-result v0

    return v0
.end method

.method public final c(Lcrittercism/android/iz;)I
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v0, -0x1

    .line 242
    iget v2, p0, Lcrittercism/android/iz;->a:I

    iget v3, p1, Lcrittercism/android/iz;->a:I

    if-ge v2, v3, :cond_1

    .line 260
    :cond_0
    :goto_0
    return v0

    .line 244
    :cond_1
    iget v2, p0, Lcrittercism/android/iz;->a:I

    iget v3, p1, Lcrittercism/android/iz;->a:I

    if-le v2, v3, :cond_2

    move v0, v1

    .line 245
    goto :goto_0

    .line 248
    :cond_2
    iget-object v2, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v2}, Lcrittercism/android/kj;->b()Lcrittercism/android/ki;

    move-result-object v2

    iget-object v3, p1, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v3}, Lcrittercism/android/kj;->b()Lcrittercism/android/ki;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcrittercism/android/ki;->a(Lcrittercism/android/ki;)I

    move-result v2

    .line 250
    if-eqz v2, :cond_3

    move v0, v2

    .line 251
    goto :goto_0

    .line 254
    :cond_3
    iget-object v2, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    if-nez v2, :cond_4

    .line 255
    iget-object v1, p1, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    if-nez v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 256
    :cond_4
    iget-object v0, p1, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    if-nez v0, :cond_5

    move v0, v1

    .line 257
    goto :goto_0

    .line 260
    :cond_5
    iget-object v0, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    iget-object v1, p1, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    invoke-virtual {v0, v1}, Lcrittercism/android/iv;->a(Lcrittercism/android/iv;)I

    move-result v0

    goto :goto_0
.end method

.method public final synthetic compareTo(Ljava/lang/Object;)I
    .locals 1
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 31
    check-cast p1, Lcrittercism/android/iz;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcrittercism/android/iz;->c(Lcrittercism/android/iz;)I

    move-result v0

    return v0
.end method

.method public final d()I
    .locals 1

    .prologue
    .line 313
    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v0}, Lcrittercism/android/kj;->d()I

    move-result v0

    return v0
.end method

.method public final e()I
    .locals 1

    .prologue
    .line 372
    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v0}, Lcrittercism/android/kj;->b()Lcrittercism/android/ki;

    move-result-object v0

    invoke-virtual {v0}, Lcrittercism/android/ki;->e()I

    move-result v0

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "other"    # Ljava/lang/Object;

    .prologue
    .line 168
    instance-of v0, p1, Lcrittercism/android/iz;

    if-nez v0, :cond_1

    .line 169
    instance-of v0, p1, Lcrittercism/android/iz$a;

    if-eqz v0, :cond_0

    .line 170
    check-cast p1, Lcrittercism/android/iz$a;

    .line 2601
    .end local p1    # "other":Ljava/lang/Object;
    iget v0, p1, Lcrittercism/android/iz$a;->a:I

    .line 3601
    iget-object v1, p1, Lcrittercism/android/iz$a;->b:Lcrittercism/android/kj;

    .line 4601
    iget-object v2, p1, Lcrittercism/android/iz$a;->c:Lcrittercism/android/iv;

    .line 171
    invoke-direct {p0, v0, v1, v2}, Lcrittercism/android/iz;->d(ILcrittercism/android/kj;Lcrittercism/android/iv;)Z

    move-result v0

    .line 177
    :goto_0
    return v0

    .line 173
    .restart local p1    # "other":Ljava/lang/Object;
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 176
    :cond_1
    check-cast p1, Lcrittercism/android/iz;

    .line 177
    .end local p1    # "other":Ljava/lang/Object;
    iget v0, p1, Lcrittercism/android/iz;->a:I

    iget-object v1, p1, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    iget-object v2, p1, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    invoke-direct {p0, v0, v1, v2}, Lcrittercism/android/iz;->d(ILcrittercism/android/kj;Lcrittercism/android/iv;)Z

    move-result v0

    goto :goto_0
.end method

.method public final f()Z
    .locals 1

    .prologue
    .line 396
    iget-object v0, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    invoke-interface {v0}, Lcrittercism/android/kj;->b()Lcrittercism/android/ki;

    move-result-object v0

    .line 4646
    iget v0, v0, Lcrittercism/android/ki;->L:I

    packed-switch v0, :pswitch_data_0

    .line 4653
    :pswitch_0
    const/4 v0, 0x0

    .line 4649
    :goto_0
    return v0

    :pswitch_1
    const/4 v0, 0x1

    goto :goto_0

    .line 4646
    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final g()Ljava/lang/String;
    .locals 3

    .prologue
    .line 405
    iget v0, p0, Lcrittercism/android/iz;->a:I

    .line 5139
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "v"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 405
    return-object v0
.end method

.method public final hashCode()I
    .locals 3

    .prologue
    .line 266
    iget v0, p0, Lcrittercism/android/iz;->a:I

    iget-object v1, p0, Lcrittercism/android/iz;->b:Lcrittercism/android/kj;

    iget-object v2, p0, Lcrittercism/android/iz;->c:Lcrittercism/android/iv;

    invoke-static {v0, v1, v2}, Lcrittercism/android/iz;->e(ILcrittercism/android/kj;Lcrittercism/android/iv;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 288
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcrittercism/android/iz;->a(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

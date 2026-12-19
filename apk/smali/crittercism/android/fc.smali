.class public final Lcrittercism/android/fc;
.super Lcrittercism/android/ks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcrittercism/android/fc$a;
    }
.end annotation


# static fields
.field public static final a:Lcrittercism/android/fc;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 28
    new-instance v0, Lcrittercism/android/fc;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcrittercism/android/fc;-><init>(I)V

    sput-object v0, Lcrittercism/android/fc;->a:Lcrittercism/android/fc;

    return-void
.end method

.method private constructor <init>(I)V
    .locals 0

    .prologue
    .line 120
    invoke-direct {p0, p1}, Lcrittercism/android/ks;-><init>(I)V

    .line 121
    return-void
.end method

.method public static a(Lcrittercism/android/eq;I)Lcrittercism/android/fc;
    .locals 13

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 59
    packed-switch p1, :pswitch_data_0

    .line 69
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bogus howMuch"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 61
    :pswitch_0
    sget-object v0, Lcrittercism/android/fc;->a:Lcrittercism/android/fc;

    .line 111
    :goto_0
    return-object v0

    .line 73
    :pswitch_1
    sget-object v8, Lcrittercism/android/jf;->a:Lcrittercism/android/jf;

    .line 1124
    iget-object v0, p0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v9, v0

    .line 76
    new-array v10, v9, [Lcrittercism/android/fc$a;

    move v7, v3

    move v0, v3

    move v1, v3

    move-object v4, v8

    .line 80
    :goto_1
    if-ge v7, v9, :cond_4

    .line 81
    invoke-virtual {p0, v7}, Lcrittercism/android/eq;->a(I)Lcrittercism/android/ep;

    move-result-object v11

    .line 83
    instance-of v5, v11, Lcrittercism/android/em;

    if-eqz v5, :cond_1

    move v1, v2

    .line 80
    :cond_0
    :goto_2
    add-int/lit8 v5, v7, 0x1

    move v7, v5

    goto :goto_1

    .line 1185
    :cond_1
    iget-object v5, v11, Lcrittercism/android/ep;->e:Lcrittercism/android/jf;

    .line 90
    invoke-virtual {v5, v8}, Lcrittercism/android/jf;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 2125
    iget v6, v5, Lcrittercism/android/jf;->b:I

    iget v12, v4, Lcrittercism/android/jf;->b:I

    if-ne v6, v12, :cond_3

    move v6, v2

    .line 90
    :goto_3
    if-nez v6, :cond_0

    .line 94
    const/4 v6, 0x3

    if-ne p1, v6, :cond_2

    if-eqz v1, :cond_0

    .line 99
    :cond_2
    new-instance v1, Lcrittercism/android/fc$a;

    invoke-virtual {v11}, Lcrittercism/android/ep;->d()I

    move-result v4

    invoke-direct {v1, v4, v5}, Lcrittercism/android/fc$a;-><init>(ILcrittercism/android/jf;)V

    aput-object v1, v10, v0

    .line 100
    add-int/lit8 v0, v0, 0x1

    move v1, v3

    move-object v4, v5

    .line 102
    goto :goto_2

    :cond_3
    move v6, v3

    .line 2125
    goto :goto_3

    .line 105
    :cond_4
    new-instance v1, Lcrittercism/android/fc;

    invoke-direct {v1, v0}, Lcrittercism/android/fc;-><init>(I)V

    move v2, v3

    .line 106
    :goto_4
    if-ge v2, v0, :cond_5

    .line 107
    aget-object v4, v10, v2

    .line 2142
    invoke-virtual {v1, v2, v4}, Lcrittercism/android/fc;->a(ILjava/lang/Object;)V

    .line 106
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 3049
    :cond_5
    iput-boolean v3, v1, Lcrittercism/android/kz;->L:Z

    move-object v0, v1

    .line 111
    goto :goto_0

    .line 59
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

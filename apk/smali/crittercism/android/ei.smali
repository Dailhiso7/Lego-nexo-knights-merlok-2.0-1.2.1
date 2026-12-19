.class public final Lcrittercism/android/ei;
.super Ljava/lang/Object;


# instance fields
.field final a:[Lcrittercism/android/em;

.field private final b:[Lcrittercism/android/em;

.field private final c:[Lcrittercism/android/em;


# direct methods
.method public constructor <init>(Lcrittercism/android/jd;)V
    .locals 2

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1073
    iget-object v0, p1, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 51
    invoke-virtual {v0}, Lcrittercism/android/iq;->d()I

    move-result v0

    .line 53
    new-array v1, v0, [Lcrittercism/android/em;

    iput-object v1, p0, Lcrittercism/android/ei;->a:[Lcrittercism/android/em;

    .line 54
    new-array v1, v0, [Lcrittercism/android/em;

    iput-object v1, p0, Lcrittercism/android/ei;->b:[Lcrittercism/android/em;

    .line 55
    new-array v0, v0, [Lcrittercism/android/em;

    iput-object v0, p0, Lcrittercism/android/ei;->c:[Lcrittercism/android/em;

    .line 57
    invoke-direct {p0, p1}, Lcrittercism/android/ei;->a(Lcrittercism/android/jd;)V

    .line 58
    return-void
.end method

.method private a(Lcrittercism/android/jd;)V
    .locals 9

    .prologue
    const/4 v1, 0x0

    .line 127
    .line 3073
    iget-object v2, p1, Lcrittercism/android/jd;->a:Lcrittercism/android/iq;

    .line 3124
    iget-object v0, v2, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v3, v0

    move v0, v1

    .line 130
    :goto_0
    if-ge v0, v3, :cond_0

    .line 131
    invoke-virtual {v2, v0}, Lcrittercism/android/iq;->a(I)Lcrittercism/android/ip;

    move-result-object v4

    .line 3143
    iget v5, v4, Lcrittercism/android/ip;->a:I

    .line 3152
    iget-object v6, v4, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    .line 133
    invoke-virtual {v6, v1}, Lcrittercism/android/iu;->a(I)Lcrittercism/android/it;

    move-result-object v6

    .line 135
    iget-object v7, p0, Lcrittercism/android/ei;->a:[Lcrittercism/android/em;

    new-instance v8, Lcrittercism/android/em;

    .line 4134
    iget-object v6, v6, Lcrittercism/android/it;->c:Lcrittercism/android/jf;

    .line 135
    invoke-direct {v8, v6}, Lcrittercism/android/em;-><init>(Lcrittercism/android/jf;)V

    aput-object v8, v7, v5

    .line 4211
    iget-object v4, v4, Lcrittercism/android/ip;->b:Lcrittercism/android/iu;

    invoke-virtual {v4}, Lcrittercism/android/iu;->b()Lcrittercism/android/it;

    move-result-object v4

    .line 5134
    iget-object v4, v4, Lcrittercism/android/it;->c:Lcrittercism/android/jf;

    .line 139
    iget-object v6, p0, Lcrittercism/android/ei;->b:[Lcrittercism/android/em;

    new-instance v7, Lcrittercism/android/em;

    invoke-direct {v7, v4}, Lcrittercism/android/em;-><init>(Lcrittercism/android/jf;)V

    aput-object v7, v6, v5

    .line 140
    iget-object v6, p0, Lcrittercism/android/ei;->c:[Lcrittercism/android/em;

    new-instance v7, Lcrittercism/android/em;

    invoke-direct {v7, v4}, Lcrittercism/android/em;-><init>(Lcrittercism/android/jf;)V

    aput-object v7, v6, v5

    .line 130
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 142
    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Lcrittercism/android/ip;)Lcrittercism/android/em;
    .locals 2

    .prologue
    .line 87
    iget-object v0, p0, Lcrittercism/android/ei;->b:[Lcrittercism/android/em;

    .line 1143
    iget v1, p1, Lcrittercism/android/ip;->a:I

    .line 87
    aget-object v0, v0, v1

    return-object v0
.end method

.method public final b(Lcrittercism/android/ip;)Lcrittercism/android/em;
    .locals 2

    .prologue
    .line 109
    iget-object v0, p0, Lcrittercism/android/ei;->c:[Lcrittercism/android/em;

    .line 2143
    iget v1, p1, Lcrittercism/android/ip;->a:I

    .line 109
    aget-object v0, v0, v1

    return-object v0
.end method

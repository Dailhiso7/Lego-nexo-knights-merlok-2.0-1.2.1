.class public final Lcrittercism/android/ih$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcrittercism/android/ih;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field final a:I

.field final b:Ljava/lang/String;

.field private final c:Lcrittercism/android/ij;

.field private final d:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Lcrittercism/android/ij;I)V
    .locals 0

    .prologue
    .line 1437
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1438
    iput p1, p0, Lcrittercism/android/ih$a;->a:I

    .line 1439
    iput-object p2, p0, Lcrittercism/android/ih$a;->b:Ljava/lang/String;

    .line 1440
    iput-object p3, p0, Lcrittercism/android/ih$a;->c:Lcrittercism/android/ij;

    .line 1441
    iput p4, p0, Lcrittercism/android/ih$a;->d:I

    .line 1442
    return-void
.end method

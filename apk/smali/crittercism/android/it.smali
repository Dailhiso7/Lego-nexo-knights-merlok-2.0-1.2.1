.class public abstract Lcrittercism/android/it;
.super Ljava/lang/Object;

# interfaces
.implements Lcrittercism/android/lc;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcrittercism/android/it$a;,
        Lcrittercism/android/it$b;
    }
.end annotation


# instance fields
.field public final b:Lcrittercism/android/jc;

.field public final c:Lcrittercism/android/jf;

.field public final d:Lcrittercism/android/iz;

.field public final e:Lcrittercism/android/ja;


# direct methods
.method public constructor <init>(Lcrittercism/android/jc;Lcrittercism/android/jf;Lcrittercism/android/iz;Lcrittercism/android/ja;)V
    .locals 2

    .prologue
    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    if-nez p1, :cond_0

    .line 54
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "opcode == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 57
    :cond_0
    if-nez p2, :cond_1

    .line 58
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "position == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 61
    :cond_1
    if-nez p4, :cond_2

    .line 62
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "sources == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 65
    :cond_2
    iput-object p1, p0, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 66
    iput-object p2, p0, Lcrittercism/android/it;->c:Lcrittercism/android/jf;

    .line 67
    iput-object p3, p0, Lcrittercism/android/it;->d:Lcrittercism/android/iz;

    .line 68
    iput-object p4, p0, Lcrittercism/android/it;->e:Lcrittercism/android/ja;

    .line 69
    return-void
.end method


# virtual methods
.method public abstract a(Lcrittercism/android/it$b;)V
.end method

.method public final a_()Ljava/lang/String;
    .locals 4

    .prologue
    .line 106
    invoke-virtual {p0}, Lcrittercism/android/it;->b()Ljava/lang/String;

    move-result-object v1

    .line 1339
    new-instance v2, Ljava/lang/StringBuffer;

    const/16 v0, 0x50

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 1341
    iget-object v0, p0, Lcrittercism/android/it;->c:Lcrittercism/android/jf;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 1342
    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1343
    iget-object v0, p0, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    .line 1390
    iget-object v3, v0, Lcrittercism/android/jc;->e:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 1391
    iget-object v0, v0, Lcrittercism/android/jc;->e:Ljava/lang/String;

    .line 1343
    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1345
    if-eqz v1, :cond_0

    .line 1346
    const-string v0, "("

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1347
    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1348
    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1351
    :cond_0
    iget-object v0, p0, Lcrittercism/android/it;->d:Lcrittercism/android/iz;

    if-nez v0, :cond_3

    .line 1352
    const-string v0, " ."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1358
    :goto_1
    const-string v0, " <-"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1360
    iget-object v0, p0, Lcrittercism/android/it;->e:Lcrittercism/android/ja;

    .line 2124
    iget-object v0, v0, Lcrittercism/android/ks;->K:[Ljava/lang/Object;

    array-length v1, v0

    .line 1361
    if-nez v1, :cond_4

    .line 1362
    const-string v0, " ."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1370
    :cond_1
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 106
    return-object v0

    .line 1394
    :cond_2
    invoke-virtual {v0}, Lcrittercism/android/jc;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1354
    :cond_3
    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1355
    iget-object v0, p0, Lcrittercism/android/it;->d:Lcrittercism/android/iz;

    invoke-virtual {v0}, Lcrittercism/android/iz;->a_()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 1364
    :cond_4
    const/4 v0, 0x0

    :goto_2
    if-ge v0, v1, :cond_1

    .line 1365
    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1366
    iget-object v3, p0, Lcrittercism/android/it;->e:Lcrittercism/android/ja;

    invoke-virtual {v3, v0}, Lcrittercism/android/ja;->b(I)Lcrittercism/android/iz;

    move-result-object v3

    invoke-virtual {v3}, Lcrittercism/android/iz;->a_()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1364
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method public b()Ljava/lang/String;
    .locals 1

    .prologue
    .line 116
    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract c()Lcrittercism/android/kk;
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "other"    # Ljava/lang/Object;

    .prologue
    .line 79
    if-ne p0, p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public final hashCode()I
    .locals 1

    .prologue
    .line 91
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    const/16 v3, 0x20

    .line 97
    invoke-virtual {p0}, Lcrittercism/android/it;->b()Ljava/lang/String;

    move-result-object v0

    .line 1306
    new-instance v1, Ljava/lang/StringBuffer;

    const/16 v2, 0x50

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 1308
    const-string v2, "Insn{"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1309
    iget-object v2, p0, Lcrittercism/android/it;->c:Lcrittercism/android/jf;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 1310
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1311
    iget-object v2, p0, Lcrittercism/android/it;->b:Lcrittercism/android/jc;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 1313
    if-eqz v0, :cond_0

    .line 1314
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1315
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1318
    :cond_0
    const-string v0, " :: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1320
    iget-object v0, p0, Lcrittercism/android/it;->d:Lcrittercism/android/iz;

    if-eqz v0, :cond_1

    .line 1321
    iget-object v0, p0, Lcrittercism/android/it;->d:Lcrittercism/android/iz;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 1322
    const-string v0, " <- "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1325
    :cond_1
    iget-object v0, p0, Lcrittercism/android/it;->e:Lcrittercism/android/ja;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 1326
    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 1328
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 97
    return-object v0
.end method

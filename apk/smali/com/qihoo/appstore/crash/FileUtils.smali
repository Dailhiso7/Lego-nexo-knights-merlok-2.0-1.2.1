.class Lcom/qihoo/appstore/crash/FileUtils;
.super Ljava/lang/Object;
.source "FileUtils.java"


# static fields
.field private static final DEFAULT_BUFFER_SIZE:I = 0x2000


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static createNewFileAndParentDir(Ljava/io/File;)Z
    .locals 3
    .param p0, "file"    # Ljava/io/File;

    .prologue
    .line 118
    invoke-static {p0}, Lcom/qihoo/appstore/crash/FileUtils;->createParentDir(Ljava/io/File;)Z

    move-result v1

    .line 120
    .local v1, "isCreateNewFileOk":Z
    if-eqz v1, :cond_0

    .line 121
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 123
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    .line 130
    :cond_0
    :goto_0
    return v1

    .line 124
    :catch_0
    move-exception v0

    .line 125
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 126
    const/4 v1, 0x0

    goto :goto_0
.end method

.method static createParentDir(Ljava/io/File;)Z
    .locals 3
    .param p0, "file"    # Ljava/io/File;

    .prologue
    .line 137
    const/4 v1, 0x1

    .line 138
    .local v1, "isMkdirs":Z
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 139
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 140
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 141
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    .line 144
    .end local v0    # "dir":Ljava/io/File;
    :cond_0
    return v1
.end method

.method static deleteDirectory(Ljava/lang/String;)Z
    .locals 10
    .param p0, "sPath"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    .line 199
    sget-object v8, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 200
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 202
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 204
    .local v1, "dirFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_2

    .line 232
    :cond_1
    :goto_0
    return v7

    .line 207
    :cond_2
    const/4 v4, 0x1

    .line 209
    .local v4, "flag":Z
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 210
    .local v3, "files":[Ljava/io/File;
    if-eqz v3, :cond_1

    .line 213
    move-object v0, v3

    .local v0, "arr$":[Ljava/io/File;
    array-length v6, v0

    .local v6, "len$":I
    const/4 v5, 0x0

    .local v5, "i$":I
    :goto_1
    if-ge v5, v6, :cond_3

    aget-object v2, v0, v5

    .line 215
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 216
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/qihoo/appstore/crash/FileUtils;->deleteFile(Ljava/lang/String;)Z

    move-result v4

    .line 217
    if-nez v4, :cond_5

    .line 228
    .end local v2    # "file":Ljava/io/File;
    :cond_3
    if-eqz v4, :cond_1

    .line 232
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v7

    goto :goto_0

    .line 222
    .restart local v2    # "file":Ljava/io/File;
    :cond_4
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/qihoo/appstore/crash/FileUtils;->deleteDirectory(Ljava/lang/String;)Z

    move-result v4

    .line 223
    if-eqz v4, :cond_3

    .line 213
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_1
.end method

.method static deleteFile(Ljava/lang/String;)Z
    .locals 4
    .param p0, "sPath"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 176
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v1, v2

    .line 188
    :cond_0
    :goto_0
    return v1

    .line 179
    :cond_1
    const/4 v1, 0x0

    .line 180
    .local v1, "flag":Z
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    move v1, v2

    .line 181
    goto :goto_0

    .line 183
    :cond_2
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 185
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 186
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    goto :goto_0
.end method

.method static deleteFileOrDirectory(Ljava/lang/String;)Z
    .locals 2
    .param p0, "sPath"    # Ljava/lang/String;

    .prologue
    .line 155
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 157
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 158
    const/4 v1, 0x0

    .line 164
    :goto_0
    return v1

    .line 161
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 162
    invoke-static {p0}, Lcom/qihoo/appstore/crash/FileUtils;->deleteFile(Ljava/lang/String;)Z

    move-result v1

    goto :goto_0

    .line 164
    :cond_1
    invoke-static {p0}, Lcom/qihoo/appstore/crash/FileUtils;->deleteDirectory(Ljava/lang/String;)Z

    move-result v1

    goto :goto_0
.end method

.method static readFileToString(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .param p0, "file"    # Ljava/io/File;

    .prologue
    .line 15
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/qihoo/appstore/crash/FileUtils;->readFileToString(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static readFileToString(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p0, "file"    # Ljava/io/File;
    .param p1, "encoding"    # Ljava/lang/String;

    .prologue
    .line 22
    const/4 v8, 0x0

    .line 23
    .local v8, "result":Ljava/lang/String;
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 25
    const/4 v0, 0x0

    .line 26
    .local v0, "br":Ljava/io/BufferedReader;
    const/4 v6, 0x0

    .line 27
    .local v6, "isr":Ljava/io/InputStreamReader;
    const/4 v3, 0x0

    .line 28
    .local v3, "bw":Ljava/io/BufferedWriter;
    new-instance v9, Ljava/io/StringWriter;

    invoke-direct {v9}, Ljava/io/StringWriter;-><init>()V

    .line 30
    .local v9, "sw":Ljava/io/StringWriter;
    if-nez p1, :cond_4

    :try_start_0
    new-instance v10, Ljava/io/InputStreamReader;

    new-instance v11, Ljava/io/FileInputStream;

    invoke-direct {v11, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v10, v11}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    move-object v6, v10

    .line 31
    :goto_0
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    .end local v0    # "br":Ljava/io/BufferedReader;
    .local v1, "br":Ljava/io/BufferedReader;
    :try_start_1
    new-instance v4, Ljava/io/BufferedWriter;

    invoke-direct {v4, v9}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 33
    .end local v3    # "bw":Ljava/io/BufferedWriter;
    .local v4, "bw":Ljava/io/BufferedWriter;
    const/16 v10, 0x2000

    :try_start_2
    new-array v2, v10, [C

    .line 35
    .local v2, "buffer":[C
    :goto_1
    const/4 v10, 0x0

    const/16 v11, 0x2000

    invoke-virtual {v1, v2, v10, v11}, Ljava/io/BufferedReader;->read([CII)I

    move-result v7

    .local v7, "len":I
    const/4 v10, -0x1

    if-eq v7, v10, :cond_5

    .line 36
    const/4 v10, 0x0

    invoke-virtual {v4, v2, v10, v7}, Ljava/io/BufferedWriter;->write([CII)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_7
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 40
    .end local v2    # "buffer":[C
    .end local v7    # "len":I
    :catch_0
    move-exception v5

    move-object v3, v4

    .end local v4    # "bw":Ljava/io/BufferedWriter;
    .restart local v3    # "bw":Ljava/io/BufferedWriter;
    move-object v0, v1

    .line 41
    .end local v1    # "br":Ljava/io/BufferedReader;
    .restart local v0    # "br":Ljava/io/BufferedReader;
    .local v5, "e":Ljava/io/FileNotFoundException;
    :goto_2
    :try_start_3
    invoke-virtual {v5}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 46
    if-eqz v3, :cond_0

    .line 47
    :try_start_4
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V

    .line 49
    :cond_0
    if-eqz v0, :cond_1

    .line 50
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 52
    :cond_1
    if-eqz v6, :cond_2

    .line 53
    invoke-virtual {v6}, Ljava/io/InputStreamReader;->close()V

    .line 55
    :cond_2
    invoke-virtual {v9}, Ljava/io/StringWriter;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 61
    .end local v0    # "br":Ljava/io/BufferedReader;
    .end local v3    # "bw":Ljava/io/BufferedWriter;
    .end local v5    # "e":Ljava/io/FileNotFoundException;
    .end local v6    # "isr":Ljava/io/InputStreamReader;
    .end local v9    # "sw":Ljava/io/StringWriter;
    :cond_3
    :goto_3
    return-object v8

    .line 30
    .restart local v0    # "br":Ljava/io/BufferedReader;
    .restart local v3    # "bw":Ljava/io/BufferedWriter;
    .restart local v6    # "isr":Ljava/io/InputStreamReader;
    .restart local v9    # "sw":Ljava/io/StringWriter;
    :cond_4
    :try_start_5
    new-instance v10, Ljava/io/InputStreamReader;

    new-instance v11, Ljava/io/FileInputStream;

    invoke-direct {v11, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v10, v11, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object v6, v10

    goto :goto_0

    .line 38
    .end local v0    # "br":Ljava/io/BufferedReader;
    .end local v3    # "bw":Ljava/io/BufferedWriter;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    .restart local v2    # "buffer":[C
    .restart local v4    # "bw":Ljava/io/BufferedWriter;
    .restart local v7    # "len":I
    :cond_5
    :try_start_6
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->flush()V

    .line 39
    invoke-virtual {v9}, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_7
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move-result-object v8

    .line 46
    if-eqz v4, :cond_6

    .line 47
    :try_start_7
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->close()V

    .line 49
    :cond_6
    if-eqz v1, :cond_7

    .line 50
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 52
    :cond_7
    if-eqz v6, :cond_8

    .line 53
    invoke-virtual {v6}, Ljava/io/InputStreamReader;->close()V

    .line 55
    :cond_8
    invoke-virtual {v9}, Ljava/io/StringWriter;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_3

    .line 56
    :catch_1
    move-exception v5

    .line 57
    .local v5, "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 56
    .end local v1    # "br":Ljava/io/BufferedReader;
    .end local v2    # "buffer":[C
    .end local v4    # "bw":Ljava/io/BufferedWriter;
    .end local v7    # "len":I
    .restart local v0    # "br":Ljava/io/BufferedReader;
    .restart local v3    # "bw":Ljava/io/BufferedWriter;
    .local v5, "e":Ljava/io/FileNotFoundException;
    :catch_2
    move-exception v5

    .line 57
    .local v5, "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 42
    .end local v5    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v5

    .line 43
    .restart local v5    # "e":Ljava/io/IOException;
    :goto_4
    :try_start_8
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 46
    if-eqz v3, :cond_9

    .line 47
    :try_start_9
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V

    .line 49
    :cond_9
    if-eqz v0, :cond_a

    .line 50
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 52
    :cond_a
    if-eqz v6, :cond_b

    .line 53
    invoke-virtual {v6}, Ljava/io/InputStreamReader;->close()V

    .line 55
    :cond_b
    invoke-virtual {v9}, Ljava/io/StringWriter;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_3

    .line 56
    :catch_4
    move-exception v5

    .line 57
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 45
    .end local v5    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v10

    .line 46
    :goto_5
    if-eqz v3, :cond_c

    .line 47
    :try_start_a
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V

    .line 49
    :cond_c
    if-eqz v0, :cond_d

    .line 50
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 52
    :cond_d
    if-eqz v6, :cond_e

    .line 53
    invoke-virtual {v6}, Ljava/io/InputStreamReader;->close()V

    .line 55
    :cond_e
    invoke-virtual {v9}, Ljava/io/StringWriter;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    .line 58
    :goto_6
    throw v10

    .line 56
    :catch_5
    move-exception v5

    .line 57
    .restart local v5    # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_6

    .line 45
    .end local v0    # "br":Ljava/io/BufferedReader;
    .end local v5    # "e":Ljava/io/IOException;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    :catchall_1
    move-exception v10

    move-object v0, v1

    .end local v1    # "br":Ljava/io/BufferedReader;
    .restart local v0    # "br":Ljava/io/BufferedReader;
    goto :goto_5

    .end local v0    # "br":Ljava/io/BufferedReader;
    .end local v3    # "bw":Ljava/io/BufferedWriter;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    .restart local v4    # "bw":Ljava/io/BufferedWriter;
    :catchall_2
    move-exception v10

    move-object v3, v4

    .end local v4    # "bw":Ljava/io/BufferedWriter;
    .restart local v3    # "bw":Ljava/io/BufferedWriter;
    move-object v0, v1

    .end local v1    # "br":Ljava/io/BufferedReader;
    .restart local v0    # "br":Ljava/io/BufferedReader;
    goto :goto_5

    .line 42
    .end local v0    # "br":Ljava/io/BufferedReader;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    :catch_6
    move-exception v5

    move-object v0, v1

    .end local v1    # "br":Ljava/io/BufferedReader;
    .restart local v0    # "br":Ljava/io/BufferedReader;
    goto :goto_4

    .end local v0    # "br":Ljava/io/BufferedReader;
    .end local v3    # "bw":Ljava/io/BufferedWriter;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    .restart local v4    # "bw":Ljava/io/BufferedWriter;
    :catch_7
    move-exception v5

    move-object v3, v4

    .end local v4    # "bw":Ljava/io/BufferedWriter;
    .restart local v3    # "bw":Ljava/io/BufferedWriter;
    move-object v0, v1

    .end local v1    # "br":Ljava/io/BufferedReader;
    .restart local v0    # "br":Ljava/io/BufferedReader;
    goto :goto_4

    .line 40
    :catch_8
    move-exception v5

    goto/16 :goto_2

    .end local v0    # "br":Ljava/io/BufferedReader;
    .restart local v1    # "br":Ljava/io/BufferedReader;
    :catch_9
    move-exception v5

    move-object v0, v1

    .end local v1    # "br":Ljava/io/BufferedReader;
    .restart local v0    # "br":Ljava/io/BufferedReader;
    goto/16 :goto_2
.end method

.method static writeBytesToFile(Ljava/io/File;[BZ)Z
    .locals 13
    .param p0, "file"    # Ljava/io/File;
    .param p1, "bytes"    # [B
    .param p2, "isAppend"    # Z

    .prologue
    .line 68
    const/4 v9, 0x0

    .line 70
    .local v9, "isWriteOk":Z
    const/4 v7, 0x0

    .line 71
    .local v7, "count":I
    const/4 v0, 0x0

    .line 72
    .local v0, "bais":Ljava/io/ByteArrayInputStream;
    const/4 v2, 0x0

    .line 73
    .local v2, "bis":Ljava/io/BufferedInputStream;
    const/4 v4, 0x0

    .line 75
    .local v4, "bos":Ljava/io/BufferedOutputStream;
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v11

    if-nez v11, :cond_0

    .line 76
    invoke-static {p0}, Lcom/qihoo/appstore/crash/FileUtils;->createNewFileAndParentDir(Ljava/io/File;)Z

    .line 78
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_2

    .line 79
    new-instance v5, Ljava/io/BufferedOutputStream;

    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, p0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const/16 v12, 0x2000

    invoke-direct {v5, v11, v12}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .local v5, "bos":Ljava/io/BufferedOutputStream;
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 81
    .end local v0    # "bais":Ljava/io/ByteArrayInputStream;
    .local v1, "bais":Ljava/io/ByteArrayInputStream;
    :try_start_2
    new-instance v3, Ljava/io/BufferedInputStream;

    const/16 v11, 0x2000

    invoke-direct {v3, v1, v11}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_a
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_7
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 82
    .end local v2    # "bis":Ljava/io/BufferedInputStream;
    .local v3, "bis":Ljava/io/BufferedInputStream;
    const/16 v11, 0x2000

    :try_start_3
    new-array v6, v11, [B

    .line 84
    .local v6, "buffer":[B
    :goto_0
    const/4 v11, 0x0

    const/16 v12, 0x2000

    invoke-virtual {v3, v6, v11, v12}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v10

    .local v10, "len":I
    const/4 v11, -0x1

    if-eq v10, v11, :cond_1

    .line 85
    const/4 v11, 0x0

    invoke-virtual {v5, v6, v11, v10}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 86
    add-int/2addr v7, v10

    goto :goto_0

    .line 88
    :cond_1
    invoke-virtual {v5}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_b
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_8
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move-object v4, v5

    .end local v5    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    move-object v2, v3

    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v2    # "bis":Ljava/io/BufferedInputStream;
    move-object v0, v1

    .line 90
    .end local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v6    # "buffer":[B
    .end local v10    # "len":I
    .restart local v0    # "bais":Ljava/io/ByteArrayInputStream;
    :cond_2
    :try_start_4
    array-length v11, p1
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-ne v11, v7, :cond_6

    const/4 v9, 0x1

    .line 97
    :goto_1
    if-eqz v4, :cond_3

    .line 98
    :try_start_5
    invoke-virtual {v4}, Ljava/io/BufferedOutputStream;->close()V

    .line 100
    :cond_3
    if-eqz v2, :cond_4

    .line 101
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V

    .line 103
    :cond_4
    if-eqz v0, :cond_5

    .line 104
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 110
    :cond_5
    :goto_2
    return v9

    .line 90
    :cond_6
    const/4 v9, 0x0

    goto :goto_1

    .line 106
    :catch_0
    move-exception v8

    .line 107
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 91
    .end local v8    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v8

    .line 92
    .local v8, "e":Ljava/io/FileNotFoundException;
    :goto_3
    :try_start_6
    invoke-virtual {v8}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 97
    if-eqz v4, :cond_7

    .line 98
    :try_start_7
    invoke-virtual {v4}, Ljava/io/BufferedOutputStream;->close()V

    .line 100
    :cond_7
    if-eqz v2, :cond_8

    .line 101
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V

    .line 103
    :cond_8
    if-eqz v0, :cond_5

    .line 104
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_2

    .line 106
    :catch_2
    move-exception v8

    .line 107
    .local v8, "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 93
    .end local v8    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v8

    .line 94
    .restart local v8    # "e":Ljava/io/IOException;
    :goto_4
    :try_start_8
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 97
    if-eqz v4, :cond_9

    .line 98
    :try_start_9
    invoke-virtual {v4}, Ljava/io/BufferedOutputStream;->close()V

    .line 100
    :cond_9
    if-eqz v2, :cond_a

    .line 101
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V

    .line 103
    :cond_a
    if-eqz v0, :cond_5

    .line 104
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_2

    .line 106
    :catch_4
    move-exception v8

    .line 107
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 96
    .end local v8    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v11

    .line 97
    :goto_5
    if-eqz v4, :cond_b

    .line 98
    :try_start_a
    invoke-virtual {v4}, Ljava/io/BufferedOutputStream;->close()V

    .line 100
    :cond_b
    if-eqz v2, :cond_c

    .line 101
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V

    .line 103
    :cond_c
    if-eqz v0, :cond_d

    .line 104
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    .line 108
    :cond_d
    :goto_6
    throw v11

    .line 106
    :catch_5
    move-exception v8

    .line 107
    .restart local v8    # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_6

    .line 96
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .end local v8    # "e":Ljava/io/IOException;
    .restart local v5    # "bos":Ljava/io/BufferedOutputStream;
    :catchall_1
    move-exception v11

    move-object v4, v5

    .end local v5    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    goto :goto_5

    .end local v0    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v5    # "bos":Ljava/io/BufferedOutputStream;
    :catchall_2
    move-exception v11

    move-object v4, v5

    .end local v5    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    move-object v0, v1

    .end local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v0    # "bais":Ljava/io/ByteArrayInputStream;
    goto :goto_5

    .end local v0    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v2    # "bis":Ljava/io/BufferedInputStream;
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v5    # "bos":Ljava/io/BufferedOutputStream;
    :catchall_3
    move-exception v11

    move-object v4, v5

    .end local v5    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    move-object v2, v3

    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v2    # "bis":Ljava/io/BufferedInputStream;
    move-object v0, v1

    .end local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v0    # "bais":Ljava/io/ByteArrayInputStream;
    goto :goto_5

    .line 93
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v5    # "bos":Ljava/io/BufferedOutputStream;
    :catch_6
    move-exception v8

    move-object v4, v5

    .end local v5    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    goto :goto_4

    .end local v0    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v5    # "bos":Ljava/io/BufferedOutputStream;
    :catch_7
    move-exception v8

    move-object v4, v5

    .end local v5    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    move-object v0, v1

    .end local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v0    # "bais":Ljava/io/ByteArrayInputStream;
    goto :goto_4

    .end local v0    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v2    # "bis":Ljava/io/BufferedInputStream;
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v5    # "bos":Ljava/io/BufferedOutputStream;
    :catch_8
    move-exception v8

    move-object v4, v5

    .end local v5    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    move-object v2, v3

    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v2    # "bis":Ljava/io/BufferedInputStream;
    move-object v0, v1

    .end local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v0    # "bais":Ljava/io/ByteArrayInputStream;
    goto :goto_4

    .line 91
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v5    # "bos":Ljava/io/BufferedOutputStream;
    :catch_9
    move-exception v8

    move-object v4, v5

    .end local v5    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    goto :goto_3

    .end local v0    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v5    # "bos":Ljava/io/BufferedOutputStream;
    :catch_a
    move-exception v8

    move-object v4, v5

    .end local v5    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    move-object v0, v1

    .end local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v0    # "bais":Ljava/io/ByteArrayInputStream;
    goto :goto_3

    .end local v0    # "bais":Ljava/io/ByteArrayInputStream;
    .end local v2    # "bis":Ljava/io/BufferedInputStream;
    .end local v4    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v5    # "bos":Ljava/io/BufferedOutputStream;
    :catch_b
    move-exception v8

    move-object v4, v5

    .end local v5    # "bos":Ljava/io/BufferedOutputStream;
    .restart local v4    # "bos":Ljava/io/BufferedOutputStream;
    move-object v2, v3

    .end local v3    # "bis":Ljava/io/BufferedInputStream;
    .restart local v2    # "bis":Ljava/io/BufferedInputStream;
    move-object v0, v1

    .end local v1    # "bais":Ljava/io/ByteArrayInputStream;
    .restart local v0    # "bais":Ljava/io/ByteArrayInputStream;
    goto :goto_3
.end method

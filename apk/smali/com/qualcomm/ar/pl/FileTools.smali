.class public Lcom/qualcomm/ar/pl/FileTools;
.super Ljava/lang/Object;
.source "FileTools.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    }
.end annotation


# static fields
.field private static final AR_FILE_POS_CURRENT:I = 0x1

.field private static final AR_FILE_POS_END:I = 0x2

.field private static final AR_FILE_POS_START:I = 0x0

.field private static final FILE_PATHTYPEINDEX_ABSOLUTE:I = -0x1

.field private static final FILE_PATHTYPEINDEX_ANDROID_ASSETS:I = 0x0

.field private static final FILE_PATHTYPEINDEX_ANDROID_DATALOCAL:I = 0x4

.field private static final FILE_PATHTYPEINDEX_ANDROID_MEDIASTORAGE:I = 0x3

.field private static final FILE_PATHTYPEINDEX_ANDROID_PRIVATEAPPCACHE:I = 0x2

.field private static final FILE_PATHTYPEINDEX_ANDROID_PRIVATEAPPSTORAGE:I = 0x1

.field private static final MODULENAME:Ljava/lang/String; = "FileTools"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    return-void
.end method

.method public static asset_close(Ljava/lang/Object;)Z
    .locals 4
    .param p0, "fileObj"    # Ljava/lang/Object;

    .prologue
    .line 255
    :try_start_0
    move-object v0, p0

    check-cast v0, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;

    move-object v1, v0

    .line 256
    .local v1, "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    iget-object v3, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    invoke-virtual {v3}, Ljava/io/BufferedInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 265
    const/4 v3, 0x1

    .end local v1    # "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    :goto_0
    return v3

    .line 258
    :catch_0
    move-exception v2

    .line 260
    .local v2, "e":Ljava/lang/Exception;
    const/4 v3, 0x6

    invoke-static {v3}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 262
    const/4 v3, 0x0

    goto :goto_0
.end method

.method public static asset_exists(Ljava/lang/String;)Z
    .locals 10
    .param p0, "relativePath"    # Ljava/lang/String;

    .prologue
    const/4 v8, 0x0

    .line 189
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v9

    invoke-virtual {v9}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 190
    .local v0, "am":Landroid/content/res/AssetManager;
    const/4 v5, 0x0

    .line 192
    .local v5, "listOfFiles":[Ljava/lang/String;
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 193
    .local v7, "relativePathFile":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v6

    .line 194
    .local v6, "pathOnly":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 198
    .local v2, "fileNameOnly":Ljava/lang/String;
    if-nez v6, :cond_0

    :try_start_0
    const-string v6, ""

    .end local v6    # "pathOnly":Ljava/lang/String;
    :cond_0
    invoke-virtual {v0, v6}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v5

    .line 207
    if-eqz v5, :cond_2

    array-length v4, v5

    .line 208
    .local v4, "listLength":I
    :goto_0
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-ge v3, v4, :cond_1

    .line 210
    aget-object v9, v5, v3

    invoke-virtual {v9, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_3

    .line 213
    const/4 v8, 0x1

    .line 217
    .end local v3    # "i":I
    .end local v4    # "listLength":I
    :cond_1
    :goto_2
    return v8

    .line 200
    :catch_0
    move-exception v1

    .line 202
    .local v1, "e":Ljava/lang/Exception;
    const/4 v9, 0x6

    invoke-static {v9}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_2

    .end local v1    # "e":Ljava/lang/Exception;
    :cond_2
    move v4, v8

    .line 207
    goto :goto_0

    .line 208
    .restart local v3    # "i":I
    .restart local v4    # "listLength":I
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method

.method public static asset_getPosition(Ljava/lang/Object;)J
    .locals 4
    .param p0, "fileObj"    # Ljava/lang/Object;

    .prologue
    .line 443
    move-object v0, p0

    check-cast v0, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;

    .line 446
    .local v0, "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    iget-wide v2, v0, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->filePos:J

    return-wide v2
.end method

.method public static asset_isEOF(Ljava/lang/Object;)Z
    .locals 5
    .param p0, "fileObj"    # Ljava/lang/Object;

    .prologue
    .line 309
    const/4 v3, 0x0

    .line 312
    .local v3, "numBytesAvailable":I
    :try_start_0
    move-object v0, p0

    check-cast v0, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;

    move-object v1, v0

    .line 313
    .local v1, "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    iget-object v4, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    invoke-virtual {v4}, Ljava/io/BufferedInputStream;->available()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    .line 320
    .end local v1    # "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    :goto_0
    if-nez v3, :cond_0

    const/4 v4, 0x1

    :goto_1
    return v4

    .line 315
    :catch_0
    move-exception v2

    .line 317
    .local v2, "e":Ljava/lang/Exception;
    const/4 v4, 0x6

    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 320
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_0
    const/4 v4, 0x0

    goto :goto_1
.end method

.method public static asset_open(Ljava/lang/String;)Ljava/lang/Object;
    .locals 7
    .param p0, "relativePath"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 226
    new-instance v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;

    invoke-direct {v1}, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;-><init>()V

    .line 227
    .local v1, "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    iput-object v3, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    .line 228
    iput-object p0, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->relativePath:Ljava/lang/String;

    .line 229
    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->filePos:J

    .line 234
    :try_start_0
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 235
    .local v0, "am":Landroid/content/res/AssetManager;
    new-instance v4, Ljava/io/BufferedInputStream;

    const/4 v5, 0x3

    invoke-virtual {v0, p0, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;I)Ljava/io/InputStream;

    move-result-object v5

    const/16 v6, 0x2000

    invoke-direct {v4, v5, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    iput-object v4, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 245
    .end local v0    # "am":Landroid/content/res/AssetManager;
    .end local v1    # "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    :goto_0
    return-object v1

    .line 237
    .restart local v1    # "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    :catch_0
    move-exception v2

    .line 239
    .local v2, "e":Ljava/lang/Exception;
    const/4 v4, 0x6

    invoke-static {v4}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    move-object v1, v3

    .line 241
    goto :goto_0
.end method

.method public static asset_read(Ljava/lang/Object;I)[B
    .locals 12
    .param p0, "fileObj"    # Ljava/lang/Object;
    .param p1, "bytesToRead"    # I

    .prologue
    .line 273
    const/4 v4, 0x0

    .line 276
    .local v4, "buffer":[B
    :try_start_0
    move-object v0, p0

    check-cast v0, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;

    move-object v2, v0

    .line 279
    .local v2, "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    iget-object v8, v2, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    invoke-virtual {v8}, Ljava/io/BufferedInputStream;->available()I

    move-result v3

    .line 283
    .local v3, "availableBufferLength":I
    if-ge v3, p1, :cond_0

    move v5, v3

    .line 284
    .local v5, "bufferLengthToRead":I
    :goto_0
    new-array v4, v5, [B

    .line 288
    iget-object v8, v2, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    const/4 v9, 0x0

    invoke-virtual {v8, v4, v9, v5}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v6

    .line 292
    .local v6, "bytesRead":I
    iget-wide v8, v2, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->filePos:J

    int-to-long v10, v6

    add-long/2addr v8, v10

    iput-wide v8, v2, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->filePos:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v8, v4

    .line 301
    .end local v2    # "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    .end local v3    # "availableBufferLength":I
    .end local v5    # "bufferLengthToRead":I
    .end local v6    # "bytesRead":I
    :goto_1
    return-object v8

    .restart local v2    # "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    .restart local v3    # "availableBufferLength":I
    :cond_0
    move v5, p1

    .line 283
    goto :goto_0

    .line 294
    .end local v2    # "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    .end local v3    # "availableBufferLength":I
    :catch_0
    move-exception v7

    .line 296
    .local v7, "e":Ljava/lang/Exception;
    const/4 v8, 0x6

    invoke-static {v8}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 298
    const/4 v8, 0x0

    goto :goto_1
.end method

.method public static asset_setPosition(Ljava/lang/Object;JI)Z
    .locals 13
    .param p0, "fileObj"    # Ljava/lang/Object;
    .param p1, "offset"    # J
    .param p3, "origin"    # I

    .prologue
    .line 328
    move-object v1, p0

    check-cast v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;

    .line 331
    .local v1, "assetFileInfo":Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;
    const-wide/16 v8, 0x0

    cmp-long v8, p1, v8

    if-gez v8, :cond_0

    .line 333
    const/4 v8, 0x6

    invoke-static {v8}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 335
    const/4 v8, 0x0

    .line 435
    :goto_0
    return v8

    .line 339
    :cond_0
    packed-switch p3, :pswitch_data_0

    .line 404
    const/4 v8, 0x3

    invoke-static {v8}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 406
    const/4 v8, 0x0

    goto :goto_0

    .line 345
    :pswitch_0
    :try_start_0
    iget-object v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    invoke-virtual {v8}, Ljava/io/BufferedInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 358
    :try_start_1
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v8

    invoke-virtual {v8}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 359
    .local v0, "am":Landroid/content/res/AssetManager;
    new-instance v8, Ljava/io/BufferedInputStream;

    iget-object v9, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->relativePath:Ljava/lang/String;

    const/4 v10, 0x3

    invoke-virtual {v0, v9, v10}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;I)Ljava/io/InputStream;

    move-result-object v9

    const/16 v10, 0x2000

    invoke-direct {v8, v9, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    iput-object v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    .line 360
    const-wide/16 v8, 0x0

    iput-wide v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->filePos:J
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 409
    .end local v0    # "am":Landroid/content/res/AssetManager;
    :cond_1
    :pswitch_1
    const-wide/16 v8, 0x0

    cmp-long v8, p1, v8

    if-eqz v8, :cond_3

    .line 412
    const-wide/16 v6, 0x0

    .line 417
    .local v6, "skippedTotal":J
    :cond_2
    :try_start_2
    iget-object v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    sub-long v10, p1, v6

    invoke-virtual {v8, v10, v11}, Ljava/io/BufferedInputStream;->skip(J)J

    move-result-wide v4

    .line 418
    .local v4, "skipped":J
    add-long/2addr v6, v4

    .line 419
    iget-wide v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->filePos:J

    add-long/2addr v8, v4

    iput-wide v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->filePos:J

    .line 421
    cmp-long v8, v6, p1

    if-gez v8, :cond_3

    iget-object v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    invoke-virtual {v8}, Ljava/io/BufferedInputStream;->available()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    move-result v8

    if-nez v8, :cond_2

    .line 435
    .end local v4    # "skipped":J
    .end local v6    # "skippedTotal":J
    :cond_3
    const/4 v8, 0x1

    goto :goto_0

    .line 347
    :catch_0
    move-exception v3

    .line 350
    .local v3, "e":Ljava/lang/Exception;
    const/4 v8, 0x6

    invoke-static {v8}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 352
    const/4 v8, 0x0

    goto :goto_0

    .line 362
    .end local v3    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v3

    .line 365
    .restart local v3    # "e":Ljava/lang/Exception;
    const/4 v8, 0x6

    invoke-static {v8}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 367
    const/4 v8, 0x0

    goto :goto_0

    .line 384
    .end local v3    # "e":Ljava/lang/Exception;
    :pswitch_2
    :try_start_3
    iget-object v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    invoke-virtual {v8}, Ljava/io/BufferedInputStream;->available()I

    move-result v2

    .line 385
    .local v2, "bytesAvailable":I
    :goto_1
    if-eqz v2, :cond_1

    .line 387
    iget-object v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    int-to-long v10, v2

    invoke-virtual {v8, v10, v11}, Ljava/io/BufferedInputStream;->skip(J)J

    move-result-wide v4

    .line 388
    .restart local v4    # "skipped":J
    iget-wide v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->filePos:J

    add-long/2addr v8, v4

    iput-wide v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->filePos:J

    .line 391
    iget-object v8, v1, Lcom/qualcomm/ar/pl/FileTools$AssetFileInfo;->fileStream:Ljava/io/BufferedInputStream;

    invoke-virtual {v8}, Ljava/io/BufferedInputStream;->available()I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    move-result v2

    .line 392
    goto :goto_1

    .line 394
    .end local v2    # "bytesAvailable":I
    .end local v4    # "skipped":J
    :catch_2
    move-exception v3

    .line 396
    .restart local v3    # "e":Ljava/lang/Exception;
    const/4 v8, 0x6

    invoke-static {v8}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 398
    const/4 v8, 0x0

    goto :goto_0

    .line 423
    .end local v3    # "e":Ljava/lang/Exception;
    .restart local v6    # "skippedTotal":J
    :catch_3
    move-exception v3

    .line 425
    .restart local v3    # "e":Ljava/lang/Exception;
    const/4 v8, 0x6

    invoke-static {v8}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 428
    const/4 v8, 0x0

    goto/16 :goto_0

    .line 339
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public static getAbsolutePath(ILjava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "pathTypeIndex"    # I
    .param p1, "relativePath"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    const/4 v6, 0x6

    .line 73
    const/4 v0, 0x0

    .line 74
    .local v0, "basePath":Ljava/lang/String;
    packed-switch p0, :pswitch_data_0

    .line 118
    invoke-static {v6}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    .line 135
    :goto_0
    return-object v4

    .line 78
    :pswitch_0
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    .line 79
    .local v3, "fileDir":Ljava/io/File;
    if-nez v3, :cond_0

    .line 81
    invoke-static {v6}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 86
    :cond_0
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 125
    .end local v3    # "fileDir":Ljava/io/File;
    :goto_1
    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    .line 127
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2f

    if-eq v4, v5, :cond_1

    .line 129
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 131
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    move-object v4, v0

    .line 135
    goto :goto_0

    .line 92
    :pswitch_1
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    .line 93
    .local v1, "cacheDir":Ljava/io/File;
    if-nez v1, :cond_3

    .line 95
    invoke-static {v6}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 100
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 102
    goto :goto_1

    .line 106
    .end local v1    # "cacheDir":Ljava/io/File;
    :pswitch_2
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    .line 107
    .local v2, "externalStorageDir":Ljava/io/File;
    if-nez v2, :cond_4

    .line 109
    invoke-static {v6}, Lcom/qualcomm/ar/pl/SystemTools;->setSystemErrorCode(I)V

    goto :goto_0

    .line 113
    :cond_4
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 115
    goto :goto_1

    .line 74
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public static get_assetmanager()Landroid/content/res/AssetManager;
    .locals 1

    .prologue
    .line 181
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    return-object v0
.end method

.method public static mediastorage_checkPermission()Z
    .locals 5

    .prologue
    .line 154
    :try_start_0
    invoke-static {}, Lcom/qualcomm/ar/pl/SystemTools;->getActivityFromNative()Landroid/app/Activity;

    move-result-object v0

    .line 155
    .local v0, "activity":Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 157
    .local v2, "pm":Landroid/content/pm/PackageManager;
    const-string v3, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    .line 158
    .local v1, "isPermissionGranted":I
    if-nez v1, :cond_0

    .line 161
    const/4 v3, 0x1

    .line 173
    .end local v1    # "isPermissionGranted":I
    .end local v2    # "pm":Landroid/content/pm/PackageManager;
    :goto_0
    return v3

    .line 168
    :catch_0
    move-exception v3

    .line 173
    :cond_0
    const/4 v3, 0x0

    goto :goto_0
.end method

.method public static mediastorage_isAvailable()Z
    .locals 2

    .prologue
    .line 143
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 144
    .local v0, "state":Ljava/lang/String;
    const-string v1, "mounted"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "mounted_ro"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v1, 0x1

    :goto_0
    return v1

    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

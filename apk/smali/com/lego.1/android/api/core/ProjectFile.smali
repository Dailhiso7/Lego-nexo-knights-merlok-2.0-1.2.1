.class public Lcom/lego/android/api/core/ProjectFile;
.super Ljava/lang/Object;
.source "ProjectFile.java"


# instance fields
.field private contenttype:Ljava/lang/String;

.field private filedata:[B

.field private filename:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 1
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "contentType"    # Ljava/lang/String;
    .param p3, "fileData"    # [B

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const-string v0, ""

    iput-object v0, p0, Lcom/lego/android/api/core/ProjectFile;->contenttype:Ljava/lang/String;

    .line 6
    const-string v0, ""

    iput-object v0, p0, Lcom/lego/android/api/core/ProjectFile;->filename:Ljava/lang/String;

    .line 7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/lego/android/api/core/ProjectFile;->filedata:[B

    .line 10
    invoke-virtual {p0, p2}, Lcom/lego/android/api/core/ProjectFile;->setContenttype(Ljava/lang/String;)V

    .line 11
    invoke-virtual {p0, p1}, Lcom/lego/android/api/core/ProjectFile;->setFilename(Ljava/lang/String;)V

    .line 12
    invoke-virtual {p0, p3}, Lcom/lego/android/api/core/ProjectFile;->setFiledata([B)V

    .line 13
    return-void
.end method


# virtual methods
.method public getContenttype()Ljava/lang/String;
    .locals 1

    .prologue
    .line 16
    iget-object v0, p0, Lcom/lego/android/api/core/ProjectFile;->contenttype:Ljava/lang/String;

    return-object v0
.end method

.method public getFiledata()[B
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lcom/lego/android/api/core/ProjectFile;->filedata:[B

    return-object v0
.end method

.method public getFilename()Ljava/lang/String;
    .locals 1

    .prologue
    .line 24
    iget-object v0, p0, Lcom/lego/android/api/core/ProjectFile;->filename:Ljava/lang/String;

    return-object v0
.end method

.method public setContenttype(Ljava/lang/String;)V
    .locals 0
    .param p1, "contenttype"    # Ljava/lang/String;

    .prologue
    .line 20
    iput-object p1, p0, Lcom/lego/android/api/core/ProjectFile;->contenttype:Ljava/lang/String;

    .line 21
    return-void
.end method

.method public setFiledata([B)V
    .locals 0
    .param p1, "filedata"    # [B

    .prologue
    .line 36
    iput-object p1, p0, Lcom/lego/android/api/core/ProjectFile;->filedata:[B

    .line 37
    return-void
.end method

.method public setFilename(Ljava/lang/String;)V
    .locals 0
    .param p1, "filename"    # Ljava/lang/String;

    .prologue
    .line 28
    iput-object p1, p0, Lcom/lego/android/api/core/ProjectFile;->filename:Ljava/lang/String;

    .line 29
    return-void
.end method

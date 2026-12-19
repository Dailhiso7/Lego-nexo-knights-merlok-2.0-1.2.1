.class Lcom/iperceptions/iperceptionssdk/Project;
.super Ljava/lang/Object;
.source "Project.java"


# instance fields
.field public isCommentCard:Z

.field public projectId:I

.field public projectLanguageId:I


# direct methods
.method public constructor <init>(IIZ)V
    .locals 0
    .param p1, "projectId"    # I
    .param p2, "projectLanguageId"    # I
    .param p3, "isCommentCard"    # Z

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput p1, p0, Lcom/iperceptions/iperceptionssdk/Project;->projectId:I

    .line 11
    iput p2, p0, Lcom/iperceptions/iperceptionssdk/Project;->projectLanguageId:I

    .line 12
    iput-boolean p3, p0, Lcom/iperceptions/iperceptionssdk/Project;->isCommentCard:Z

    .line 13
    return-void
.end method

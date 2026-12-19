.class Lcom/qihoo/appstore/updatelib/DateTimeUtil$TimeOfDay;
.super Ljava/lang/Object;
.source "DateTimeUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qihoo/appstore/updatelib/DateTimeUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TimeOfDay"
.end annotation


# instance fields
.field hour:I

.field minute:I

.field second:I


# direct methods
.method constructor <init>(III)V
    .locals 0
    .param p1, "h"    # I
    .param p2, "m"    # I
    .param p3, "s"    # I

    .prologue
    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lcom/qihoo/appstore/updatelib/DateTimeUtil$TimeOfDay;->hour:I

    .line 44
    iput p2, p0, Lcom/qihoo/appstore/updatelib/DateTimeUtil$TimeOfDay;->minute:I

    .line 45
    iput p3, p0, Lcom/qihoo/appstore/updatelib/DateTimeUtil$TimeOfDay;->second:I

    .line 46
    return-void
.end method

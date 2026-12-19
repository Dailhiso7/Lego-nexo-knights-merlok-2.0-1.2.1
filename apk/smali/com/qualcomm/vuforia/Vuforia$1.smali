.class final Lcom/qualcomm/vuforia/Vuforia$1;
.super Lcom/qualcomm/vuforia/UpdateCallback;
.source "Vuforia.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qualcomm/vuforia/Vuforia;->registerLocalReference(Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;)Lcom/qualcomm/vuforia/UpdateCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 101
    invoke-direct {p0}, Lcom/qualcomm/vuforia/UpdateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public QCAR_onUpdate(Lcom/qualcomm/vuforia/State;)V
    .locals 1
    .param p1, "s"    # Lcom/qualcomm/vuforia/State;

    .prologue
    .line 104
    invoke-static {}, Lcom/qualcomm/vuforia/Vuforia;->access$000()Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qualcomm/vuforia/Vuforia$UpdateCallbackInterface;->QCAR_onUpdate(Lcom/qualcomm/vuforia/State;)V

    .line 117
    invoke-virtual {p1}, Lcom/qualcomm/vuforia/State;->delete()V

    .line 118
    return-void
.end method

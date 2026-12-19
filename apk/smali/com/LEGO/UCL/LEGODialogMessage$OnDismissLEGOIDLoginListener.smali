.class public Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;
.super Ljava/lang/Object;
.source "LEGODialogMessage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/LEGO/UCL/LEGODialogMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "OnDismissLEGOIDLoginListener"
.end annotation


# instance fields
.field private comm:Lcom/LEGO/UCL/LEGOIDCommLayer;

.field final synthetic this$0:Lcom/LEGO/UCL/LEGODialogMessage;


# direct methods
.method public constructor <init>(Lcom/LEGO/UCL/LEGODialogMessage;Lcom/LEGO/UCL/LEGOIDCommLayer;)V
    .locals 0
    .param p2, "comm"    # Lcom/LEGO/UCL/LEGOIDCommLayer;

    .prologue
    .line 177
    iput-object p1, p0, Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;->this$0:Lcom/LEGO/UCL/LEGODialogMessage;

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    iput-object p2, p0, Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;->comm:Lcom/LEGO/UCL/LEGOIDCommLayer;

    .line 179
    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1
    .param p1, "arg0"    # Landroid/content/DialogInterface;

    .prologue
    .line 182
    iget-object v0, p0, Lcom/LEGO/UCL/LEGODialogMessage$OnDismissLEGOIDLoginListener;->comm:Lcom/LEGO/UCL/LEGOIDCommLayer;

    invoke-virtual {v0}, Lcom/LEGO/UCL/LEGOIDCommLayer;->CloseWindows()V

    .line 183
    return-void
.end method

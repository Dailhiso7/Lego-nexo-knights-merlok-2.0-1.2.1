.class public final enum Lcom/LEGO/UCL/CALLBACK_TYPES;
.super Ljava/lang/Enum;
.source "CALLBACK_TYPES.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/LEGO/UCL/CALLBACK_TYPES;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CANCEL_ALL:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CANCEL_CURRENT_USER:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CANCEL_GENERIC_POST_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CANCEL_GET_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CANCEL_LOGIN:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CANCEL_LOG_OUT:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CANCEL_POST_FILE_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CANCEL_POST_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CANCEL_REGISTER_PROCESS:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CANCEL_SET_UP_ENDPOINT:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CURRENT_USER:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum CURRENT_USER_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field private static final synthetic ENUM$VALUES:[Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GENERIC_POST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GENERIC_POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GENERIC_POST_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GENERIC_WEB_VIEW_ERROR:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GENERIC_WEB_VIEW_LOAD_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GENERIC_WEB_VIEW_LOAD_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GET_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GET_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GET_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GET_TEXTS_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum GET_TEXTS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum LOG_IN_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum LOG_IN_FINISHED_LOAD:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum LOG_IN_JSON_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum LOG_IN_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum LOG_OUT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum LOG_OUT_JSON_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum NO_SESSION_ID:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum POST_FILE_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum POST_FILE_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum POST_FILE_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum POST_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum POST_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum REGISTER_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum REGISTER_FINISHED_LOAD:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum REGISTER_PROCESS_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum REGISTER_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum SESSION_ID_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum SET_UP_ENDPOINT_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum SET_UP_ENDPOINT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

.field public static final enum TYPES:Lcom/LEGO/UCL/CALLBACK_TYPES;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 5
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "LOG_IN_JSON_UPDATE"

    invoke-direct {v0, v1, v3}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_JSON_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 6
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "LOG_IN_FAILED"

    invoke-direct {v0, v1, v4}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 7
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CANCEL_LOGIN"

    invoke-direct {v0, v1, v5}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_LOGIN:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 9
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "REGISTER_COMPLETE"

    invoke-direct {v0, v1, v6}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 10
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "REGISTER_PROCESS_FAILED"

    invoke-direct {v0, v1, v7}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_PROCESS_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 11
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CANCEL_REGISTER_PROCESS"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_REGISTER_PROCESS:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 13
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "LOG_IN_STARTED"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 14
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "LOG_IN_FINISHED_LOAD"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_FINISHED_LOAD:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 15
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "REGISTER_STARTED"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 16
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "REGISTER_FINISHED_LOAD"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_FINISHED_LOAD:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 18
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "SET_UP_ENDPOINT_COMPLETE"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->SET_UP_ENDPOINT_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 19
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "SET_UP_ENDPOINT_FAILED"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->SET_UP_ENDPOINT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 20
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CANCEL_SET_UP_ENDPOINT"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_SET_UP_ENDPOINT:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 22
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "LOG_OUT_JSON_UPDATE"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_OUT_JSON_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 23
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "LOG_OUT_FAILED"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_OUT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 24
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CANCEL_LOG_OUT"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_LOG_OUT:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 26
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CURRENT_USER"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CURRENT_USER:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 27
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CURRENT_USER_FAILED"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CURRENT_USER_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 28
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CANCEL_CURRENT_USER"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_CURRENT_USER:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 30
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GET_REQUEST_UPDATE"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 31
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GET_REQUEST_FAILED"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 32
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GET_REQUEST_PROGRESS_UPDATE"

    const/16 v2, 0x15

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 33
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CANCEL_GET_REQUEST"

    const/16 v2, 0x16

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_GET_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 35
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "POST_REQUEST_UPDATE"

    const/16 v2, 0x17

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 36
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "POST_REQUEST_FAILED"

    const/16 v2, 0x18

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 37
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "POST_REQUEST_PROGRESS_UPDATE"

    const/16 v2, 0x19

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 38
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CANCEL_POST_REQUEST"

    const/16 v2, 0x1a

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_POST_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 40
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "POST_FILE_REQUEST_UPDATE"

    const/16 v2, 0x1b

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 41
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "POST_FILE_REQUEST_FAILED"

    const/16 v2, 0x1c

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 42
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "POST_FILE_REQUEST_PROGRESS_UPDATE"

    const/16 v2, 0x1d

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 43
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CANCEL_POST_FILE_REQUEST"

    const/16 v2, 0x1e

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_POST_FILE_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 45
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GENERIC_POST_REQUEST_UPDATE"

    const/16 v2, 0x1f

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 46
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GENERIC_POST_REQUEST_FAILED"

    const/16 v2, 0x20

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 47
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GENERIC_POST_PROGRESS_UPDATE"

    const/16 v2, 0x21

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 48
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CANCEL_GENERIC_POST_REQUEST"

    const/16 v2, 0x22

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_GENERIC_POST_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 50
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GENERIC_WEB_VIEW_LOAD_STARTED"

    const/16 v2, 0x23

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_WEB_VIEW_LOAD_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 51
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GENERIC_WEB_VIEW_LOAD_COMPLETE"

    const/16 v2, 0x24

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_WEB_VIEW_LOAD_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 52
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GENERIC_WEB_VIEW_ERROR"

    const/16 v2, 0x25

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_WEB_VIEW_ERROR:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 54
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GET_TEXTS_UPDATE"

    const/16 v2, 0x26

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_TEXTS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 55
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "GET_TEXTS_FAILED"

    const/16 v2, 0x27

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_TEXTS_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 57
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "SESSION_ID_UPDATE"

    const/16 v2, 0x28

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->SESSION_ID_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 58
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "NO_SESSION_ID"

    const/16 v2, 0x29

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->NO_SESSION_ID:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 60
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "CANCEL_ALL"

    const/16 v2, 0x2a

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_ALL:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 62
    new-instance v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    const-string v1, "TYPES"

    const/16 v2, 0x2b

    invoke-direct {v0, v1, v2}, Lcom/LEGO/UCL/CALLBACK_TYPES;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->TYPES:Lcom/LEGO/UCL/CALLBACK_TYPES;

    .line 3
    const/16 v0, 0x2c

    new-array v0, v0, [Lcom/LEGO/UCL/CALLBACK_TYPES;

    sget-object v1, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_JSON_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v1, v0, v3

    sget-object v1, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v1, v0, v4

    sget-object v1, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_LOGIN:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v1, v0, v5

    sget-object v1, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v1, v0, v6

    sget-object v1, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_PROCESS_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_REGISTER_PROCESS:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_IN_FINISHED_LOAD:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->REGISTER_FINISHED_LOAD:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->SET_UP_ENDPOINT_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->SET_UP_ENDPOINT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_SET_UP_ENDPOINT:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_OUT_JSON_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->LOG_OUT_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_LOG_OUT:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CURRENT_USER:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CURRENT_USER_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_CURRENT_USER:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x15

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x16

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_GET_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x17

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x18

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x19

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_POST_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->POST_FILE_REQUEST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_POST_FILE_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_REQUEST_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x20

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_REQUEST_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x21

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_POST_PROGRESS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x22

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_GENERIC_POST_REQUEST:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x23

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_WEB_VIEW_LOAD_STARTED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x24

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_WEB_VIEW_LOAD_COMPLETE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x25

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GENERIC_WEB_VIEW_ERROR:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x26

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_TEXTS_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x27

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->GET_TEXTS_FAILED:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x28

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->SESSION_ID_UPDATE:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x29

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->NO_SESSION_ID:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->CANCEL_ALL:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    sget-object v2, Lcom/LEGO/UCL/CALLBACK_TYPES;->TYPES:Lcom/LEGO/UCL/CALLBACK_TYPES;

    aput-object v2, v0, v1

    sput-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->ENUM$VALUES:[Lcom/LEGO/UCL/CALLBACK_TYPES;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/LEGO/UCL/CALLBACK_TYPES;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/LEGO/UCL/CALLBACK_TYPES;

    return-object v0
.end method

.method public static values()[Lcom/LEGO/UCL/CALLBACK_TYPES;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/LEGO/UCL/CALLBACK_TYPES;->ENUM$VALUES:[Lcom/LEGO/UCL/CALLBACK_TYPES;

    array-length v1, v0

    new-array v2, v1, [Lcom/LEGO/UCL/CALLBACK_TYPES;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

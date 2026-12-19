.class public Lcom/qihoo/appstore/updatelib/AppInfo;
.super Ljava/lang/Object;
.source "AppInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator",
            "<",
            "Lcom/qihoo/appstore/updatelib/AppInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public appStoreDownloadUrl:Ljava/lang/String;

.field public appstoreChannelName:Ljava/lang/String;

.field public downloadUrl:Ljava/lang/String;

.field public enableUpdateByAppstore:Z

.field public isGift:Z

.field public isNewVersion:Z

.field public isPatchUpdate:Z

.field public packageName:Ljava/lang/String;

.field public patchUpdateSize:J

.field public size:J

.field public updateComment:Ljava/lang/String;

.field public versioName:Ljava/lang/String;

.field public versionCode:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 108
    new-instance v0, Lcom/qihoo/appstore/updatelib/AppInfo$1;

    invoke-direct {v0}, Lcom/qihoo/appstore/updatelib/AppInfo$1;-><init>()V

    sput-object v0, Lcom/qihoo/appstore/updatelib/AppInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const-wide/16 v0, 0x0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-boolean v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    .line 14
    iput-wide v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versionCode:J

    .line 18
    iput-boolean v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isPatchUpdate:Z

    .line 20
    iput-wide v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->size:J

    .line 22
    iput-wide v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->patchUpdateSize:J

    .line 34
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->enableUpdateByAppstore:Z

    .line 39
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 6
    .param p1, "source"    # Landroid/os/Parcel;

    .prologue
    const-wide/16 v4, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-boolean v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    .line 14
    iput-wide v4, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versionCode:J

    .line 18
    iput-boolean v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isPatchUpdate:Z

    .line 20
    iput-wide v4, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->size:J

    .line 22
    iput-wide v4, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->patchUpdateSize:J

    .line 34
    iput-boolean v1, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->enableUpdateByAppstore:Z

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versionCode:J

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v1, :cond_1

    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isPatchUpdate:Z

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->size:J

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->patchUpdateSize:J

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->updateComment:Ljava/lang/String;

    .line 96
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versioName:Ljava/lang/String;

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->downloadUrl:Ljava/lang/String;

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appStoreDownloadUrl:Ljava/lang/String;

    .line 101
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appstoreChannelName:Ljava/lang/String;

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v1, :cond_2

    move v0, v1

    :goto_2
    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->enableUpdateByAppstore:Z

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v1, :cond_3

    :goto_3
    iput-boolean v1, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isGift:Z

    .line 106
    return-void

    :cond_0
    move v0, v2

    .line 90
    goto :goto_0

    :cond_1
    move v0, v2

    .line 92
    goto :goto_1

    :cond_2
    move v0, v2

    .line 103
    goto :goto_2

    :cond_3
    move v1, v2

    .line 105
    goto :goto_3
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/qihoo/appstore/updatelib/AppInfo$1;)V
    .locals 0
    .param p1, "x0"    # Landroid/os/Parcel;
    .param p2, "x1"    # Lcom/qihoo/appstore/updatelib/AppInfo$1;

    .prologue
    .line 10
    invoke-direct {p0, p1}, Lcom/qihoo/appstore/updatelib/AppInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 5
    .param p1, "json"    # Lorg/json/JSONObject;

    .prologue
    const/4 v4, 0x0

    const-wide/16 v2, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-boolean v1, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    .line 14
    iput-wide v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versionCode:J

    .line 18
    iput-boolean v1, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isPatchUpdate:Z

    .line 20
    iput-wide v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->size:J

    .line 22
    iput-wide v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->patchUpdateSize:J

    .line 34
    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->enableUpdateByAppstore:Z

    .line 42
    const-string v2, "new_version"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    .line 43
    const-string v2, "version_code"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versionCode:J

    .line 44
    const-string v2, "save_update"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isPatchUpdate:Z

    .line 45
    const-string v2, "size"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->size:J

    .line 46
    const-string v2, "save_size"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->patchUpdateSize:J

    .line 47
    const-string v2, "update_txt"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->updateComment:Ljava/lang/String;

    .line 48
    const-string v2, "version_name"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versioName:Ljava/lang/String;

    .line 49
    const-string v2, "download_url"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->downloadUrl:Ljava/lang/String;

    .line 50
    const-string v2, "appstore_download_url"

    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appStoreDownloadUrl:Ljava/lang/String;

    .line 51
    const-string v2, "appstore_channel_name"

    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appstoreChannelName:Ljava/lang/String;

    .line 53
    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appStoreDownloadUrl:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 54
    const-string v2, "http://openbox.mobilem.360.cn/channel/getUrl?src=310000&app=zs"

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appStoreDownloadUrl:Ljava/lang/String;

    .line 57
    :cond_0
    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appstoreChannelName:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 58
    const-string v2, "310000"

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appstoreChannelName:Ljava/lang/String;

    .line 60
    :cond_1
    const-string v2, "enable_update_by_appstore"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->enableUpdateByAppstore:Z

    .line 62
    const-string v2, "hongbao"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_2

    :goto_0
    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isGift:Z

    .line 63
    return-void

    :cond_2
    move v0, v1

    .line 62
    goto :goto_0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .prologue
    .line 67
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AppInfo["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 123
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\n\tisNewVersion:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 124
    const-string v1, "\n\t,versionCode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versionCode:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 125
    const-string v1, "\n\t,isPatchUpdate:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isPatchUpdate:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 126
    const-string v1, "\n\t,size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->size:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 127
    const-string v1, "\n\t,patchUpdateSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->patchUpdateSize:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 128
    const-string v1, "\n\t,updateComment:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->updateComment:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    const-string v1, "\n\t,versioName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versioName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    const-string v1, "\n\t,downloadUrl:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->downloadUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    const-string v1, "\n\t,packageName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    const-string v1, "\n\t,appStoreDownloadUrl:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appStoreDownloadUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    const-string v1, "\n\t,appstoreChannelName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appstoreChannelName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    const-string v1, "\n\t,enableUpdateByAppstore:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->enableUpdateByAppstore:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 135
    const-string v1, "\n\t]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 6
    .param p1, "dst"    # Landroid/os/Parcel;
    .param p2, "flag"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 72
    iget-boolean v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isNewVersion:Z

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 73
    iget-wide v4, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versionCode:J

    invoke-virtual {p1, v4, v5}, Landroid/os/Parcel;->writeLong(J)V

    .line 74
    iget-boolean v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isPatchUpdate:Z

    if-eqz v0, :cond_1

    move v0, v1

    :goto_1
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 75
    iget-wide v4, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->size:J

    invoke-virtual {p1, v4, v5}, Landroid/os/Parcel;->writeLong(J)V

    .line 76
    iget-wide v4, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->patchUpdateSize:J

    invoke-virtual {p1, v4, v5}, Landroid/os/Parcel;->writeLong(J)V

    .line 77
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->updateComment:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 78
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->versioName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 79
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->downloadUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 81
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 82
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appStoreDownloadUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 83
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->appstoreChannelName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 85
    iget-boolean v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->enableUpdateByAppstore:Z

    if-eqz v0, :cond_2

    move v0, v1

    :goto_2
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 86
    iget-boolean v0, p0, Lcom/qihoo/appstore/updatelib/AppInfo;->isGift:Z

    if-eqz v0, :cond_3

    :goto_3
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 87
    return-void

    :cond_0
    move v0, v2

    .line 72
    goto :goto_0

    :cond_1
    move v0, v2

    .line 74
    goto :goto_1

    :cond_2
    move v0, v2

    .line 85
    goto :goto_2

    :cond_3
    move v1, v2

    .line 86
    goto :goto_3
.end method

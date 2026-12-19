.class Lcom/qihoo/appstore/updatelib/DownloadInfo;
.super Ljava/lang/Object;
.source "DownloadInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator",
            "<",
            "Lcom/qihoo/appstore/updatelib/DownloadInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field autoInstall:Z

.field autoInstallAndOpen:Z

.field downloadUrl:Ljava/lang/String;

.field file:Ljava/lang/String;

.field packageName:Ljava/lang/String;

.field showNotification:Z

.field title:Ljava/lang/String;

.field updateInfo:Lcom/qihoo/appstore/updatelib/AppInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 89
    new-instance v0, Lcom/qihoo/appstore/updatelib/DownloadInfo$1;

    invoke-direct {v0}, Lcom/qihoo/appstore/updatelib/DownloadInfo$1;-><init>()V

    sput-object v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    .line 30
    iput-boolean v1, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstall:Z

    .line 33
    iput-boolean v1, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    .line 36
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "info"    # Lcom/qihoo/appstore/updatelib/AppInfo;

    .prologue
    const/4 v3, 0x0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    .line 30
    iput-boolean v3, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstall:Z

    .line 33
    iput-boolean v3, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    .line 39
    iget-object v2, p2, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->packageName:Ljava/lang/String;

    .line 40
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 42
    .local v1, "pm":Landroid/content/pm/PackageManager;
    :try_start_0
    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->packageName:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 43
    .local v0, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->title:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    .end local v0    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    :goto_0
    iget-object v2, p2, Lcom/qihoo/appstore/updatelib/AppInfo;->downloadUrl:Ljava/lang/String;

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->downloadUrl:Ljava/lang/String;

    .line 47
    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->downloadUrl:Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/qihoo/appstore/updatelib/Utils;->appendParams(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->downloadUrl:Ljava/lang/String;

    .line 48
    iget-object v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->downloadUrl:Ljava/lang/String;

    iget-object v3, p2, Lcom/qihoo/appstore/updatelib/AppInfo;->packageName:Ljava/lang/String;

    invoke-static {p1, v2, v3}, Lcom/qihoo/appstore/updatelib/Utils;->getUpdateFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->updateInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    .line 50
    return-void

    .line 44
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method constructor <init>(Landroid/os/Parcel;)V
    .locals 3
    .param p1, "source"    # Landroid/os/Parcel;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-boolean v1, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    .line 30
    iput-boolean v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstall:Z

    .line 33
    iput-boolean v2, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->title:Ljava/lang/String;

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->downloadUrl:Ljava/lang/String;

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->packageName:Ljava/lang/String;

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v1, :cond_1

    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstall:Z

    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v1, :cond_2

    :goto_2
    iput-boolean v1, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    .line 69
    const-class v0, Lcom/qihoo/appstore/updatelib/AppInfo;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/qihoo/appstore/updatelib/AppInfo;

    iput-object v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->updateInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    .line 70
    return-void

    :cond_0
    move v0, v2

    .line 66
    goto :goto_0

    :cond_1
    move v0, v2

    .line 67
    goto :goto_1

    :cond_2
    move v1, v2

    .line 68
    goto :goto_2
.end method

.method static createAppStoreDownloadInfo(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)Lcom/qihoo/appstore/updatelib/DownloadInfo;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "updateInfo"    # Lcom/qihoo/appstore/updatelib/AppInfo;

    .prologue
    .line 53
    new-instance v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;

    invoke-direct {v0, p0, p1}, Lcom/qihoo/appstore/updatelib/DownloadInfo;-><init>(Landroid/content/Context;Lcom/qihoo/appstore/updatelib/AppInfo;)V

    .line 54
    .local v0, "info":Lcom/qihoo/appstore/updatelib/DownloadInfo;
    iget-object v1, p1, Lcom/qihoo/appstore/updatelib/AppInfo;->appStoreDownloadUrl:Ljava/lang/String;

    iput-object v1, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->downloadUrl:Ljava/lang/String;

    .line 55
    const-string v1, "appstore_title"

    invoke-static {p0, v1}, Lcom/qihoo/appstore/updatelib/RHelper;->getString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->title:Ljava/lang/String;

    .line 56
    const-string v1, "com.qihoo.appstore"

    iput-object v1, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->packageName:Ljava/lang/String;

    .line 57
    iget-object v1, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->downloadUrl:Ljava/lang/String;

    iget-object v2, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->packageName:Ljava/lang/String;

    invoke-static {p0, v1, v2}, Lcom/qihoo/appstore/updatelib/Utils;->getUpdateFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    .line 58
    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .prologue
    .line 86
    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 3
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 74
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->title:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 75
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->downloadUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 76
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->file:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 77
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 78
    iget-boolean v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->showNotification:Z

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 79
    iget-boolean v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstall:Z

    if-eqz v0, :cond_1

    move v0, v1

    :goto_1
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 80
    iget-boolean v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->autoInstallAndOpen:Z

    if-eqz v0, :cond_2

    :goto_2
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 81
    iget-object v0, p0, Lcom/qihoo/appstore/updatelib/DownloadInfo;->updateInfo:Lcom/qihoo/appstore/updatelib/AppInfo;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 82
    return-void

    :cond_0
    move v0, v2

    .line 78
    goto :goto_0

    :cond_1
    move v0, v2

    .line 79
    goto :goto_1

    :cond_2
    move v1, v2

    .line 80
    goto :goto_2
.end method

.class public Lcom/qualcomm/vuforia/Renderer;
.super Ljava/lang/Object;
.source "Renderer.java"


# static fields
.field private static sState:Lcom/qualcomm/vuforia/State;

.field private static final sStateMutex:Ljava/lang/Object;


# instance fields
.field protected swigCMemOwn:Z

.field private swigCPtr:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 40
    const/4 v0, 0x0

    sput-object v0, Lcom/qualcomm/vuforia/Renderer;->sState:Lcom/qualcomm/vuforia/State;

    .line 41
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/qualcomm/vuforia/Renderer;->sStateMutex:Ljava/lang/Object;

    return-void
.end method

.method protected constructor <init>(JZ)V
    .locals 1
    .param p1, "cPtr"    # J
    .param p3, "cMemoryOwn"    # Z

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-boolean p3, p0, Lcom/qualcomm/vuforia/Renderer;->swigCMemOwn:Z

    .line 17
    iput-wide p1, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    .line 18
    return-void
.end method

.method protected static getCPtr(Lcom/qualcomm/vuforia/Renderer;)J
    .locals 2
    .param p0, "obj"    # Lcom/qualcomm/vuforia/Renderer;

    .prologue
    .line 21
    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    goto :goto_0
.end method

.method public static getInstance()Lcom/qualcomm/vuforia/Renderer;
    .locals 4

    .prologue
    .line 51
    invoke-static {}, Lcom/qualcomm/vuforia/Vuforia;->wasInitializedJava()Z

    move-result v0

    if-nez v0, :cond_0

    .line 52
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Use of the Java Vuforia APIs requires initalization via the com.qualcomm.vuforia.Vuforia class"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 53
    :cond_0
    new-instance v0, Lcom/qualcomm/vuforia/Renderer;

    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_getInstance()J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/Renderer;-><init>(JZ)V

    return-object v0
.end method


# virtual methods
.method public begin()Lcom/qualcomm/vuforia/State;
    .locals 5

    .prologue
    .line 57
    sget-object v1, Lcom/qualcomm/vuforia/Renderer;->sStateMutex:Ljava/lang/Object;

    monitor-enter v1

    .line 59
    :try_start_0
    sget-object v0, Lcom/qualcomm/vuforia/Renderer;->sState:Lcom/qualcomm/vuforia/State;

    if-eqz v0, :cond_0

    .line 60
    sget-object v0, Lcom/qualcomm/vuforia/Renderer;->sState:Lcom/qualcomm/vuforia/State;

    invoke-virtual {v0}, Lcom/qualcomm/vuforia/State;->delete()V

    .line 61
    :cond_0
    new-instance v0, Lcom/qualcomm/vuforia/State;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_begin__SWIG_0(JLcom/qualcomm/vuforia/Renderer;)J

    move-result-wide v2

    const/4 v4, 0x1

    invoke-direct {v0, v2, v3, v4}, Lcom/qualcomm/vuforia/State;-><init>(JZ)V

    sput-object v0, Lcom/qualcomm/vuforia/Renderer;->sState:Lcom/qualcomm/vuforia/State;

    .line 62
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    sget-object v0, Lcom/qualcomm/vuforia/Renderer;->sState:Lcom/qualcomm/vuforia/State;

    return-object v0

    .line 62
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public begin(Lcom/qualcomm/vuforia/State;)V
    .locals 6
    .param p1, "state"    # Lcom/qualcomm/vuforia/State;

    .prologue
    .line 67
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/State;->getCPtr(Lcom/qualcomm/vuforia/State;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_begin__SWIG_1(JLcom/qualcomm/vuforia/Renderer;JLcom/qualcomm/vuforia/State;)V

    .line 68
    return-void
.end method

.method public bindVideoBackground(I)Z
    .locals 2
    .param p1, "unit"    # I

    .prologue
    .line 87
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_bindVideoBackground(JLcom/qualcomm/vuforia/Renderer;I)Z

    move-result v0

    return v0
.end method

.method protected declared-synchronized delete()V
    .locals 4

    .prologue
    const-wide/16 v2, 0x0

    .line 29
    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    .line 31
    iget-boolean v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCMemOwn:Z

    if-eqz v0, :cond_0

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCMemOwn:Z

    .line 34
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {v0, v1}, Lcom/qualcomm/vuforia/VuforiaJNI;->delete_Renderer(J)V

    .line 36
    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    :cond_1
    monitor-exit p0

    return-void

    .line 29
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public drawVideoBackground()Z
    .locals 2

    .prologue
    .line 71
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_drawVideoBackground(JLcom/qualcomm/vuforia/Renderer;)Z

    move-result v0

    return v0
.end method

.method public end()V
    .locals 2

    .prologue
    .line 75
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {v0, v1, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_end(JLcom/qualcomm/vuforia/Renderer;)V

    .line 76
    sget-object v1, Lcom/qualcomm/vuforia/Renderer;->sStateMutex:Ljava/lang/Object;

    monitor-enter v1

    .line 78
    :try_start_0
    sget-object v0, Lcom/qualcomm/vuforia/Renderer;->sState:Lcom/qualcomm/vuforia/State;

    if-eqz v0, :cond_0

    .line 80
    sget-object v0, Lcom/qualcomm/vuforia/Renderer;->sState:Lcom/qualcomm/vuforia/State;

    invoke-virtual {v0}, Lcom/qualcomm/vuforia/State;->delete()V

    .line 81
    const/4 v0, 0x0

    sput-object v0, Lcom/qualcomm/vuforia/Renderer;->sState:Lcom/qualcomm/vuforia/State;

    .line 83
    :cond_0
    monitor-exit v1

    .line 84
    return-void

    .line 83
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 44
    const/4 v0, 0x0

    .line 45
    .local v0, "equal":Z
    instance-of v1, p1, Lcom/qualcomm/vuforia/Renderer;

    if-eqz v1, :cond_0

    .line 46
    check-cast p1, Lcom/qualcomm/vuforia/Renderer;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-wide v2, p1, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    iget-wide v4, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_1

    const/4 v0, 0x1

    .line 47
    :cond_0
    :goto_0
    return v0

    .line 46
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected finalize()V
    .locals 0

    .prologue
    .line 25
    invoke-virtual {p0}, Lcom/qualcomm/vuforia/Renderer;->delete()V

    .line 26
    return-void
.end method

.method public getVideoBackgroundConfig()Lcom/qualcomm/vuforia/VideoBackgroundConfig;
    .locals 4

    .prologue
    .line 95
    new-instance v0, Lcom/qualcomm/vuforia/VideoBackgroundConfig;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_getVideoBackgroundConfig(JLcom/qualcomm/vuforia/Renderer;)J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/VideoBackgroundConfig;-><init>(JZ)V

    return-object v0
.end method

.method public getVideoBackgroundTextureInfo()Lcom/qualcomm/vuforia/VideoBackgroundTextureInfo;
    .locals 4

    .prologue
    .line 99
    new-instance v0, Lcom/qualcomm/vuforia/VideoBackgroundTextureInfo;

    iget-wide v2, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {v2, v3, p0}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_getVideoBackgroundTextureInfo(JLcom/qualcomm/vuforia/Renderer;)J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/qualcomm/vuforia/VideoBackgroundTextureInfo;-><init>(JZ)V

    return-object v0
.end method

.method public setARProjection(FF)V
    .locals 2
    .param p1, "nearPlane"    # F
    .param p2, "farPlane"    # F

    .prologue
    .line 107
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_setARProjection(JLcom/qualcomm/vuforia/Renderer;FF)V

    .line 108
    return-void
.end method

.method public setVideoBackgroundConfig(Lcom/qualcomm/vuforia/VideoBackgroundConfig;)V
    .locals 6
    .param p1, "cfg"    # Lcom/qualcomm/vuforia/VideoBackgroundConfig;

    .prologue
    .line 91
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {p1}, Lcom/qualcomm/vuforia/VideoBackgroundConfig;->getCPtr(Lcom/qualcomm/vuforia/VideoBackgroundConfig;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_setVideoBackgroundConfig(JLcom/qualcomm/vuforia/Renderer;JLcom/qualcomm/vuforia/VideoBackgroundConfig;)V

    .line 92
    return-void
.end method

.method public setVideoBackgroundTextureID(I)Z
    .locals 2
    .param p1, "textureID"    # I

    .prologue
    .line 103
    iget-wide v0, p0, Lcom/qualcomm/vuforia/Renderer;->swigCPtr:J

    invoke-static {v0, v1, p0, p1}, Lcom/qualcomm/vuforia/VuforiaJNI;->Renderer_setVideoBackgroundTextureID(JLcom/qualcomm/vuforia/Renderer;I)Z

    move-result v0

    return v0
.end method

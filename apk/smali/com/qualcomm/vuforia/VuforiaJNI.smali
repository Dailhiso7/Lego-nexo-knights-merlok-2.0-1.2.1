.class Lcom/qualcomm/vuforia/VuforiaJNI;
.super Ljava/lang/Object;
.source "VuforiaJNI.java"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 35
    const-string v0, "Vuforia"

    invoke-static {v0}, Lcom/qualcomm/vuforia/VuforiaJNI;->loadLibrary(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 36
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 562
    :cond_0
    invoke-static {}, Lcom/qualcomm/vuforia/VuforiaJNI;->swig_module_init()V

    .line 563
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final native Area_getType(JLcom/qualcomm/vuforia/Area;)I
.end method

.method public static final native Box3D_getMaximumPosition(JLcom/qualcomm/vuforia/Box3D;)J
.end method

.method public static final native Box3D_getMinimumPosition(JLcom/qualcomm/vuforia/Box3D;)J
.end method

.method public static final native CameraCalibration_getDistortionParameters(JLcom/qualcomm/vuforia/CameraCalibration;)J
.end method

.method public static final native CameraCalibration_getFocalLength(JLcom/qualcomm/vuforia/CameraCalibration;)J
.end method

.method public static final native CameraCalibration_getPrincipalPoint(JLcom/qualcomm/vuforia/CameraCalibration;)J
.end method

.method public static final native CameraCalibration_getSize(JLcom/qualcomm/vuforia/CameraCalibration;)J
.end method

.method public static final native CameraDevice_deinit(JLcom/qualcomm/vuforia/CameraDevice;)Z
.end method

.method public static final native CameraDevice_getCameraCalibration(JLcom/qualcomm/vuforia/CameraDevice;)J
.end method

.method public static final native CameraDevice_getInstance()J
.end method

.method public static final native CameraDevice_getNumVideoModes(JLcom/qualcomm/vuforia/CameraDevice;)I
.end method

.method public static final native CameraDevice_getVideoMode(JLcom/qualcomm/vuforia/CameraDevice;I)J
.end method

.method public static final native CameraDevice_init__SWIG_0(JLcom/qualcomm/vuforia/CameraDevice;I)Z
.end method

.method public static final native CameraDevice_init__SWIG_1(JLcom/qualcomm/vuforia/CameraDevice;)Z
.end method

.method public static final native CameraDevice_selectVideoMode(JLcom/qualcomm/vuforia/CameraDevice;I)Z
.end method

.method public static final native CameraDevice_setFlashTorchMode(JLcom/qualcomm/vuforia/CameraDevice;Z)Z
.end method

.method public static final native CameraDevice_setFocusMode(JLcom/qualcomm/vuforia/CameraDevice;I)Z
.end method

.method public static final native CameraDevice_start(JLcom/qualcomm/vuforia/CameraDevice;)Z
.end method

.method public static final native CameraDevice_stop(JLcom/qualcomm/vuforia/CameraDevice;)Z
.end method

.method public static final native CylinderTargetResult_SWIGUpcast(J)J
.end method

.method public static final native CylinderTargetResult_getClassType()J
.end method

.method public static final native CylinderTargetResult_getTrackable(JLcom/qualcomm/vuforia/CylinderTargetResult;)J
.end method

.method public static final native CylinderTarget_SWIGUpcast(J)J
.end method

.method public static final native CylinderTarget_getBottomDiameter(JLcom/qualcomm/vuforia/CylinderTarget;)F
.end method

.method public static final native CylinderTarget_getClassType()J
.end method

.method public static final native CylinderTarget_getSideLength(JLcom/qualcomm/vuforia/CylinderTarget;)F
.end method

.method public static final native CylinderTarget_getTopDiameter(JLcom/qualcomm/vuforia/CylinderTarget;)F
.end method

.method public static final native CylinderTarget_setBottomDiameter(JLcom/qualcomm/vuforia/CylinderTarget;F)Z
.end method

.method public static final native CylinderTarget_setSideLength(JLcom/qualcomm/vuforia/CylinderTarget;F)Z
.end method

.method public static final native CylinderTarget_setTopDiameter(JLcom/qualcomm/vuforia/CylinderTarget;F)Z
.end method

.method public static final native DataSet_createMultiTarget(JLcom/qualcomm/vuforia/DataSet;Ljava/lang/String;)J
.end method

.method public static final native DataSet_createTrackable(JLcom/qualcomm/vuforia/DataSet;JLcom/qualcomm/vuforia/TrackableSource;)J
.end method

.method public static final native DataSet_destroy(JLcom/qualcomm/vuforia/DataSet;JLcom/qualcomm/vuforia/Trackable;)Z
.end method

.method public static final native DataSet_exists(Ljava/lang/String;I)Z
.end method

.method public static final native DataSet_getNumTrackables(JLcom/qualcomm/vuforia/DataSet;)I
.end method

.method public static final native DataSet_getTrackable(JLcom/qualcomm/vuforia/DataSet;I)J
.end method

.method public static final native DataSet_hasReachedTrackableLimit(JLcom/qualcomm/vuforia/DataSet;)Z
.end method

.method public static final native DataSet_isActive(JLcom/qualcomm/vuforia/DataSet;)Z
.end method

.method public static final native DataSet_load(JLcom/qualcomm/vuforia/DataSet;Ljava/lang/String;I)Z
.end method

.method public static final native EyewearCalibrationProfileManager_clearProfile(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;I)Z
.end method

.method public static final native EyewearCalibrationProfileManager_getActiveProfile(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;)I
.end method

.method public static final native EyewearCalibrationProfileManager_getMaxCount(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;)I
.end method

.method public static final native EyewearCalibrationProfileManager_getProfileName(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;I)[S
.end method

.method public static final native EyewearCalibrationProfileManager_getProjectionMatrix(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;II)J
.end method

.method public static final native EyewearCalibrationProfileManager_getUsedCount(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;)I
.end method

.method public static final native EyewearCalibrationProfileManager_isProfileUsed(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;I)Z
.end method

.method public static final native EyewearCalibrationProfileManager_setActiveProfile(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;I)Z
.end method

.method public static final native EyewearCalibrationProfileManager_setProfileName(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;I[S)Z
.end method

.method public static final native EyewearCalibrationProfileManager_setProjectionMatrix(JLcom/qualcomm/vuforia/EyewearCalibrationProfileManager;IIJLcom/qualcomm/vuforia/Matrix44F;)Z
.end method

.method public static final native EyewearCalibrationReading_CenterX_get(JLcom/qualcomm/vuforia/EyewearCalibrationReading;)F
.end method

.method public static final native EyewearCalibrationReading_CenterX_set(JLcom/qualcomm/vuforia/EyewearCalibrationReading;F)V
.end method

.method public static final native EyewearCalibrationReading_CenterY_get(JLcom/qualcomm/vuforia/EyewearCalibrationReading;)F
.end method

.method public static final native EyewearCalibrationReading_CenterY_set(JLcom/qualcomm/vuforia/EyewearCalibrationReading;F)V
.end method

.method public static final native EyewearCalibrationReading_Pose_get(JLcom/qualcomm/vuforia/EyewearCalibrationReading;)J
.end method

.method public static final native EyewearCalibrationReading_Pose_set(JLcom/qualcomm/vuforia/EyewearCalibrationReading;JLcom/qualcomm/vuforia/Matrix34F;)V
.end method

.method public static final native EyewearCalibrationReading_Scale_get(JLcom/qualcomm/vuforia/EyewearCalibrationReading;)F
.end method

.method public static final native EyewearCalibrationReading_Scale_set(JLcom/qualcomm/vuforia/EyewearCalibrationReading;F)V
.end method

.method public static final native EyewearUserCalibrator_getMaxScaleHint(JLcom/qualcomm/vuforia/EyewearUserCalibrator;)F
.end method

.method public static final native EyewearUserCalibrator_getMinScaleHint(JLcom/qualcomm/vuforia/EyewearUserCalibrator;)F
.end method

.method public static final native EyewearUserCalibrator_getProjectionMatrix(JLcom/qualcomm/vuforia/EyewearUserCalibrator;[JIJLcom/qualcomm/vuforia/Matrix44F;)Z
.end method

.method public static final native EyewearUserCalibrator_init(JLcom/qualcomm/vuforia/EyewearUserCalibrator;IIII)Z
.end method

.method public static final native EyewearUserCalibrator_isStereoStretched(JLcom/qualcomm/vuforia/EyewearUserCalibrator;)Z
.end method

.method public static final native Eyewear_getCalibrator(JLcom/qualcomm/vuforia/Eyewear;)J
.end method

.method public static final native Eyewear_getDefaultSceneScale(JLcom/qualcomm/vuforia/Eyewear;)F
.end method

.method public static final native Eyewear_getInstance()J
.end method

.method public static final native Eyewear_getOrthographicProjectionMatrix(JLcom/qualcomm/vuforia/Eyewear;)J
.end method

.method public static final native Eyewear_getProfileManager(JLcom/qualcomm/vuforia/Eyewear;)J
.end method

.method public static final native Eyewear_getProjectionMatrix__SWIG_0(JLcom/qualcomm/vuforia/Eyewear;II)J
.end method

.method public static final native Eyewear_getProjectionMatrix__SWIG_1(JLcom/qualcomm/vuforia/Eyewear;I)J
.end method

.method public static final native Eyewear_getScreenOrientation(JLcom/qualcomm/vuforia/Eyewear;)I
.end method

.method public static final native Eyewear_isPredictiveTrackingEnabled(JLcom/qualcomm/vuforia/Eyewear;)Z
.end method

.method public static final native Eyewear_isSeeThru(JLcom/qualcomm/vuforia/Eyewear;)Z
.end method

.method public static final native Eyewear_isStereoCapable(JLcom/qualcomm/vuforia/Eyewear;)Z
.end method

.method public static final native Eyewear_isStereoEnabled(JLcom/qualcomm/vuforia/Eyewear;)Z
.end method

.method public static final native Eyewear_isStereoGLOnly(JLcom/qualcomm/vuforia/Eyewear;)Z
.end method

.method public static final native Eyewear_isSupportedDeviceDetected(JLcom/qualcomm/vuforia/Eyewear;)Z
.end method

.method public static final native Eyewear_setPredictiveTracking(JLcom/qualcomm/vuforia/Eyewear;Z)Z
.end method

.method public static final native Eyewear_setStereo(JLcom/qualcomm/vuforia/Eyewear;Z)Z
.end method

.method public static final native Frame_getImage(JLcom/qualcomm/vuforia/Frame;I)J
.end method

.method public static final native Frame_getIndex(JLcom/qualcomm/vuforia/Frame;)I
.end method

.method public static final native Frame_getNumImages(JLcom/qualcomm/vuforia/Frame;)J
.end method

.method public static final native Frame_getTimeStamp(JLcom/qualcomm/vuforia/Frame;)D
.end method

.method public static final native ImageTargetBuilder_build(JLcom/qualcomm/vuforia/ImageTargetBuilder;Ljava/lang/String;F)Z
.end method

.method public static final native ImageTargetBuilder_getFrameQuality(JLcom/qualcomm/vuforia/ImageTargetBuilder;)I
.end method

.method public static final native ImageTargetBuilder_getTrackableSource(JLcom/qualcomm/vuforia/ImageTargetBuilder;)J
.end method

.method public static final native ImageTargetBuilder_startScan(JLcom/qualcomm/vuforia/ImageTargetBuilder;)V
.end method

.method public static final native ImageTargetBuilder_stopScan(JLcom/qualcomm/vuforia/ImageTargetBuilder;)V
.end method

.method public static final native ImageTargetResult_SWIGUpcast(J)J
.end method

.method public static final native ImageTargetResult_getClassType()J
.end method

.method public static final native ImageTargetResult_getNumVirtualButtons(JLcom/qualcomm/vuforia/ImageTargetResult;)I
.end method

.method public static final native ImageTargetResult_getTrackable(JLcom/qualcomm/vuforia/ImageTargetResult;)J
.end method

.method public static final native ImageTargetResult_getVirtualButtonResult__SWIG_0(JLcom/qualcomm/vuforia/ImageTargetResult;I)J
.end method

.method public static final native ImageTargetResult_getVirtualButtonResult__SWIG_1(JLcom/qualcomm/vuforia/ImageTargetResult;Ljava/lang/String;)J
.end method

.method public static final native ImageTarget_SWIGUpcast(J)J
.end method

.method public static final native ImageTarget_createVirtualButton(JLcom/qualcomm/vuforia/ImageTarget;Ljava/lang/String;JLcom/qualcomm/vuforia/Area;)J
.end method

.method public static final native ImageTarget_destroyVirtualButton(JLcom/qualcomm/vuforia/ImageTarget;JLcom/qualcomm/vuforia/VirtualButton;)Z
.end method

.method public static final native ImageTarget_getClassType()J
.end method

.method public static final native ImageTarget_getMetaData(JLcom/qualcomm/vuforia/ImageTarget;)Ljava/lang/String;
.end method

.method public static final native ImageTarget_getNumVirtualButtons(JLcom/qualcomm/vuforia/ImageTarget;)I
.end method

.method public static final native ImageTarget_getVirtualButton__SWIG_0(JLcom/qualcomm/vuforia/ImageTarget;I)J
.end method

.method public static final native ImageTarget_getVirtualButton__SWIG_1(JLcom/qualcomm/vuforia/ImageTarget;Ljava/lang/String;)J
.end method

.method public static final native Image_getBufferHeight(JLcom/qualcomm/vuforia/Image;)I
.end method

.method public static final native Image_getBufferWidth(JLcom/qualcomm/vuforia/Image;)I
.end method

.method public static final native Image_getFormat(JLcom/qualcomm/vuforia/Image;)I
.end method

.method public static final native Image_getHeight(JLcom/qualcomm/vuforia/Image;)I
.end method

.method public static final native Image_getPixels(JLcom/qualcomm/vuforia/Image;)Ljava/nio/ByteBuffer;
.end method

.method public static final native Image_getStride(JLcom/qualcomm/vuforia/Image;)I
.end method

.method public static final native Image_getWidth(JLcom/qualcomm/vuforia/Image;)I
.end method

.method public static final native MarkerResult_SWIGUpcast(J)J
.end method

.method public static final native MarkerResult_getClassType()J
.end method

.method public static final native MarkerResult_getTrackable(JLcom/qualcomm/vuforia/MarkerResult;)J
.end method

.method public static final native MarkerTracker_SWIGUpcast(J)J
.end method

.method public static final native MarkerTracker_createFrameMarker(JLcom/qualcomm/vuforia/MarkerTracker;ILjava/lang/String;JLcom/qualcomm/vuforia/Vec2F;)J
.end method

.method public static final native MarkerTracker_destroyMarker(JLcom/qualcomm/vuforia/MarkerTracker;JLcom/qualcomm/vuforia/Marker;)Z
.end method

.method public static final native MarkerTracker_getClassType()J
.end method

.method public static final native MarkerTracker_getMarker(JLcom/qualcomm/vuforia/MarkerTracker;I)J
.end method

.method public static final native MarkerTracker_getNumMarkers(JLcom/qualcomm/vuforia/MarkerTracker;)I
.end method

.method public static final native Marker_SWIGUpcast(J)J
.end method

.method public static final native Marker_getClassType()J
.end method

.method public static final native Marker_getMarkerId(JLcom/qualcomm/vuforia/Marker;)J
.end method

.method public static final native Marker_getMarkerType(JLcom/qualcomm/vuforia/Marker;)I
.end method

.method public static final native Marker_getSize(JLcom/qualcomm/vuforia/Marker;)J
.end method

.method public static final native Marker_setSize(JLcom/qualcomm/vuforia/Marker;JLcom/qualcomm/vuforia/Vec2F;)Z
.end method

.method public static final native Matrix34F_data_get(JLcom/qualcomm/vuforia/Matrix34F;)[F
.end method

.method public static final native Matrix34F_data_set(JLcom/qualcomm/vuforia/Matrix34F;[F)V
.end method

.method public static final native Matrix44F_data_get(JLcom/qualcomm/vuforia/Matrix44F;)[F
.end method

.method public static final native Matrix44F_data_set(JLcom/qualcomm/vuforia/Matrix44F;[F)V
.end method

.method public static final native Mesh_getNormals(JLcom/qualcomm/vuforia/Mesh;)Ljava/nio/ByteBuffer;
.end method

.method public static final native Mesh_getNumTriangles(JLcom/qualcomm/vuforia/Mesh;)I
.end method

.method public static final native Mesh_getNumVertices(JLcom/qualcomm/vuforia/Mesh;)I
.end method

.method public static final native Mesh_getPositions(JLcom/qualcomm/vuforia/Mesh;)Ljava/nio/ByteBuffer;
.end method

.method public static final native Mesh_getTriangles(JLcom/qualcomm/vuforia/Mesh;)Ljava/nio/ByteBuffer;
.end method

.method public static final native Mesh_getUVs(JLcom/qualcomm/vuforia/Mesh;)Ljava/nio/ByteBuffer;
.end method

.method public static final native Mesh_hasNormals(JLcom/qualcomm/vuforia/Mesh;)Z
.end method

.method public static final native Mesh_hasPositions(JLcom/qualcomm/vuforia/Mesh;)Z
.end method

.method public static final native Mesh_hasUVs(JLcom/qualcomm/vuforia/Mesh;)Z
.end method

.method public static final native MultiTargetResult_SWIGUpcast(J)J
.end method

.method public static final native MultiTargetResult_getClassType()J
.end method

.method public static final native MultiTargetResult_getNumPartResults(JLcom/qualcomm/vuforia/MultiTargetResult;)I
.end method

.method public static final native MultiTargetResult_getPartResult__SWIG_0(JLcom/qualcomm/vuforia/MultiTargetResult;I)J
.end method

.method public static final native MultiTargetResult_getPartResult__SWIG_1(JLcom/qualcomm/vuforia/MultiTargetResult;Ljava/lang/String;)J
.end method

.method public static final native MultiTargetResult_getTrackable(JLcom/qualcomm/vuforia/MultiTargetResult;)J
.end method

.method public static final native MultiTarget_SWIGUpcast(J)J
.end method

.method public static final native MultiTarget_addPart(JLcom/qualcomm/vuforia/MultiTarget;JLcom/qualcomm/vuforia/Trackable;)I
.end method

.method public static final native MultiTarget_getClassType()J
.end method

.method public static final native MultiTarget_getNumParts(JLcom/qualcomm/vuforia/MultiTarget;)I
.end method

.method public static final native MultiTarget_getPartOffset(JLcom/qualcomm/vuforia/MultiTarget;IJLcom/qualcomm/vuforia/Matrix34F;)Z
.end method

.method public static final native MultiTarget_getPart__SWIG_0(JLcom/qualcomm/vuforia/MultiTarget;I)J
.end method

.method public static final native MultiTarget_getPart__SWIG_1(JLcom/qualcomm/vuforia/MultiTarget;Ljava/lang/String;)J
.end method

.method public static final native MultiTarget_removePart(JLcom/qualcomm/vuforia/MultiTarget;I)Z
.end method

.method public static final native MultiTarget_setPartOffset(JLcom/qualcomm/vuforia/MultiTarget;IJLcom/qualcomm/vuforia/Matrix34F;)Z
.end method

.method public static final native Obb2D_getCenter(JLcom/qualcomm/vuforia/Obb2D;)J
.end method

.method public static final native Obb2D_getHalfExtents(JLcom/qualcomm/vuforia/Obb2D;)J
.end method

.method public static final native Obb2D_getRotation(JLcom/qualcomm/vuforia/Obb2D;)F
.end method

.method public static final native Obb3D_getCenter(JLcom/qualcomm/vuforia/Obb3D;)J
.end method

.method public static final native Obb3D_getHalfExtents(JLcom/qualcomm/vuforia/Obb3D;)J
.end method

.method public static final native Obb3D_getRotationZ(JLcom/qualcomm/vuforia/Obb3D;)F
.end method

.method public static final native ObjectTargetResult_SWIGUpcast(J)J
.end method

.method public static final native ObjectTargetResult_getClassType()J
.end method

.method public static final native ObjectTargetResult_getTrackable(JLcom/qualcomm/vuforia/ObjectTargetResult;)J
.end method

.method public static final native ObjectTarget_SWIGUpcast(J)J
.end method

.method public static final native ObjectTarget_getClassType()J
.end method

.method public static final native ObjectTarget_getSize(JLcom/qualcomm/vuforia/ObjectTarget;)J
.end method

.method public static final native ObjectTarget_getUniqueTargetId(JLcom/qualcomm/vuforia/ObjectTarget;)Ljava/lang/String;
.end method

.method public static final native ObjectTarget_setSize(JLcom/qualcomm/vuforia/ObjectTarget;JLcom/qualcomm/vuforia/Vec3F;)Z
.end method

.method public static final native ObjectTracker_SWIGUpcast(J)J
.end method

.method public static final native ObjectTracker_activateDataSet(JLcom/qualcomm/vuforia/ObjectTracker;JLcom/qualcomm/vuforia/DataSet;)Z
.end method

.method public static final native ObjectTracker_createDataSet(JLcom/qualcomm/vuforia/ObjectTracker;)J
.end method

.method public static final native ObjectTracker_deactivateDataSet(JLcom/qualcomm/vuforia/ObjectTracker;JLcom/qualcomm/vuforia/DataSet;)Z
.end method

.method public static final native ObjectTracker_destroyDataSet(JLcom/qualcomm/vuforia/ObjectTracker;JLcom/qualcomm/vuforia/DataSet;)Z
.end method

.method public static final native ObjectTracker_getActiveDataSetCount(JLcom/qualcomm/vuforia/ObjectTracker;)I
.end method

.method public static final native ObjectTracker_getActiveDataSet__SWIG_0(JLcom/qualcomm/vuforia/ObjectTracker;I)J
.end method

.method public static final native ObjectTracker_getActiveDataSet__SWIG_1(JLcom/qualcomm/vuforia/ObjectTracker;)J
.end method

.method public static final native ObjectTracker_getClassType()J
.end method

.method public static final native ObjectTracker_getImageTargetBuilder(JLcom/qualcomm/vuforia/ObjectTracker;)J
.end method

.method public static final native ObjectTracker_getTargetFinder(JLcom/qualcomm/vuforia/ObjectTracker;)J
.end method

.method public static final native ObjectTracker_persistExtendedTracking(JLcom/qualcomm/vuforia/ObjectTracker;Z)Z
.end method

.method public static final native ObjectTracker_resetExtendedTracking(JLcom/qualcomm/vuforia/ObjectTracker;)Z
.end method

.method public static final native PropResult_SWIGUpcast(J)J
.end method

.method public static final native PropResult_getClassType()J
.end method

.method public static final native PropResult_getTrackable(JLcom/qualcomm/vuforia/PropResult;)J
.end method

.method public static final native Prop_SWIGUpcast(J)J
.end method

.method public static final native Prop_getBoundingBox(JLcom/qualcomm/vuforia/Prop;)J
.end method

.method public static final native Prop_getClassType()J
.end method

.method public static final native Prop_getLocalPosition(JLcom/qualcomm/vuforia/Prop;)J
.end method

.method public static final native ReconstructionFromTarget_SWIGUpcast(J)J
.end method

.method public static final native ReconstructionFromTarget_getClassType()J
.end method

.method public static final native ReconstructionFromTarget_getInitializationTarget(JLcom/qualcomm/vuforia/ReconstructionFromTarget;)J
.end method

.method public static final native ReconstructionFromTarget_setInitializationTarget__SWIG_0(JLcom/qualcomm/vuforia/ReconstructionFromTarget;JLcom/qualcomm/vuforia/Trackable;JLcom/qualcomm/vuforia/Box3D;)Z
.end method

.method public static final native ReconstructionFromTarget_setInitializationTarget__SWIG_1(JLcom/qualcomm/vuforia/ReconstructionFromTarget;JLcom/qualcomm/vuforia/Trackable;JLcom/qualcomm/vuforia/Box3D;JLcom/qualcomm/vuforia/Matrix34F;)Z
.end method

.method public static final native Reconstruction_getClassType()J
.end method

.method public static final native Reconstruction_getMaximumArea(JLcom/qualcomm/vuforia/Reconstruction;JLcom/qualcomm/vuforia/Rectangle;)Z
.end method

.method public static final native Reconstruction_getType(JLcom/qualcomm/vuforia/Reconstruction;)J
.end method

.method public static final native Reconstruction_isReconstructing(JLcom/qualcomm/vuforia/Reconstruction;)Z
.end method

.method public static final native Reconstruction_reset(JLcom/qualcomm/vuforia/Reconstruction;)Z
.end method

.method public static final native Reconstruction_setMaximumArea(JLcom/qualcomm/vuforia/Reconstruction;JLcom/qualcomm/vuforia/Rectangle;)Z
.end method

.method public static final native Reconstruction_setNavMeshPadding(JLcom/qualcomm/vuforia/Reconstruction;F)V
.end method

.method public static final native Reconstruction_start(JLcom/qualcomm/vuforia/Reconstruction;)Z
.end method

.method public static final native Reconstruction_stop(JLcom/qualcomm/vuforia/Reconstruction;)Z
.end method

.method public static final native RectangleInt_SWIGUpcast(J)J
.end method

.method public static final native RectangleInt_getAreaSize(JLcom/qualcomm/vuforia/RectangleInt;)I
.end method

.method public static final native RectangleInt_getHeight(JLcom/qualcomm/vuforia/RectangleInt;)I
.end method

.method public static final native RectangleInt_getLeftTopX(JLcom/qualcomm/vuforia/RectangleInt;)I
.end method

.method public static final native RectangleInt_getLeftTopY(JLcom/qualcomm/vuforia/RectangleInt;)I
.end method

.method public static final native RectangleInt_getRightBottomX(JLcom/qualcomm/vuforia/RectangleInt;)I
.end method

.method public static final native RectangleInt_getRightBottomY(JLcom/qualcomm/vuforia/RectangleInt;)I
.end method

.method public static final native RectangleInt_getType(JLcom/qualcomm/vuforia/RectangleInt;)I
.end method

.method public static final native RectangleInt_getWidth(JLcom/qualcomm/vuforia/RectangleInt;)I
.end method

.method public static final native Rectangle_SWIGUpcast(J)J
.end method

.method public static final native Rectangle_getAreaSize(JLcom/qualcomm/vuforia/Rectangle;)F
.end method

.method public static final native Rectangle_getHeight(JLcom/qualcomm/vuforia/Rectangle;)F
.end method

.method public static final native Rectangle_getLeftTopX(JLcom/qualcomm/vuforia/Rectangle;)F
.end method

.method public static final native Rectangle_getLeftTopY(JLcom/qualcomm/vuforia/Rectangle;)F
.end method

.method public static final native Rectangle_getRightBottomX(JLcom/qualcomm/vuforia/Rectangle;)F
.end method

.method public static final native Rectangle_getRightBottomY(JLcom/qualcomm/vuforia/Rectangle;)F
.end method

.method public static final native Rectangle_getType(JLcom/qualcomm/vuforia/Rectangle;)I
.end method

.method public static final native Rectangle_getWidth(JLcom/qualcomm/vuforia/Rectangle;)F
.end method

.method public static final native Renderer_begin__SWIG_0(JLcom/qualcomm/vuforia/Renderer;)J
.end method

.method public static final native Renderer_begin__SWIG_1(JLcom/qualcomm/vuforia/Renderer;JLcom/qualcomm/vuforia/State;)V
.end method

.method public static final native Renderer_bindVideoBackground(JLcom/qualcomm/vuforia/Renderer;I)Z
.end method

.method public static final native Renderer_drawVideoBackground(JLcom/qualcomm/vuforia/Renderer;)Z
.end method

.method public static final native Renderer_end(JLcom/qualcomm/vuforia/Renderer;)V
.end method

.method public static final native Renderer_getInstance()J
.end method

.method public static final native Renderer_getVideoBackgroundConfig(JLcom/qualcomm/vuforia/Renderer;)J
.end method

.method public static final native Renderer_getVideoBackgroundTextureInfo(JLcom/qualcomm/vuforia/Renderer;)J
.end method

.method public static final native Renderer_setARProjection(JLcom/qualcomm/vuforia/Renderer;FF)V
.end method

.method public static final native Renderer_setVideoBackgroundConfig(JLcom/qualcomm/vuforia/Renderer;JLcom/qualcomm/vuforia/VideoBackgroundConfig;)V
.end method

.method public static final native Renderer_setVideoBackgroundTextureID(JLcom/qualcomm/vuforia/Renderer;I)Z
.end method

.method public static final native SmartTerrainBuilder_addReconstruction(JLcom/qualcomm/vuforia/SmartTerrainBuilder;JLcom/qualcomm/vuforia/Reconstruction;)Z
.end method

.method public static final native SmartTerrainBuilder_createReconstruction(JLcom/qualcomm/vuforia/SmartTerrainBuilder;JLcom/qualcomm/vuforia/Type;)J
.end method

.method public static final native SmartTerrainBuilder_deinit(JLcom/qualcomm/vuforia/SmartTerrainBuilder;)Z
.end method

.method public static final native SmartTerrainBuilder_destroyReconstruction(JLcom/qualcomm/vuforia/SmartTerrainBuilder;JLcom/qualcomm/vuforia/Reconstruction;)Z
.end method

.method public static final native SmartTerrainBuilder_getClassType()J
.end method

.method public static final native SmartTerrainBuilder_getNumReconstructions(JLcom/qualcomm/vuforia/SmartTerrainBuilder;)J
.end method

.method public static final native SmartTerrainBuilder_getReconstruction(JLcom/qualcomm/vuforia/SmartTerrainBuilder;J)J
.end method

.method public static final native SmartTerrainBuilder_getType(JLcom/qualcomm/vuforia/SmartTerrainBuilder;)J
.end method

.method public static final native SmartTerrainBuilder_init(JLcom/qualcomm/vuforia/SmartTerrainBuilder;)Z
.end method

.method public static final native SmartTerrainBuilder_isOfType(JLcom/qualcomm/vuforia/SmartTerrainBuilder;JLcom/qualcomm/vuforia/Type;)Z
.end method

.method public static final native SmartTerrainBuilder_removeReconstruction(JLcom/qualcomm/vuforia/SmartTerrainBuilder;J)Z
.end method

.method public static final native SmartTerrainTrackable_SWIGUpcast(J)J
.end method

.method public static final native SmartTerrainTrackable_getChild(JLcom/qualcomm/vuforia/SmartTerrainTrackable;J)J
.end method

.method public static final native SmartTerrainTrackable_getChildrenCount(JLcom/qualcomm/vuforia/SmartTerrainTrackable;)J
.end method

.method public static final native SmartTerrainTrackable_getClassType()J
.end method

.method public static final native SmartTerrainTrackable_getLocalPose(JLcom/qualcomm/vuforia/SmartTerrainTrackable;)J
.end method

.method public static final native SmartTerrainTrackable_getMesh(JLcom/qualcomm/vuforia/SmartTerrainTrackable;)J
.end method

.method public static final native SmartTerrainTrackable_getParent(JLcom/qualcomm/vuforia/SmartTerrainTrackable;)J
.end method

.method public static final native SmartTerrainTrackable_getRevision(JLcom/qualcomm/vuforia/SmartTerrainTrackable;)I
.end method

.method public static final native SmartTerrainTracker_SWIGUpcast(J)J
.end method

.method public static final native SmartTerrainTracker_getClassType()J
.end method

.method public static final native SmartTerrainTracker_getScaleToMillimeter(JLcom/qualcomm/vuforia/SmartTerrainTracker;)F
.end method

.method public static final native SmartTerrainTracker_getSmartTerrainBuilder(JLcom/qualcomm/vuforia/SmartTerrainTracker;)J
.end method

.method public static final native SmartTerrainTracker_setScaleToMillimeter(JLcom/qualcomm/vuforia/SmartTerrainTracker;F)Z
.end method

.method public static final native State_getFrame(JLcom/qualcomm/vuforia/State;)J
.end method

.method public static final native State_getNumTrackableResults(JLcom/qualcomm/vuforia/State;)I
.end method

.method public static final native State_getNumTrackables(JLcom/qualcomm/vuforia/State;)I
.end method

.method public static final native State_getTrackable(JLcom/qualcomm/vuforia/State;I)J
.end method

.method public static final native State_getTrackableResult(JLcom/qualcomm/vuforia/State;I)J
.end method

.method public static final native SurfaceResult_SWIGUpcast(J)J
.end method

.method public static final native SurfaceResult_getClassType()J
.end method

.method public static final native SurfaceResult_getTrackable(JLcom/qualcomm/vuforia/SurfaceResult;)J
.end method

.method public static final native Surface_SWIGUpcast(J)J
.end method

.method public static final native Surface_getBoundingBox(JLcom/qualcomm/vuforia/Surface;)J
.end method

.method public static final native Surface_getClassType()J
.end method

.method public static final native Surface_getMeshBoundaries(JLcom/qualcomm/vuforia/Surface;)Ljava/nio/ByteBuffer;
.end method

.method public static final native Surface_getNavMesh(JLcom/qualcomm/vuforia/Surface;)J
.end method

.method public static final native Surface_getNumMeshBoundaries(JLcom/qualcomm/vuforia/Surface;)I
.end method

.method public static SwigDirector_UpdateCallback_QCAR_onUpdate(Lcom/qualcomm/vuforia/UpdateCallback;J)V
    .locals 3
    .param p0, "self"    # Lcom/qualcomm/vuforia/UpdateCallback;
    .param p1, "state"    # J

    .prologue
    .line 557
    new-instance v0, Lcom/qualcomm/vuforia/State;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lcom/qualcomm/vuforia/State;-><init>(JZ)V

    invoke-virtual {p0, v0}, Lcom/qualcomm/vuforia/UpdateCallback;->QCAR_onUpdate(Lcom/qualcomm/vuforia/State;)V

    .line 558
    return-void
.end method

.method public static final native TargetFinder_clearTrackables(JLcom/qualcomm/vuforia/TargetFinder;)V
.end method

.method public static final native TargetFinder_deinit(JLcom/qualcomm/vuforia/TargetFinder;)Z
.end method

.method public static final native TargetFinder_enableTracking(JLcom/qualcomm/vuforia/TargetFinder;JLcom/qualcomm/vuforia/TargetSearchResult;)J
.end method

.method public static final native TargetFinder_getImageTarget(JLcom/qualcomm/vuforia/TargetFinder;I)J
.end method

.method public static final native TargetFinder_getInitState(JLcom/qualcomm/vuforia/TargetFinder;)I
.end method

.method public static final native TargetFinder_getNumImageTargets(JLcom/qualcomm/vuforia/TargetFinder;)I
.end method

.method public static final native TargetFinder_getResult(JLcom/qualcomm/vuforia/TargetFinder;I)J
.end method

.method public static final native TargetFinder_getResultCount(JLcom/qualcomm/vuforia/TargetFinder;)I
.end method

.method public static final native TargetFinder_isRequesting(JLcom/qualcomm/vuforia/TargetFinder;)Z
.end method

.method public static final native TargetFinder_setUIPointColor(JLcom/qualcomm/vuforia/TargetFinder;FFF)V
.end method

.method public static final native TargetFinder_setUIScanlineColor(JLcom/qualcomm/vuforia/TargetFinder;FFF)V
.end method

.method public static final native TargetFinder_startInit(JLcom/qualcomm/vuforia/TargetFinder;Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public static final native TargetFinder_startRecognition(JLcom/qualcomm/vuforia/TargetFinder;)Z
.end method

.method public static final native TargetFinder_stop(JLcom/qualcomm/vuforia/TargetFinder;)Z
.end method

.method public static final native TargetFinder_updateSearchResults(JLcom/qualcomm/vuforia/TargetFinder;)I
.end method

.method public static final native TargetFinder_waitUntilInitFinished(JLcom/qualcomm/vuforia/TargetFinder;)V
.end method

.method public static final native TargetSearchResult_getMetaData(JLcom/qualcomm/vuforia/TargetSearchResult;)Ljava/lang/String;
.end method

.method public static final native TargetSearchResult_getTargetName(JLcom/qualcomm/vuforia/TargetSearchResult;)Ljava/lang/String;
.end method

.method public static final native TargetSearchResult_getTargetSize(JLcom/qualcomm/vuforia/TargetSearchResult;)F
.end method

.method public static final native TargetSearchResult_getTrackingRating(JLcom/qualcomm/vuforia/TargetSearchResult;)S
.end method

.method public static final native TargetSearchResult_getUniqueTargetId(JLcom/qualcomm/vuforia/TargetSearchResult;)Ljava/lang/String;
.end method

.method public static final native TextTracker_SWIGUpcast(J)J
.end method

.method public static final native TextTracker_getClassType()J
.end method

.method public static final native TextTracker_getRegionOfInterest(JLcom/qualcomm/vuforia/TextTracker;JLcom/qualcomm/vuforia/RectangleInt;JLcom/qualcomm/vuforia/RectangleInt;[I)V
.end method

.method public static final native TextTracker_getWordList(JLcom/qualcomm/vuforia/TextTracker;)J
.end method

.method public static final native TextTracker_setRegionOfInterest(JLcom/qualcomm/vuforia/TextTracker;JLcom/qualcomm/vuforia/RectangleInt;JLcom/qualcomm/vuforia/RectangleInt;I)Z
.end method

.method public static final native Tool_convertPose2GLMatrix(JLcom/qualcomm/vuforia/Matrix34F;)J
.end method

.method public static final native Tool_getProjectionGL(JLcom/qualcomm/vuforia/CameraCalibration;FF)J
.end method

.method public static final native Tool_multiplyGL(JLcom/qualcomm/vuforia/Matrix44F;JLcom/qualcomm/vuforia/Matrix44F;)J
.end method

.method public static final native Tool_multiply__SWIG_0(JLcom/qualcomm/vuforia/Matrix34F;JLcom/qualcomm/vuforia/Matrix34F;)J
.end method

.method public static final native Tool_multiply__SWIG_1(JLcom/qualcomm/vuforia/Matrix44F;JLcom/qualcomm/vuforia/Matrix44F;)J
.end method

.method public static final native Tool_multiply__SWIG_2(JLcom/qualcomm/vuforia/Vec4F;JLcom/qualcomm/vuforia/Matrix44F;)J
.end method

.method public static final native Tool_projectPoint(JLcom/qualcomm/vuforia/CameraCalibration;JLcom/qualcomm/vuforia/Matrix34F;JLcom/qualcomm/vuforia/Vec3F;)J
.end method

.method public static final native Tool_setRotation(JLcom/qualcomm/vuforia/Matrix34F;JLcom/qualcomm/vuforia/Vec3F;F)V
.end method

.method public static final native Tool_setTranslation(JLcom/qualcomm/vuforia/Matrix34F;JLcom/qualcomm/vuforia/Vec3F;)V
.end method

.method public static final native TrackableResult_getClassType()J
.end method

.method public static final native TrackableResult_getPose(JLcom/qualcomm/vuforia/TrackableResult;)J
.end method

.method public static final native TrackableResult_getStatus(JLcom/qualcomm/vuforia/TrackableResult;)I
.end method

.method public static final native TrackableResult_getTrackable(JLcom/qualcomm/vuforia/TrackableResult;)J
.end method

.method public static final native TrackableResult_getType(JLcom/qualcomm/vuforia/TrackableResult;)J
.end method

.method public static final native TrackableResult_isOfType(JLcom/qualcomm/vuforia/TrackableResult;JLcom/qualcomm/vuforia/Type;)Z
.end method

.method public static final native Trackable_getClassType()J
.end method

.method public static final native Trackable_getId(JLcom/qualcomm/vuforia/Trackable;)I
.end method

.method public static final native Trackable_getName(JLcom/qualcomm/vuforia/Trackable;)Ljava/lang/String;
.end method

.method public static final native Trackable_getType(JLcom/qualcomm/vuforia/Trackable;)J
.end method

.method public static final native Trackable_isExtendedTrackingStarted(JLcom/qualcomm/vuforia/Trackable;)Z
.end method

.method public static final native Trackable_isOfType(JLcom/qualcomm/vuforia/Trackable;JLcom/qualcomm/vuforia/Type;)Z
.end method

.method public static final native Trackable_startExtendedTracking(JLcom/qualcomm/vuforia/Trackable;)Z
.end method

.method public static final native Trackable_stopExtendedTracking(JLcom/qualcomm/vuforia/Trackable;)Z
.end method

.method public static final native TrackerManager_deinitTracker(JLcom/qualcomm/vuforia/TrackerManager;JLcom/qualcomm/vuforia/Type;)Z
.end method

.method public static final native TrackerManager_getInstance()J
.end method

.method public static final native TrackerManager_getTracker(JLcom/qualcomm/vuforia/TrackerManager;JLcom/qualcomm/vuforia/Type;)J
.end method

.method public static final native TrackerManager_initTracker(JLcom/qualcomm/vuforia/TrackerManager;JLcom/qualcomm/vuforia/Type;)J
.end method

.method public static final native Tracker_getClassType()J
.end method

.method public static final native Tracker_getType(JLcom/qualcomm/vuforia/Tracker;)J
.end method

.method public static final native Tracker_isOfType(JLcom/qualcomm/vuforia/Tracker;JLcom/qualcomm/vuforia/Type;)Z
.end method

.method public static final native Tracker_start(JLcom/qualcomm/vuforia/Tracker;)Z
.end method

.method public static final native Tracker_stop(JLcom/qualcomm/vuforia/Tracker;)V
.end method

.method public static final native Type_isOfType(JLcom/qualcomm/vuforia/Type;JLcom/qualcomm/vuforia/Type;)Z
.end method

.method public static final native UpdateCallback_QCAR_onUpdate(JLcom/qualcomm/vuforia/UpdateCallback;JLcom/qualcomm/vuforia/State;)V
.end method

.method public static final native UpdateCallback_change_ownership(Lcom/qualcomm/vuforia/UpdateCallback;JZ)V
.end method

.method public static final native UpdateCallback_director_connect(Lcom/qualcomm/vuforia/UpdateCallback;JZZ)V
.end method

.method public static final native Vec2F_data_get(JLcom/qualcomm/vuforia/Vec2F;)[F
.end method

.method public static final native Vec2F_data_set(JLcom/qualcomm/vuforia/Vec2F;[F)V
.end method

.method public static final native Vec2I_data_get(JLcom/qualcomm/vuforia/Vec2I;)[I
.end method

.method public static final native Vec2I_data_set(JLcom/qualcomm/vuforia/Vec2I;[I)V
.end method

.method public static final native Vec3F_data_get(JLcom/qualcomm/vuforia/Vec3F;)[F
.end method

.method public static final native Vec3F_data_set(JLcom/qualcomm/vuforia/Vec3F;[F)V
.end method

.method public static final native Vec3I_data_get(JLcom/qualcomm/vuforia/Vec3I;)[I
.end method

.method public static final native Vec3I_data_set(JLcom/qualcomm/vuforia/Vec3I;[I)V
.end method

.method public static final native Vec4F_data_get(JLcom/qualcomm/vuforia/Vec4F;)[F
.end method

.method public static final native Vec4F_data_set(JLcom/qualcomm/vuforia/Vec4F;[F)V
.end method

.method public static final native Vec4I_data_get(JLcom/qualcomm/vuforia/Vec4I;)[I
.end method

.method public static final native Vec4I_data_set(JLcom/qualcomm/vuforia/Vec4I;[I)V
.end method

.method public static final native VideoBackgroundConfig_Enabled_get(JLcom/qualcomm/vuforia/VideoBackgroundConfig;)Z
.end method

.method public static final native VideoBackgroundConfig_Enabled_set(JLcom/qualcomm/vuforia/VideoBackgroundConfig;Z)V
.end method

.method public static final native VideoBackgroundConfig_Position_get(JLcom/qualcomm/vuforia/VideoBackgroundConfig;)J
.end method

.method public static final native VideoBackgroundConfig_Position_set(JLcom/qualcomm/vuforia/VideoBackgroundConfig;JLcom/qualcomm/vuforia/Vec2I;)V
.end method

.method public static final native VideoBackgroundConfig_Reflection_get(JLcom/qualcomm/vuforia/VideoBackgroundConfig;)I
.end method

.method public static final native VideoBackgroundConfig_Reflection_set(JLcom/qualcomm/vuforia/VideoBackgroundConfig;I)V
.end method

.method public static final native VideoBackgroundConfig_Size_get(JLcom/qualcomm/vuforia/VideoBackgroundConfig;)J
.end method

.method public static final native VideoBackgroundConfig_Size_set(JLcom/qualcomm/vuforia/VideoBackgroundConfig;JLcom/qualcomm/vuforia/Vec2I;)V
.end method

.method public static final native VideoBackgroundConfig_Synchronous_get(JLcom/qualcomm/vuforia/VideoBackgroundConfig;)Z
.end method

.method public static final native VideoBackgroundConfig_Synchronous_set(JLcom/qualcomm/vuforia/VideoBackgroundConfig;Z)V
.end method

.method public static final native VideoBackgroundTextureInfo_ImageSize_get(JLcom/qualcomm/vuforia/VideoBackgroundTextureInfo;)J
.end method

.method public static final native VideoBackgroundTextureInfo_PixelFormat_get(JLcom/qualcomm/vuforia/VideoBackgroundTextureInfo;)I
.end method

.method public static final native VideoBackgroundTextureInfo_TextureSize_get(JLcom/qualcomm/vuforia/VideoBackgroundTextureInfo;)J
.end method

.method public static final native VideoMode_Framerate_get(JLcom/qualcomm/vuforia/VideoMode;)F
.end method

.method public static final native VideoMode_Height_get(JLcom/qualcomm/vuforia/VideoMode;)I
.end method

.method public static final native VideoMode_Width_get(JLcom/qualcomm/vuforia/VideoMode;)I
.end method

.method public static final native VirtualButtonResult_getVirtualButton(JLcom/qualcomm/vuforia/VirtualButtonResult;)J
.end method

.method public static final native VirtualButtonResult_isPressed(JLcom/qualcomm/vuforia/VirtualButtonResult;)Z
.end method

.method public static final native VirtualButton_getArea(JLcom/qualcomm/vuforia/VirtualButton;)J
.end method

.method public static final native VirtualButton_getID(JLcom/qualcomm/vuforia/VirtualButton;)I
.end method

.method public static final native VirtualButton_getName(JLcom/qualcomm/vuforia/VirtualButton;)Ljava/lang/String;
.end method

.method public static final native VirtualButton_isEnabled(JLcom/qualcomm/vuforia/VirtualButton;)Z
.end method

.method public static final native VirtualButton_setArea(JLcom/qualcomm/vuforia/VirtualButton;JLcom/qualcomm/vuforia/Area;)Z
.end method

.method public static final native VirtualButton_setEnabled(JLcom/qualcomm/vuforia/VirtualButton;Z)Z
.end method

.method public static final native VirtualButton_setSensitivity(JLcom/qualcomm/vuforia/VirtualButton;I)Z
.end method

.method public static final native WordList_SWIGUpcast(J)J
.end method

.method public static final native WordList_addWordToFilterListU(JLcom/qualcomm/vuforia/WordList;[S)Z
.end method

.method public static final native WordList_addWordU(JLcom/qualcomm/vuforia/WordList;[S)Z
.end method

.method public static final native WordList_addWordsFromFile(JLcom/qualcomm/vuforia/WordList;Ljava/lang/String;I)I
.end method

.method public static final native WordList_clearFilterList(JLcom/qualcomm/vuforia/WordList;)Z
.end method

.method public static final native WordList_containsWordU(JLcom/qualcomm/vuforia/WordList;[S)Z
.end method

.method public static final native WordList_getFilterListWordCount(JLcom/qualcomm/vuforia/WordList;)I
.end method

.method public static final native WordList_getFilterListWordU(JLcom/qualcomm/vuforia/WordList;I)[S
.end method

.method public static final native WordList_getFilterMode(JLcom/qualcomm/vuforia/WordList;)I
.end method

.method public static final native WordList_loadFilterList(JLcom/qualcomm/vuforia/WordList;Ljava/lang/String;I)Z
.end method

.method public static final native WordList_loadWordList(JLcom/qualcomm/vuforia/WordList;Ljava/lang/String;I)Z
.end method

.method public static final native WordList_removeWordFromFilterListU(JLcom/qualcomm/vuforia/WordList;[S)Z
.end method

.method public static final native WordList_removeWordU(JLcom/qualcomm/vuforia/WordList;[S)Z
.end method

.method public static final native WordList_setFilterMode(JLcom/qualcomm/vuforia/WordList;I)Z
.end method

.method public static final native WordList_unloadAllLists(JLcom/qualcomm/vuforia/WordList;)Z
.end method

.method public static final native WordResult_SWIGUpcast(J)J
.end method

.method public static final native WordResult_getClassType()J
.end method

.method public static final native WordResult_getObb(JLcom/qualcomm/vuforia/WordResult;)J
.end method

.method public static final native WordResult_getTrackable(JLcom/qualcomm/vuforia/WordResult;)J
.end method

.method public static final native Word_SWIGUpcast(J)J
.end method

.method public static final native Word_getClassType()J
.end method

.method public static final native Word_getLength(JLcom/qualcomm/vuforia/Word;)I
.end method

.method public static final native Word_getLetterBoundingBox(JLcom/qualcomm/vuforia/Word;I)J
.end method

.method public static final native Word_getMask(JLcom/qualcomm/vuforia/Word;)J
.end method

.method public static final native Word_getNumCodeUnits(JLcom/qualcomm/vuforia/Word;)I
.end method

.method public static final native Word_getSize(JLcom/qualcomm/vuforia/Word;)J
.end method

.method public static final native Word_getStringU(JLcom/qualcomm/vuforia/Word;)[S
.end method

.method public static final native deinit()V
.end method

.method public static final native delete_Area(J)V
.end method

.method public static final native delete_Box3D(J)V
.end method

.method public static final native delete_CameraDevice(J)V
.end method

.method public static final native delete_CylinderTarget(J)V
.end method

.method public static final native delete_CylinderTargetResult(J)V
.end method

.method public static final native delete_DataSet(J)V
.end method

.method public static final native delete_Eyewear(J)V
.end method

.method public static final native delete_EyewearCalibrationProfileManager(J)V
.end method

.method public static final native delete_EyewearCalibrationReading(J)V
.end method

.method public static final native delete_EyewearUserCalibrator(J)V
.end method

.method public static final native delete_Frame(J)V
.end method

.method public static final native delete_ImageTarget(J)V
.end method

.method public static final native delete_ImageTargetResult(J)V
.end method

.method public static final native delete_Marker(J)V
.end method

.method public static final native delete_MarkerResult(J)V
.end method

.method public static final native delete_MarkerTracker(J)V
.end method

.method public static final native delete_Matrix34F(J)V
.end method

.method public static final native delete_Matrix44F(J)V
.end method

.method public static final native delete_Mesh(J)V
.end method

.method public static final native delete_MultiTarget(J)V
.end method

.method public static final native delete_MultiTargetResult(J)V
.end method

.method public static final native delete_Obb2D(J)V
.end method

.method public static final native delete_Obb3D(J)V
.end method

.method public static final native delete_ObjectTarget(J)V
.end method

.method public static final native delete_ObjectTargetResult(J)V
.end method

.method public static final native delete_ObjectTracker(J)V
.end method

.method public static final native delete_Prop(J)V
.end method

.method public static final native delete_PropResult(J)V
.end method

.method public static final native delete_Rectangle(J)V
.end method

.method public static final native delete_RectangleInt(J)V
.end method

.method public static final native delete_Renderer(J)V
.end method

.method public static final native delete_SmartTerrainBuilder(J)V
.end method

.method public static final native delete_SmartTerrainTrackable(J)V
.end method

.method public static final native delete_SmartTerrainTracker(J)V
.end method

.method public static final native delete_State(J)V
.end method

.method public static final native delete_Surface(J)V
.end method

.method public static final native delete_SurfaceResult(J)V
.end method

.method public static final native delete_TargetFinder(J)V
.end method

.method public static final native delete_TargetSearchResult(J)V
.end method

.method public static final native delete_TextTracker(J)V
.end method

.method public static final native delete_Tool(J)V
.end method

.method public static final native delete_Trackable(J)V
.end method

.method public static final native delete_TrackableResult(J)V
.end method

.method public static final native delete_TrackableSource(J)V
.end method

.method public static final native delete_Tracker(J)V
.end method

.method public static final native delete_TrackerManager(J)V
.end method

.method public static final native delete_Type(J)V
.end method

.method public static final native delete_UpdateCallback(J)V
.end method

.method public static final native delete_Vec2F(J)V
.end method

.method public static final native delete_Vec2I(J)V
.end method

.method public static final native delete_Vec3F(J)V
.end method

.method public static final native delete_Vec3I(J)V
.end method

.method public static final native delete_Vec4F(J)V
.end method

.method public static final native delete_Vec4I(J)V
.end method

.method public static final native delete_VideoBackgroundConfig(J)V
.end method

.method public static final native delete_VideoBackgroundTextureInfo(J)V
.end method

.method public static final native delete_VideoMode(J)V
.end method

.method public static final native delete_Word(J)V
.end method

.method public static final native delete_WordList(J)V
.end method

.method public static final native delete_WordResult(J)V
.end method

.method public static final native getBitsPerPixel(I)I
.end method

.method public static final native getBufferSize(III)I
.end method

.method private static loadLibrary(Ljava/lang/String;)Z
    .locals 5
    .param p0, "nLibName"    # Ljava/lang/String;

    .prologue
    .line 17
    :try_start_0
    invoke-static {p0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 18
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Native library lib"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".so loaded"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1

    .line 19
    const/4 v2, 0x1

    .line 32
    :goto_0
    return v2

    .line 21
    :catch_0
    move-exception v1

    .line 23
    .local v1, "ulee":Ljava/lang/UnsatisfiedLinkError;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The library lib"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".so could not be loaded"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 32
    .end local v1    # "ulee":Ljava/lang/UnsatisfiedLinkError;
    :goto_1
    const/4 v2, 0x0

    goto :goto_0

    .line 26
    :catch_1
    move-exception v0

    .line 28
    .local v0, "se":Ljava/lang/SecurityException;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The library lib"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".so was not allowed to be loaded"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public static final native new_Box3D__SWIG_0()J
.end method

.method public static final native new_Box3D__SWIG_1(JLcom/qualcomm/vuforia/Box3D;)J
.end method

.method public static final native new_Box3D__SWIG_2(JLcom/qualcomm/vuforia/Vec3F;JLcom/qualcomm/vuforia/Vec3F;)J
.end method

.method public static final native new_EyewearCalibrationReading()J
.end method

.method public static final native new_Frame__SWIG_0()J
.end method

.method public static final native new_Frame__SWIG_1(JLcom/qualcomm/vuforia/Frame;)J
.end method

.method public static final native new_Matrix34F__SWIG_0()J
.end method

.method public static final native new_Matrix34F__SWIG_1(JLcom/qualcomm/vuforia/Matrix34F;)J
.end method

.method public static final native new_Matrix44F__SWIG_0()J
.end method

.method public static final native new_Matrix44F__SWIG_1(JLcom/qualcomm/vuforia/Matrix44F;)J
.end method

.method public static final native new_Obb2D__SWIG_0()J
.end method

.method public static final native new_Obb2D__SWIG_1(JLcom/qualcomm/vuforia/Obb2D;)J
.end method

.method public static final native new_Obb2D__SWIG_2(JLcom/qualcomm/vuforia/Vec2F;JLcom/qualcomm/vuforia/Vec2F;F)J
.end method

.method public static final native new_Obb3D__SWIG_0()J
.end method

.method public static final native new_Obb3D__SWIG_1(JLcom/qualcomm/vuforia/Obb3D;)J
.end method

.method public static final native new_Obb3D__SWIG_2(JLcom/qualcomm/vuforia/Vec3F;JLcom/qualcomm/vuforia/Vec3F;F)J
.end method

.method public static final native new_RectangleInt__SWIG_0()J
.end method

.method public static final native new_RectangleInt__SWIG_1(JLcom/qualcomm/vuforia/RectangleInt;)J
.end method

.method public static final native new_RectangleInt__SWIG_2(IIII)J
.end method

.method public static final native new_Rectangle__SWIG_0()J
.end method

.method public static final native new_Rectangle__SWIG_1(JLcom/qualcomm/vuforia/Rectangle;)J
.end method

.method public static final native new_Rectangle__SWIG_2(FFFF)J
.end method

.method public static final native new_State__SWIG_0()J
.end method

.method public static final native new_State__SWIG_1(JLcom/qualcomm/vuforia/State;)J
.end method

.method public static final native new_Tool()J
.end method

.method public static final native new_TrackableSource()J
.end method

.method public static final native new_Type__SWIG_0()J
.end method

.method public static final native new_Type__SWIG_1(S)J
.end method

.method public static final native new_UpdateCallback()J
.end method

.method public static final native new_Vec2F__SWIG_0()J
.end method

.method public static final native new_Vec2F__SWIG_1([F)J
.end method

.method public static final native new_Vec2F__SWIG_2(FF)J
.end method

.method public static final native new_Vec2F__SWIG_3(JLcom/qualcomm/vuforia/Vec2F;)J
.end method

.method public static final native new_Vec2I__SWIG_0()J
.end method

.method public static final native new_Vec2I__SWIG_1([I)J
.end method

.method public static final native new_Vec2I__SWIG_2(II)J
.end method

.method public static final native new_Vec2I__SWIG_3(JLcom/qualcomm/vuforia/Vec2I;)J
.end method

.method public static final native new_Vec3F__SWIG_0()J
.end method

.method public static final native new_Vec3F__SWIG_1([F)J
.end method

.method public static final native new_Vec3F__SWIG_2(FFF)J
.end method

.method public static final native new_Vec3F__SWIG_3(JLcom/qualcomm/vuforia/Vec3F;)J
.end method

.method public static final native new_Vec3I__SWIG_0()J
.end method

.method public static final native new_Vec3I__SWIG_1([I)J
.end method

.method public static final native new_Vec4F__SWIG_0()J
.end method

.method public static final native new_Vec4F__SWIG_1([F)J
.end method

.method public static final native new_Vec4F__SWIG_2(FFFF)J
.end method

.method public static final native new_Vec4F__SWIG_3(JLcom/qualcomm/vuforia/Vec4F;)J
.end method

.method public static final native new_Vec4I__SWIG_0()J
.end method

.method public static final native new_Vec4I__SWIG_1([I)J
.end method

.method public static final native new_VideoBackgroundConfig()J
.end method

.method public static final native new_VideoBackgroundTextureInfo()J
.end method

.method public static final native new_VideoMode__SWIG_0()J
.end method

.method public static final native new_VideoMode__SWIG_1(JLcom/qualcomm/vuforia/VideoMode;)J
.end method

.method public static final native onPause()V
.end method

.method public static final native onResume()V
.end method

.method public static final native onSurfaceChanged(II)V
.end method

.method public static final native onSurfaceCreated()V
.end method

.method public static final native registerCallback(JLcom/qualcomm/vuforia/UpdateCallback;)V
.end method

.method public static final native requiresAlpha()Z
.end method

.method public static final native setFrameFormat(IZ)Z
.end method

.method public static final native setHint(JI)Z
.end method

.method private static final native swig_module_init()V
.end method

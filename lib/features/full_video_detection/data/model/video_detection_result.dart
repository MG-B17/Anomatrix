import 'package:anomatrix/features/full_video_detection/domain/entity/video_detection_response.dart';

class VideoDetectionResultModel extends VideoDetectionResponseEntity{
  final String id;
  final String videosStatus ;
  final double crowedDensity ;
  final String activity;
  final double thresholds ;
  final String heatmapId;

  VideoDetectionResultModel({
    required this.id,
    required this.videosStatus,
    required this.crowedDensity,
    required this.activity,
    required this.thresholds,
    required this.heatmapId
  }):super(
    cameraId: id,
    status: videosStatus,
    crowdDensity: crowedDensity,
    activityType: activity,
    threshold: thresholds,
  );

  factory VideoDetectionResultModel.formJson({required Map<String,dynamic> json}){
    return VideoDetectionResultModel(
        id: json["camera_id"],
        videosStatus: json["status"],
        crowedDensity: json["crowd_density"],
        activity: json["activity_type"],
        thresholds: json["threshold"],
        heatmapId: json["heatmap_id"]
    );
  }
}
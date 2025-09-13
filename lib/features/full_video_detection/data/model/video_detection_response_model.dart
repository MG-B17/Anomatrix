import 'package:anomatrix/features/full_video_detection/data/model/video_detection_result.dart';

class VideoDetectionResponseModel {
  final double processingTime ;
  final int totalFrames;
  final VideoDetectionResultModel result ;

  VideoDetectionResponseModel({required this.result,required this.processingTime,required this.totalFrames});

  factory VideoDetectionResponseModel.formJason({required Map<String,dynamic>json}){
    return VideoDetectionResponseModel(
        result: VideoDetectionResultModel.formJson(json: json["results"]["default"]),
        processingTime: json["processing_time"],
        totalFrames: json["total_frames"]
    );
  }
}
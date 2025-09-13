import 'package:anomatrix/features/full_video_detection/domain/entity/video_detection_response.dart';

abstract class VideoDetectionStates{}

class InitialVideoDetectionState extends VideoDetectionStates{}

class LoadingVideoDetectionResponse extends VideoDetectionStates{}

class GetVideoDetectionResponseSuccessful extends VideoDetectionStates{
  final VideoDetectionResponseEntity videoDetectionResponseEntity;

  GetVideoDetectionResponseSuccessful({required this.videoDetectionResponseEntity});
}

class GetVideoDetectionResponseFail extends VideoDetectionStates{
  final String message;

  GetVideoDetectionResponseFail({required this.message});
}


class LoadingSelectVideo extends VideoDetectionStates{}

class VideoSelected extends VideoDetectionStates{}

class NoVideoSelected extends VideoDetectionStates{}

class PlayVideo extends VideoDetectionStates{}

class StopVideo extends VideoDetectionStates{}
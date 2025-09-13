class VideoDetectionResponseEntity {
  final String cameraId ;
  final String status ;
  final double crowdDensity;
  final String activityType;
  final double threshold ;
  VideoDetectionResponseEntity({required this.cameraId,required this.status,required this.activityType,required this.crowdDensity,required this.threshold});
}
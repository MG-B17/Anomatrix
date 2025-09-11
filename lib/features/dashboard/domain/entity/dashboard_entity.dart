import 'package:anomatrix/features/dashboard/data/model/status_camera_model.dart';

class DashboardEntity {
  final int totalAlerts;
  final int activeCameras;
  final int criticalEvents;
  final List<StatusCameraModel> cameraStatus;

  DashboardEntity({required this.totalAlerts,required this.activeCameras,required this.criticalEvents,required this.cameraStatus});
}
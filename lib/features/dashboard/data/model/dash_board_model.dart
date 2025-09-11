import 'package:anomatrix/features/dashboard/data/model/status_camera_model.dart';
import 'package:anomatrix/features/dashboard/domain/entity/dashboard_entity.dart';

class DashBoardModel extends DashboardEntity {
  final int alerts;
  final int cameras;
  final int events;
  final List<StatusCameraModel> cameraStatusList;

  DashBoardModel({
    required this.alerts,
    required this.cameras,
    required this.events,
    required this.cameraStatusList
  }):super(
    totalAlerts: alerts,
    activeCameras: cameras,
    criticalEvents: events,
    cameraStatus: cameraStatusList
  );

  factory DashBoardModel.formJson({required Map<String,dynamic> json}){
    return DashBoardModel(
        alerts:json["totalAlerts"],
        cameras:json["activeCameras"],
        events:json["criticalEvents"],
        cameraStatusList:StatusCameraModel.fromJsonList(json["cameraStatus"])
    );
  }

}
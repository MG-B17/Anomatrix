import 'package:anomatrix/features/camera_details/domain/entity/camer_entity.dart';

abstract class CameraDetailsStates {}

class CameraDetailsInitialState extends CameraDetailsStates{}

class LoadingCameraDetails extends CameraDetailsStates{}

class GetCameraDetailsSuccessful extends CameraDetailsStates{
  final CameraEntity cameraEntity;

  GetCameraDetailsSuccessful({required this.cameraEntity});
}

class GetCameraDetailsFail extends CameraDetailsStates{
  final String message;

  GetCameraDetailsFail({required this.message});
}
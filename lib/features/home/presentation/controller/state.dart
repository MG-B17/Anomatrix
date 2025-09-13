import 'package:anomatrix/features/home/domain/entity/camera_entity.dart';

abstract class LiveCameraState {}

class LiveCameraInitialState extends LiveCameraState{}

class LoadingGetLiveCamera extends LiveCameraState{}

class GetLiveCameraSuccessful extends LiveCameraState{
  final List<LiveCameraEntity> data ;

  GetLiveCameraSuccessful({required this.data});
}

class GetLiveCameraFail extends LiveCameraState{
  final String errorMassage ;

  GetLiveCameraFail({required this.errorMassage});
}
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/camera_details/domain/entity/camer_entity.dart';
import 'package:anomatrix/features/camera_details/domain/repo/camera_details_repo.dart';
import 'package:dartz/dartz.dart';

class GetCameraDetailsUseCase {

  final CameraDetailsRepo cameraDetailsRepo;

  GetCameraDetailsUseCase({required this.cameraDetailsRepo});

  Future<Either<Failure,CameraEntity>> call({required int id})async{
    return await cameraDetailsRepo.getCameraDetails(id: id);
  }
}
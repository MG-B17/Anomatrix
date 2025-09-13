import 'package:anomatrix/features/home/domain/repo/repo.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure/failure.dart';
import '../entity/camera_entity.dart';

class LiveCameraUseCase {
  final LiveCameraRepo liveCameraRepo ;

  LiveCameraUseCase({required this.liveCameraRepo});

  Future<Either<Failure,List<LiveCameraEntity>>> call()async{
    return await liveCameraRepo.getLiveCamera();
  }
}
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/camera_details/domain/entity/camer_entity.dart';
import 'package:dartz/dartz.dart';

abstract class CameraDetailsRepo {

  Future<Either<Failure,CameraEntity>> getCameraDetails({required int id});
}
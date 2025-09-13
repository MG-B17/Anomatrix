import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/home/domain/entity/camera_entity.dart';
import 'package:dartz/dartz.dart';

abstract class LiveCameraRepo {

  Future<Either<Failure,List<LiveCameraEntity>>> getLiveCamera();
}
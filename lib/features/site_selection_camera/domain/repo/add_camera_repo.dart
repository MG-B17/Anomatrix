import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:dartz/dartz.dart';

import '../../data/model/add_camera_model.dart';

abstract class AddCameraRepo {

  Future<Either<Failure,Map<String,dynamic>>> addCamera ({required AddCameraModel addCameraModel});
}
import 'package:anomatrix/features/site_selection_camera/domain/repo/add_camera_repo.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure/failure.dart';
import '../../data/model/add_camera_model.dart';

class AddCameraUseCase {
  final AddCameraRepo addCameraRepo;

  AddCameraUseCase({required this.addCameraRepo});

  Future<Either<Failure,Map<String,dynamic>>> call ({required AddCameraModel addCameraModel})async{
    return await addCameraRepo.addCamera(addCameraModel: addCameraModel);
  }
}
import 'package:anomatrix/features/profile/domain/repo/profile_repo.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure/failure.dart';
import '../entity/user_data_entity.dart';

class UpdateUserDataUseCase {
  final ProfileRepo profileRepo;

  UpdateUserDataUseCase({required this.profileRepo});

  Future<Either<Failure, Map<String, dynamic>>> call({required UserDataEntity userData})async{
    return await profileRepo.updateProfile(userData: userData);
  }
}
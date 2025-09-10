import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/profile/domain/entity/user_data_entity.dart';
import 'package:anomatrix/features/profile/domain/repo/profile_repo.dart';
import 'package:dartz/dartz.dart';

class GetUserDataUseCase {
  final ProfileRepo profileRepo;

  GetUserDataUseCase({required this.profileRepo});

  Future<Either<Failure,UserDataEntity>> call()async{
    return await profileRepo.getUserData();
  }
}
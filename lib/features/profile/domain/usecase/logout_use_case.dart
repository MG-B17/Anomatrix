import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/profile/domain/repo/profile_repo.dart';
import 'package:dartz/dartz.dart';

class LogOutUseCase {
  final ProfileRepo profileRepo ;

  LogOutUseCase({required this.profileRepo});

  Future<Either<Failure,Map<String,dynamic>>>call ()async{
    return await profileRepo.logOut();
  }
}
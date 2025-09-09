import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/auth/login/domain/entity/login_entity.dart';
import 'package:anomatrix/features/auth/login/domain/repo/login_repo.dart';
import 'package:dartz/dartz.dart';

class LoginUseCase {

  final LoginRepo loginRepo;

  LoginUseCase({required this.loginRepo});

  Future<Either<Failure,Map<String,dynamic>>> call ({required LoginEntity loginEntity})async{
    return await loginRepo.login(loginEntity: loginEntity);
  }
}
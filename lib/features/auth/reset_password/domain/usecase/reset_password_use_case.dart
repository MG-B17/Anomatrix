import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/auth/reset_password/domain/repo/rest_password_repo.dart';
import 'package:dartz/dartz.dart';

class ResetPasswordUseCase {
  final ResetPasswordRepo resetPasswordRepo;

  ResetPasswordUseCase({required this.resetPasswordRepo});

  Future<Either<Failure,Map<String,dynamic>>> call({required String email})async{
    return await resetPasswordRepo.resetPassword(email: email);
  }
}
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:dartz/dartz.dart';

abstract class ResetPasswordRepo {
  
  Future<Either<Failure,Map<String,dynamic>>> resetPassword({required String email});
}
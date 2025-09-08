import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/auth/login/domain/entity/login_entity.dart';
import 'package:dartz/dartz.dart';

abstract class LoginRepo {

  Future<Either<Failure,String>> login ({required LoginEntity loginEntity});
}
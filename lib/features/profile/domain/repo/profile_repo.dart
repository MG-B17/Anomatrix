import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/profile/domain/entity/user_data_entity.dart';
import 'package:dartz/dartz.dart';

abstract class ProfileRepo {

  Future<Either<Failure,UserDataEntity>> getUserData();

  Future<Either<Failure,Map<String,dynamic>>> logOut();

  Future<Either<Failure,Map<String,dynamic>>> updateProfile({required UserDataEntity userData});
}
import 'package:anomatrix/core/errors/error_message.dart';
import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/core/helper/local_data_helper/cache_helper.dart';
import 'package:anomatrix/core/helper/local_data_helper/local_data_keys.dart';
import 'package:anomatrix/core/network/network_info.dart';
import 'package:anomatrix/features/profile/data/remote_data/profile_remote_data.dart';
import 'package:anomatrix/features/profile/domain/entity/user_data_entity.dart';
import 'package:anomatrix/features/profile/domain/repo/profile_repo.dart';
import 'package:dartz/dartz.dart';

class ProfileRepoImpl extends ProfileRepo{
  final ProfileRemoteData profileRemoteData;
  final NetworkInfo networkInfo;

  ProfileRepoImpl({required this.networkInfo,required this.profileRemoteData});
  @override
  Future<Either<Failure, UserDataEntity>> getUserData()async{
    if(await networkInfo.isConnected()){
      try{
        final result = await profileRemoteData.getUserData();
        return right(result);
      }on GetUserDataException catch(e){
        return left(GetProfileFailure(errorMessage:e.message));
      }
      on ServerException{
        return left(ServerFailure(errorMessage: ErrorStrings.serverError));
      }
    }else{
      return left(NetworkFailure(errorMessage: ErrorStrings.checkYouInternetConnection));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> logOut()async{
    if(await networkInfo.isConnected()){
      try{
        final result = await profileRemoteData.logOut();
        return right(result);
      }on ServerException{
        return left(ServerFailure(errorMessage:ErrorStrings.serverError));
      }on LogoutException catch(e){
        return Left(LoginFailure(errorMessage:e.message ));
      }
    }else{
      return left(NetworkFailure(errorMessage: ErrorStrings.checkYouInternetConnection));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> updateProfile({required UserDataEntity userData})async{
    if(await networkInfo.isConnected()){
      try{
        final result = await profileRemoteData.upDataProfile(userData: userData);
        return right(result);
      }on UpdateUserDataException catch(e){
        return left(UpdateProfileFailure(errorMessage:e.message));
      }
      on ServerException{
        return left(ServerFailure(errorMessage: ErrorStrings.serverError));
      }
    }else{
      return left(NetworkFailure(errorMessage: ErrorStrings.checkYouInternetConnection));
    }
  }
}
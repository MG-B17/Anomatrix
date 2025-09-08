import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/core/network/network_info.dart';
import 'package:anomatrix/features/auth/login/data/login_remote_data/login_remote_data.dart';
import 'package:anomatrix/features/auth/login/domain/entity/login_entity.dart';
import 'package:anomatrix/features/auth/login/domain/repo/login_repo.dart';
import 'package:dartz/dartz.dart';

class LoginRepoImpl extends LoginRepo{
  final LoginRemoteData loginRemoteData;
  final NetworkInfo networkInfo;

  LoginRepoImpl({required this.networkInfo,required this.loginRemoteData});
  @override
  Future<Either<Failure, String>> login({required LoginEntity loginEntity})async {
    if(await networkInfo.isConnected()){
      try{
        final result = await loginRemoteData.login(loginEntity: loginEntity);
        return right(result);
      }on ServerException{
        return left(ServerFailure());
      }
    }
    else{
      return left(NetworkFailure());
    }
  }

}
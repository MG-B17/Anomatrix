import 'package:anomatrix/core/errors/error_message.dart';
import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/core/network/network_info.dart';
import 'package:anomatrix/features/home/data/remote_data/live_camer_remote_data.dart';

import 'package:anomatrix/features/home/domain/entity/camera_entity.dart';

import 'package:dartz/dartz.dart';

import '../../domain/repo/repo.dart';

class LiveCameraRepoImpl  extends LiveCameraRepo{
  final LiveCameraRemoteData liveCameraRemoteData;
  final NetworkInfo networkInfo ;
  
  LiveCameraRepoImpl({required this.liveCameraRemoteData,required this.networkInfo});
  @override
  Future<Either<Failure, List<LiveCameraEntity>>> getLiveCamera()async{
    if(await networkInfo.isConnected()){
      try{
        final result = await liveCameraRemoteData.getLiveCamera();
        return right(result);
      }on LiveCameraException catch(e){
        return left(LiveCameraFailure(errorMessage: e.message));
      }on ServerException{
        return left(ServerFailure(errorMessage: ErrorStrings.serverError));
      }
    }else{
      return left(NetworkFailure(errorMessage: ErrorStrings.checkYouInternetConnection));
    }
  }
}
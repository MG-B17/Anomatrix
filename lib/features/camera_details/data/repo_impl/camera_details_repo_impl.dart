import 'package:anomatrix/core/errors/error_message.dart';
import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/core/network/network_info.dart';
import 'package:anomatrix/features/camera_details/data/remote_data/camera_datails_remote_data.dart';
import 'package:anomatrix/features/camera_details/domain/entity/camer_entity.dart';
import 'package:anomatrix/features/camera_details/domain/repo/camera_details_repo.dart';
import 'package:dartz/dartz.dart';

class CameraDetailsRepoImpl extends CameraDetailsRepo{

  final CameraDetailsRemoteData cameraDetailsRemoteData;
  final NetworkInfo networkInfo;

  CameraDetailsRepoImpl({required this.cameraDetailsRemoteData,required this.networkInfo});

  @override
  Future<Either<Failure, CameraEntity>> getCameraDetails({required int id})async {
    if(await networkInfo.isConnected()){
      try{
        final result = await cameraDetailsRemoteData.getCameraDetails(id: id);
        return right(result);
      }on CameraDetailsException catch(e){
        return left(CameraDetailsFailure(errorMessage: e.message));
      }
      on ServerException{
        return left(ServerFailure(errorMessage: ErrorStrings.serverError));
      }
    }else{
      return left(NetworkFailure(errorMessage: ErrorStrings.checkYouInternetConnection));
    }
  }

}
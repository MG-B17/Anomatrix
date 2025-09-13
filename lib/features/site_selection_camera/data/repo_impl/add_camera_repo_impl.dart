import 'package:anomatrix/core/errors/error_message.dart';
import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/core/network/network_info.dart';
import 'package:anomatrix/features/site_selection_camera/data/model/add_camera_model.dart';
import 'package:anomatrix/features/site_selection_camera/data/remote_data/add_camera_remote_data.dart';
import 'package:anomatrix/features/site_selection_camera/domain/repo/add_camera_repo.dart';
import 'package:dartz/dartz.dart';

class AddCameraRepoImpl extends AddCameraRepo{
  final AddCameraRemoteData addCameraRemoteData;
  final NetworkInfo networkInfo;
  AddCameraRepoImpl({required this.addCameraRemoteData,required this.networkInfo});

  @override
  Future<Either<Failure,Map<String, dynamic>>> addCamera({required AddCameraModel addCameraModel})async {
    if(await networkInfo.isConnected()){
      try{
        final result = await addCameraRemoteData.addCameraRemoteData(addCameraModel: addCameraModel);
        return right(result);
      }on ServerException{
        return left(ServerFailure(errorMessage: ErrorStrings.serverError));
      }on AddCameraException catch(e){
        return left(AddCameraFailure(errorMessage: e.message));
      }
    }else{
      return left(NetworkFailure(errorMessage: ErrorStrings.checkYouInternetConnection));
    }
  }

}
import 'package:anomatrix/core/errors/error_message.dart';
import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/core/network/network_info.dart';
import 'package:anomatrix/features/dashboard/data/remote_data/get_dashboard_remote_data.dart';
import 'package:anomatrix/features/dashboard/domain/entity/dashboard_entity.dart';
import 'package:anomatrix/features/dashboard/domain/repo/dashboard_repo.dart';
import 'package:dartz/dartz.dart';

class DashboardRepoImpl extends DashboardRepo{
  final GetDashboardRemoteData getDashboardRemoteData;
  final NetworkInfo networkInfo;

  DashboardRepoImpl({required this.getDashboardRemoteData,required this.networkInfo});

  @override
  Future<Either<Failure, DashboardEntity>> getDashboard()async{
    if(await networkInfo.isConnected()){
      try{
        final result = await getDashboardRemoteData.getDashboard();
        return right(result);
      }on DashboardException catch(e){
        return left(DashboardFailure(errorMessage:e.message));
      }on ServerException{
        return left(ServerFailure(errorMessage: ErrorStrings.serverError));
      }
    }else{
      return left(NetworkFailure(errorMessage: ErrorStrings.checkYouInternetConnection));
    }
  }

}
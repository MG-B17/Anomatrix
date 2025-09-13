import 'package:anomatrix/core/errors/error_message.dart';
import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/core/network/network_info.dart';
import 'package:anomatrix/features/site_selection_camera/data/remote_data/site_selection_remote_data.dart';
import 'package:anomatrix/features/site_selection_camera/domain/entity/site_selection_entity.dart';
import 'package:anomatrix/features/site_selection_camera/domain/repo/site_selection_repo.dart';
import 'package:dartz/dartz.dart';

class SiteSelectionRepoImpl extends SiteSelectionRepo{
  final SiteSelectionRemoteData selectionRemoteData;
  final NetworkInfo networkInfo;

  SiteSelectionRepoImpl({required this.selectionRemoteData,required this.networkInfo});
  @override
  Future<Either<Failure, SiteSelectionEntity>> getSiteSelection()async{
   if(await networkInfo.isConnected()){
     try{
       final result = await selectionRemoteData.getSiteSelection();
       return right(result);
     }on ServerException{
       return left(ServerFailure(errorMessage: ErrorStrings.serverError));
     }on SiteSelectionException catch(e){
       return left(SiteSelectionFailure(errorMessage: e.message));
     }
   }else{
     return left(NetworkFailure(errorMessage: ErrorStrings.checkYouInternetConnection));
   }
  }

}
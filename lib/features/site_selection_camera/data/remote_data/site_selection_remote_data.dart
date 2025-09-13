import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:anomatrix/core/utils/variable/variables.dart';
import 'package:anomatrix/features/site_selection_camera/domain/entity/site_selection_entity.dart';
import 'package:dio/dio.dart';

class SiteSelectionRemoteData {
  
  Future<SiteSelectionEntity> getSiteSelection()async{
    try{
      final result =await DioHelper.getData(url: ApiEndPoint.siteSelection,headers: {"Authorization":"Bearer ${Variables.token}"});
      final data = SiteSelectionEntity.formJson(json: result?.data);
      print(data);
      return data;
    }catch(e){
      if(e is DioException){
        throw SiteSelectionException(message: e.response!.data!.toString());
      }else{
        print(e.toString());
        throw ServerException();
      }
    }
        
  }
}
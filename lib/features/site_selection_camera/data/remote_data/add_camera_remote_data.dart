import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:dio/dio.dart';

import '../../../../core/utils/variable/variables.dart';
import '../model/add_camera_model.dart';

class AddCameraRemoteData {
  
  Future<Map<String,dynamic>> addCameraRemoteData ({required AddCameraModel addCameraModel})async{
    try{
      final result = await DioHelper.postData(
          url: ApiEndPoint.addCamera,
          headers:{"Authorization":"Bearer ${Variables.token}"} ,
          data:addCameraModel.toJson());
      print("data :${result?.data}");
      return result?.data;
    }catch(e){
      if(e is DioException){
        throw AddCameraException(message: e.response?.data);
      }
      else{
        throw ServerException();
      }
    }
  }
}
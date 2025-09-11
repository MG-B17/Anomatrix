import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:anomatrix/features/camera_details/domain/entity/camer_entity.dart';
import 'package:dio/dio.dart';

import '../../../../core/utils/variable/variables.dart';

class CameraDetailsRemoteData {

  Future<CameraEntity> getCameraDetails({required int id})async{
    try{
      final result = await DioHelper.getData(url:"/api/Cameras/$id",headers:{
        "Authorization":"Bearer ${Variables.token}"
      });
      return CameraEntity.formJson(json: result?.data);
    }catch (e){
      if(e is DioException){
        throw CameraDetailsException(message: e.response!.data["title"]);
      }else{
        throw ServerException();
      }
    }
  }
}
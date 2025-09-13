import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:dio/dio.dart';

import '../../../../core/utils/variable/variables.dart';
import '../../domain/entity/camera_entity.dart';

class LiveCameraRemoteData {

  Future<List<LiveCameraEntity>> getLiveCamera()async{
    try{
      final result = await DioHelper.getData(url: ApiEndPoint.liveCamera,headers: {"Authorization":"Bearer ${Variables.token}"});
      print(LiveCameraEntity.fromJsonList(result?.data).toString());
      return LiveCameraEntity.fromJsonList(result?.data);
    }catch(e){
      if(e is DioException){
        throw LiveCameraException(message: e.response?.data);
      }else{
        throw ServerException();
      }
    }
  }
}
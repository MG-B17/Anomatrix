import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:anomatrix/features/auth/login/domain/entity/login_entity.dart';
import 'package:dio/dio.dart';


class LoginRemoteData {

  Future<Map<String,dynamic>>login({required LoginEntity loginEntity})async{
    try{
     final result =  await DioHelper.postData(url: ApiEndPoint.login, data:{
        "userName":loginEntity.userName,
        "password":loginEntity.password,
      });
     return result?.data;
    }catch (e){
      if (e is DioException){
        throw LoginException(error: e.response?.data["message"]);
      }else {
        throw ServerException();
      }
    }
  }
}
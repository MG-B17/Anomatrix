import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:anomatrix/features/auth/login/domain/entity/login_entity.dart';
import 'package:dio/dio.dart';

class LoginRemoteData {

  Future<String>login({required LoginEntity loginEntity})async{
    try{
     final result = await DioHelper.postData(url: ApiEndPoint.login, data:{
        "userName":loginEntity.userName,
        "password":loginEntity.password,
      }).then((value){
        print(value);
     });
     print(result);
      return "LoginSuccess";
    }on DioException{
      throw ServerException();
    }
  }
}
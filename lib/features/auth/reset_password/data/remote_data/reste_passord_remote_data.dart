import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:dio/dio.dart';

class ResetPasswordRemoteData {

  Future<Map<String,dynamic>> resetPassword ({required String email})async{
    try{
      final result = await DioHelper.postData(url: ApiEndPoint.resetPassword,query:{"email":email});
      return result?.data;
    }catch(e){
      if(e is DioException){
        throw ResetPasswordException(message: e.response?.data);
      }else{
        throw ServerException();
      }
    }
  }
}
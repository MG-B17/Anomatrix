import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:anomatrix/core/utils/variable/variables.dart';
import 'package:anomatrix/features/profile/domain/entity/user_data_entity.dart';
import 'package:dio/dio.dart';

import '../../../../core/helper/local_data_helper/cache_helper.dart';
import '../../../../core/helper/local_data_helper/local_data_keys.dart';

class ProfileRemoteData {
  Future<UserDataEntity> getUserData ()async{
    try{
        final result = await  DioHelper.getData(url: ApiEndPoint.getProfile, headers: {
            "Authorization":"Bearer ${Variables.token}"
          });
        final UserDataEntity userData = UserDataEntity(
            image:result?.data["imageUrl"],
            role:result?.data["role"],
            name:result?.data["name"],
            email:result?.data["email"],
            phoneNumber:result?.data["phoneNumber"],
            company:result?.data["company"],
            location:result?.data["location"]
        );
        return userData;
    }catch(e){
      if(e is DioException){
      throw GetUserDataException(message: e.response?.data);
      }else{
       throw ServerException();
      }
    }
  }

  Future<Map<String,dynamic>> logOut ()async {
    try{
      final result = await DioHelper.postData(url: ApiEndPoint.logOut,headers: {
        "Authorization":"Bearer ${Variables.token}"});
      CacheHelper.removeData(key:LocalDataKeys.token);
      Variables.token="";
      return result?.data;
    }catch(e){
      if(e is DioException){
       throw LogoutException(message: e.response?.data);
      }else{
        throw ServerException();
      }
    }
  }
}
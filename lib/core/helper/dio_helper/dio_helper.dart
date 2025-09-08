
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:dio/dio.dart';

class DioHelper {

 static  Dio? dio ;

  static void initialDio (){
    dio = Dio(
      BaseOptions(
        baseUrl: "http://drifters.runasp.net:44326",
        receiveDataWhenStatusError: true,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers:{
          'Content-Type': 'application/json',
          'accept': '*/*'
        }
      )
    );
  }

static test ()async{
   await dio?.get(ApiEndPoint.login,queryParameters: {"userName":"loginEntity.userName",
      "password":"loginEntity.password",}).then((value){print(value.data);}).catchError((error){print(error.toString());});
  }

 static Future getData ({required String url, required Map<String,dynamic> data})async{
    return await dio?.get(url,queryParameters: data);
  }

 static Future postData ({required String url ,required Map<String,dynamic> data})async{
    return await dio?.get(url,data: data);
  }

 static Future putData ({required String url ,required Map<String,dynamic> data})async{
    return await dio?.put(url,data: data);
  }

 static Future deleteData ({required String url ,required Map<String,dynamic> data})async{
    return await dio?.delete(url,data: data);
  }
}
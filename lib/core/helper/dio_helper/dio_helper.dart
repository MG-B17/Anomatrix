
import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:dio/dio.dart';

class DioHelper {

 static  Dio? dio ;

  static void initialDio (){
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndPoint.baseUrl,
        receiveTimeout:const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        receiveDataWhenStatusError: true,
          headers:{
          'Content-Type': 'application/json',
          'accept': '*/*'
        }
      )
    );
  }

 static Future<Map<String,dynamic>> getData ({required String url, required Map<String,dynamic> data})async{
    try{
      final result =  await dio?.get(url,data: data);
      return result?.data;
    }catch (e){
      if (e is DioException){
        return e.response?.data;
      }else {
        return {"error":e.toString()};
      }
    }
  }

 static Future<Response?> postData ({required String url ,required Map<String,dynamic> data})async{
    return await dio?.post(url,data: data);
  }

 static Future putData ({required String url ,required Map<String,dynamic> data})async{
    return await dio?.put(url,data: data);
  }

 static Future deleteData ({required String url ,required Map<String,dynamic> data})async{
    return await dio?.delete(url,data: data);
  }
}
import 'package:dio/dio.dart';

class DioHelper {

  Dio? dio ;

  void initialDio ()async{
    dio = Dio(
      BaseOptions(
        baseUrl: "",
        receiveDataWhenStatusError: true,
      )
    );
  }

  Future getData ({required String url, required Map<String,dynamic> data})async{
    return await dio?.get(url,queryParameters: data);
  }

  Future postData ({required String url ,required Map<String,dynamic> data})async{
    return await dio?.get(url,data: data);
  }

  Future putData ({required String url ,required Map<String,dynamic> data})async{
    return await dio?.put(url,data: data);
  }

  Future deleteData ({required String url ,required Map<String,dynamic> data})async{
    return await dio?.delete(url,data: data);
  }
}
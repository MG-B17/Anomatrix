import 'package:dio/dio.dart';

class UploadVideoRemoteData {

  static Dio? dio ;

  Future<Response?> uploadVideo({required video })async{
    final result = await  dio?.get("https://8000-dep-01k4skjdyfyda9zpn053x7h6sf-d.cloudspaces.litng.ai/",data:{
      "":video
    },options: Options(headers: {
      "Authorization":"Bearer 4326ff8f-326b-4464-a103-dc7c493b85cf"
    }));
    return result?.data;
  }
}
import 'dart:io';

import 'package:anomatrix/core/errors/error_message.dart';
import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/features/full_video_detection/data/model/video_detection_response_model.dart';
import 'package:anomatrix/features/full_video_detection/domain/entity/video_detection_response.dart';
import 'package:dio/dio.dart';

class UploadVideoRemoteData {

  static Dio? dio ;

  static void initialDio (){
    dio = Dio(
        BaseOptions(
            baseUrl:"https://8000-dep-01k4skjdyfyda9zpn053x7h6sf-d.cloudspaces.litng.ai/" ,
            receiveDataWhenStatusError: true,
            headers:{
              'Content-Type': 'application/json',
            }
        )
    );
  }

  Future<VideoDetectionResponseEntity> uploadVideo({required File video}) async {
    try {
      final result = await dio?.post(
        "analyze-video/",
        data: FormData.fromMap({
          "file": await MultipartFile.fromFile(video.path),
        }),
        options: Options(headers: {
          "Content-Type": "multipart/form-data",
          "Authorization": "Bearer 4326ff8f-326b-4464-a103-dc7c493b85cf",
        }),
      );
      final response = VideoDetectionResponseModel.formJason(json: result?.data);
      return response.result;
    } catch (e) {
      if (e is DioException) {
        print(e.response?.data);
        throw VideoDetectionException(message:ErrorStrings.videoDetectionServerNotAvailable);
      }else{
        throw ServerException();
      }
    }
  }

}
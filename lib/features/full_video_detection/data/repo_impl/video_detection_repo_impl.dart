import 'dart:io';
import 'package:anomatrix/core/errors/error_message.dart';
import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/core/network/network_info.dart';
import 'package:anomatrix/features/full_video_detection/data/remote_data/upload_video_remote_data.dart';
import 'package:anomatrix/features/full_video_detection/domain/entity/video_detection_response.dart';
import 'package:anomatrix/features/full_video_detection/domain/repo/video_detection_repo.dart';
import 'package:dartz/dartz.dart';

class VideoDetectionRepoImpl extends VideoDetectionRepo{
  final UploadVideoRemoteData uploadVideoRemoteData;
  final NetworkInfo networkInfo;

  VideoDetectionRepoImpl({required this.uploadVideoRemoteData,required this.networkInfo});
  @override
  Future<Either<Failure, VideoDetectionResponseEntity>> videoDetection({required File file})async {
    if(await networkInfo.isConnected()){
      try{
        final result = await uploadVideoRemoteData.uploadVideo(video:file);
        return right(result);
      }on ServerException{
        return left(ServerFailure(errorMessage: ErrorStrings.serverError));
      }on VideoDetectionException catch(e){
        return left(VideoDetectionFailure(errorMessage: e.message));
      }
    }else{
      return left(NetworkFailure(errorMessage: ErrorStrings.checkYouInternetConnection));
    }
  }

}
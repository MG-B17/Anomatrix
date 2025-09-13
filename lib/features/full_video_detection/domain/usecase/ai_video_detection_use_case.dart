import 'dart:io';

import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/full_video_detection/domain/entity/video_detection_response.dart';
import 'package:anomatrix/features/full_video_detection/domain/repo/video_detection_repo.dart';
import 'package:dartz/dartz.dart';

class AiVideoDetectionUseCase {
  final VideoDetectionRepo videoDetectionRepo;

  AiVideoDetectionUseCase({required this.videoDetectionRepo});

  Future<Either<Failure,VideoDetectionResponseEntity>> call({required File file })async{
    return await videoDetectionRepo.videoDetection(file: file);
  }
}
import 'dart:io';

import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:dartz/dartz.dart';

import '../entity/video_detection_response.dart';

abstract class VideoDetectionRepo {

  Future<Either<Failure,VideoDetectionResponseEntity>> videoDetection ({required File file });
}
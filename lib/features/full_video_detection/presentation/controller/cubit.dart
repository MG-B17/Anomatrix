import 'dart:io';

import 'package:anomatrix/features/full_video_detection/domain/usecase/ai_video_detection_use_case.dart';
import 'package:anomatrix/features/full_video_detection/presentation/controller/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class VideoDetectionCubit extends Cubit<VideoDetectionStates>{

  final AiVideoDetectionUseCase aiVideoDetectionUseCase;

  VideoDetectionCubit({required this .aiVideoDetectionUseCase}):super(InitialVideoDetectionState());

  static VideoDetectionCubit get(context)=>BlocProvider.of(context);

   File? videoFile =null;
   late VideoPlayerController videoPlayerController;
   bool isVideoPlaying = true;
   bool startDetected = false;

  Future<File?> selectVideoFromGallery()async{
    try{
      emit(LoadingSelectVideo());
      final videoPicker = ImagePicker();
      final XFile? video = await videoPicker.pickVideo(source: ImageSource.gallery);
      if(video != null){
        videoFile = File(video.path);
        videoPlayerController= VideoPlayerController.file(videoFile!);
        await videoPlayerController.initialize();
        videoPlayerController.play();
        emit(VideoSelected());
        return videoFile;
      }else{
        videoPlayerController.pause();
        emit(NoVideoSelected());
        return null;
      }
    }catch (e){
      videoPlayerController.pause();
      emit(NoVideoSelected());
      return null;
    }
  }

  Future<void> getAiVideoDetection({required File video })async{
    startDetected =true;
    emit(LoadingVideoDetectionResponse());
    final result = await aiVideoDetectionUseCase(file: video);
    result.fold(
            (failure){
              videoFile=null;
              emit(GetVideoDetectionResponseFail(message: failure.errorMessage));
              },
            (data)=>emit(GetVideoDetectionResponseSuccessful(videoDetectionResponseEntity: data))
    );
  }

  Future<void> playVideo()async {
    if(isVideoPlaying){
      videoPlayerController.pause();
      isVideoPlaying = false;
      emit(StopVideo());
    }else{
      videoPlayerController.play();
      isVideoPlaying = true;
      emit(PlayVideo());
    }
  }
}
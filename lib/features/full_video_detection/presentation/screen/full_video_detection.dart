import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/custom_app_bar.dart';
import 'package:anomatrix/core/utils/widgets/error_dialog.dart';
import 'package:anomatrix/core/utils/widgets/loading_widget.dart';
import 'package:anomatrix/core/utils/widgets/screen_padding.dart';
import 'package:anomatrix/core/utils/widgets/video_player.dart';
import 'package:anomatrix/features/full_video_detection/presentation/controller/cubit.dart';
import 'package:anomatrix/features/full_video_detection/presentation/controller/state.dart';
import 'package:anomatrix/features/full_video_detection/presentation/widget/result_list.dart';
import 'package:anomatrix/features/full_video_detection/presentation/widget/result_widget.dart';
import 'package:anomatrix/features/full_video_detection/presentation/widget/upload_video_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widget/custom_loading.dart';
import '../widget/detec_video_custom_Button.dart';

class FullVideoDetection extends StatelessWidget {
  const FullVideoDetection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(screenTittle: AppStrings.fullVideoDetection, context: context),
      body: BlocConsumer<VideoDetectionCubit,VideoDetectionStates>(
        listener:(context,state){
          if(state is GetVideoDetectionResponseFail){
            showDialog(context: context, builder:(context)=>AppDialog(errorMessage:state.message));
          }
        },
        builder:(context,state){
          var cubit =  VideoDetectionCubit.get(context);
         return ScreenPadding(
            widget: SingleChildScrollView(
              child: Column(
                children: [
                  cubit.videoFile==null? UploadVideoWidget():CustomVideoPlayer(
                    iconController:cubit.isVideoPlaying?Icons.pause:Icons.play_arrow,
                    videoPlayerController:cubit.videoPlayerController,
                  ),
                  cubit.videoFile!=null && cubit.startDetected==false? DetectVideoCustomButton(onTap: (){
                    cubit.getAiVideoDetection(video: cubit.videoFile!);
                  }):SizedBox.shrink(),
                  state is LoadingVideoDetectionResponse? CustomLoading():SizedBox.shrink(),
                  state is GetVideoDetectionResponseSuccessful? ResultList(videoDetectionResponseEntity: state.videoDetectionResponseEntity) :SizedBox.shrink()
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

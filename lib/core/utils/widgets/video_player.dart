import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';

import '../color/color_manager.dart';

class CustomVideoPlayer extends StatelessWidget {
  const CustomVideoPlayer({super.key,required this.videoPlayerController,required this.iconController});
  final VideoPlayerController videoPlayerController;
  final IconData iconController ;

  @override
  Widget build(BuildContext context) {
    return Container(
      width:double.infinity ,
      height:217.h,
      decoration: BoxDecoration(
          color: ColorManager.containerColor,
          borderRadius: BorderRadius.circular(17.r),
          border: Border.all(color: ColorManager.strokeContainerColor)
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child:Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width:double.infinity ,
            height:217.h,
            decoration: BoxDecoration(
                color: ColorManager.containerColor,
                borderRadius: BorderRadius.circular(17.r),
                border: Border.all(color: ColorManager.strokeContainerColor)
            ),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: AspectRatio(
                aspectRatio: videoPlayerController.value.aspectRatio,
                child: VideoPlayer(videoPlayerController)
            ),
          ),
        ],
      ),
    );
  }
}

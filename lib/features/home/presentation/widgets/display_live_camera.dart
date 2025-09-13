import 'package:anomatrix/core/utils/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';

import '../../../../config/navigation/navigation.dart';
import '../../../../core/utils/color/color_manager.dart';
import '../../../camera_details/presentation/screen/camera_details.dart';

class DisPlayLiveCamera extends StatefulWidget {
  const DisPlayLiveCamera({super.key, required this.url, required this.id});

  final int id;
  final String url;

  @override
  State<DisPlayLiveCamera> createState() => _DisPlayLiveCameraState();
}

class _DisPlayLiveCameraState extends State<DisPlayLiveCamera> {
  late VideoPlayerController videoPlayerController;
  Future<void>? initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    videoPlayerController =
        VideoPlayerController.networkUrl(Uri.parse(widget.url));
    initializeVideoPlayerFuture = videoPlayerController.initialize().then((_) {
      videoPlayerController.setLooping(true);
      videoPlayerController.play();
      setState(() {}); });
  }

  @override
  void dispose() {
    videoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
      child: InkWell(
        onTap: () {
          PushNavigation().navigation(
            context: context,
            screen: CameraDetails(url: widget.url,id: widget.id),
          );
        },
        child: Container(
          width: double.infinity,
          height: 190.h,
          decoration: BoxDecoration(
            color: ColorManager.greyColor,
            borderRadius: BorderRadius.circular(10.r),
          ),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: FutureBuilder(
            future: initializeVideoPlayerFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done &&
                  videoPlayerController.value.isInitialized) {
                return AspectRatio(
                  aspectRatio: videoPlayerController.value.aspectRatio,
                  child: VideoPlayer(videoPlayerController),
                );
              } else {
                return const LoadingWidget();
              }
            },
          ),
        ),
      ),
    );
  }
}

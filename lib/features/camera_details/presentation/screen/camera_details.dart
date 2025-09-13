import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/custom_app_bar.dart';
import 'package:anomatrix/core/utils/widgets/loading_widget.dart';
import 'package:anomatrix/core/utils/widgets/screen_padding.dart';
import 'package:anomatrix/features/camera_details/presentation/controller/cubit.dart';
import 'package:anomatrix/features/camera_details/presentation/controller/state.dart';
import 'package:anomatrix/features/camera_details/presentation/widget/camera_info.dart';
import 'package:anomatrix/features/camera_details/presentation/widget/dispaly_camera.dart';
import 'package:anomatrix/features/camera_details/presentation/widget/quick_actions.dart';
import 'package:anomatrix/features/home/presentation/widgets/display_live_camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:anomatrix/core/di/di.dart'as di;

import '../../../../core/utils/widgets/error_widget.dart';


class CameraDetails extends StatelessWidget {
  const CameraDetails({super.key,required this.id,required this.url});
  final int id;
  final String url ;

  @override
  Widget build(BuildContext context) {
    print(id);
    return Scaffold(
      appBar: customAppBar(screenTittle: AppStrings.cameraDetails, context: context),
      body: BlocProvider(
        create: (context)=>di.sl<CameraDetailsCubit>()..getCameraDetails(id: id+1),
        child: BlocConsumer<CameraDetailsCubit,CameraDetailsStates>(
          listener:(context,state){},
          builder:(context,state){
            if(state is LoadingCameraDetails){
              return LoadingWidget();
            }else if (state is GetCameraDetailsSuccessful){
              return ScreenPadding(
                widget: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 18.h,
                    children: [
                      DisPlayLiveCamera(url: url, id: id),
                      CameraInfo(
                        type:state.cameraEntity.type,
                        cameraLocation:state.cameraEntity.cameraLocation ,
                        status:state.cameraEntity.status,
                      ),
                      QuickActions(),
                    ],
                  ),
                ),
              );
            }else if(state is GetCameraDetailsFail){
              return UnexpectedErrorWidget(message: state.message,);
            }
            else{
              return SizedBox.shrink();
            }
          },

        ),
      ),
    );
  }
}

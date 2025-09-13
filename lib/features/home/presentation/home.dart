import 'package:anomatrix/core/utils/color/color_manager.dart';
import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/error_widget.dart';
import 'package:anomatrix/core/utils/widgets/loading_widget.dart';
import 'package:anomatrix/features/home/presentation/controller/cubit.dart';
import 'package:anomatrix/features/home/presentation/controller/state.dart';
import 'package:anomatrix/features/home/presentation/widgets/display_live_camera.dart';
import 'package:anomatrix/features/home/presentation/widgets/drawer/app_drawer.dart';
import 'package:anomatrix/features/home/presentation/widgets/home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:anomatrix/core/di/di.dart'as di ;

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>di.sl<LiveCameraCubit>(),
      child: Scaffold(
        drawer: AppDrawer(),
        body: CustomScrollView(
          slivers: <Widget>[
            HomeAppBar(),
            SliverPadding(padding:EdgeInsets.only(top: 10.h,right: 16.w,left: 16.w,),sliver: SliverToBoxAdapter(
              child: Text(
                AppStrings.liveCamera,
                style: TextStyle(
                    color: ColorManager.textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp
                ),
              ),
            ),),
            BlocConsumer<LiveCameraCubit,LiveCameraState>(
              listener: (context,state){},
                builder:(context,state) {
                if(state is GetLiveCameraSuccessful){
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      childCount:state.data.length,
                          (context,index)=>DisPlayLiveCamera(
                        url:state.data[index].url,
                        id:state.data[index].id,
                      ),
                    ),
                  );
                }else if(state is LoadingGetLiveCamera){
                  return SliverToBoxAdapter(child: LoadingWidget());
                }else if(state is GetLiveCameraFail){
                  return UnexpectedErrorWidget(message: state.errorMassage);
                }
                else{
                  return SliverToBoxAdapter(child: SizedBox.shrink(),);
                }

              }
            )
          ],
        ),
      ),
    );
  }
}

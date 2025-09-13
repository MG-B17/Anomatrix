import 'package:anomatrix/core/utils/strings/app_strings.dart';
import 'package:anomatrix/core/utils/widgets/custom_app_bar.dart';
import 'package:anomatrix/core/utils/widgets/error_widget.dart';
import 'package:anomatrix/core/utils/widgets/loading_widget.dart';
import 'package:anomatrix/features/dashboard/presentation/controller/cubit.dart';
import 'package:anomatrix/features/dashboard/presentation/controller/state.dart';
import 'package:anomatrix/features/dashboard/presentation/widgets/dashboards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/color/color_manager.dart';
import '../widgets/camera_status.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: customAppBar(screenTittle: AppStrings.dashboard, context: context),
      body: BlocConsumer<DashboardCubit,DashboardStates>(
        listener: (context,state){},
        builder: (context,state){
          if(state is LoadingGetDashboard){
            return LoadingWidget();
          }
          else if(state is GetDashboardSuccessful){
            return CustomScrollView(
              slivers: <Widget>[
                DashBoards(
                  totalAlertNumber:state.data.totalAlerts,
                  activeCameraNumber:state.data.activeCameras,
                  criticalEventsNumber:state.data.criticalEvents,
                ),
                SliverPadding(
                  padding:EdgeInsets.only(top: 16.h,right: 16.w,left: 16.w,),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      AppStrings.cameraStatus,
                      style: TextStyle(
                          color: ColorManager.textColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18.sp
                      ),
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                      childCount:state.data.cameraStatus.length ,
                          (context,index)=>CameraStatus(
                            id:state.data.cameraStatus[index].id,
                            userName:state.data.cameraStatus[index].name,
                            enabled:state.data.cameraStatus[index].enabled,
                          )),
                ),
              ],
            );
          }
          else if(state is GetDashboardFail){
            return UnexpectedErrorWidget(message: state.message);
          }
          else{
            return SizedBox.shrink();
          }
        },
      ),
    );
  }
}

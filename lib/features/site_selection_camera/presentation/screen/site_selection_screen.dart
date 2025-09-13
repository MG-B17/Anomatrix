import 'package:anomatrix/core/utils/widgets/custom_button.dart';
import 'package:anomatrix/core/utils/widgets/loading_widget.dart';
import 'package:anomatrix/core/utils/widgets/screen_padding.dart';
import 'package:anomatrix/features/site_selection_camera/domain/entity/site_selection_entity.dart';
import 'package:anomatrix/features/site_selection_camera/presentation/controller/cubit.dart';
import 'package:anomatrix/features/site_selection_camera/presentation/screen/camera_setup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../config/navigation/navigation.dart';
import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';
import '../../../../core/utils/widgets/custom_app_bar.dart';
import '../controller/state.dart';
import '../widget/Item_Button.dart';
import '../widget/custom_texet.dart';
import '../widget/drop_down_list.dart';
import 'package:anomatrix/core/di/di.dart'as di;



class SiteSelectionScreen extends StatelessWidget {
SiteSelectionScreen({super.key});
  final TextEditingController nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    late final SiteSelectionEntity? siteSelectionEntity ;
    return Scaffold(
        backgroundColor: ColorManager.primaryColor,
        appBar: customAppBar(
          screenTittle: AppStrings.selectyoursite,
          context: context,
        ),
        body:BlocProvider(
          create: (context)=>di.sl<SiteSelectionCubit>(),
          child: BlocConsumer<SiteSelectionCubit,SiteSelectioStates>(
            listener:(context,state){
              if(state is GetSiteSelectioSuccessful){
                siteSelectionEntity = state.data;
              }
            },
            builder:(context,state){
                var cubit = SiteSelectionCubit.get(context);
                if(state is LoadingSiteSelectio){
                  return LoadingWidget();
                }else if(siteSelectionEntity!=null){
                  return ScreenPadding(
                    widget: CustomScrollView(
                      slivers: <Widget>[
                        CustomDropdownWidget(
                          hintText:cubit.displayValue ?? "Select site type",
                          value: siteSelectionEntity!.entityTypes.contains(cubit.displayValue) ?cubit.displayValue : null,
                          items: siteSelectionEntity!.entityTypes,
                          onChanged: (newValue) {
                            SiteSelectionCubit.get(context).selectDropDownItem(newValue: newValue);
                          },
                        ),
                        SliverPadding(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          sliver: SliverToBoxAdapter(
                            child: SiteSelectionFormFiled(
                              hintText: AppStrings.name,
                              controller: nameController,
                            ),
                          ),
                        ),
                        siteSelectionEntity!.userSites!.isNotEmpty? SliverPadding(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          sliver: SliverToBoxAdapter(
                            child: Text(
                              "Or Select From your Site",
                              style: TextStyle(color: ColorManager.textColor, fontSize: 18,textBaseline: TextBaseline.alphabetic),
                            ),
                          ),
                        ):SliverToBoxAdapter(child: SizedBox.shrink()),
                        siteSelectionEntity!.userSites!.isNotEmpty? SliverList(
                            delegate: SliverChildBuilderDelegate(
                                    (context,index)=>SiteListItem(
                                  title: siteSelectionEntity!.userSites![index].name,
                                  subtitle: AppStrings.camear152,
                                  isSelected: cubit.selectedListItemTitle == siteSelectionEntity!.userSites![index].name,
                                  onTap: () {
                                    cubit.selectFormUserSite(siteName: siteSelectionEntity!.userSites![index].name);
                                  },
                                ),
                                childCount: siteSelectionEntity!.userSites!.length
                            )
                        ):SliverToBoxAdapter(child: SizedBox.shrink()),
                        SliverPadding(
                          padding: EdgeInsets.symmetric(vertical: 15.h),
                          sliver: SliverToBoxAdapter(
                            child: CustomButton(
                                buttonColor: Color(0xFF1D5297),
                                onTap: (){
                                  PushNavigation().navigation(context: context, screen: CameraSetup());
                                  cubit.close();
                                }, buttonText: AppStrings.continuee, width: 19.w),
                          ),
                        )
                      ],
                    ),
                  );
                }else{
                  return SizedBox.shrink();
                }
            },
          ),
        )
    );
  }
}

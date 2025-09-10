import 'package:anomatrix/core/utils/widgets/custom_button.dart';
import 'package:anomatrix/features/site_selection_camera/presentation/screen/camera_setup.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../config/navigation/navigation.dart';
import '../../../../core/utils/color/color_manager.dart';
import '../../../../core/utils/strings/app_strings.dart';
import '../../../../core/utils/widgets/custom_app_bar.dart';
import '../../../../core/utils/widgets/custom_text_field.dart';
import '../widget/Item_Button.dart';
import '../widget/custom_texet.dart';
import '../widget/drop_down_list.dart';

class SiteSelectionScreen extends StatefulWidget {
  const SiteSelectionScreen({super.key});

  @override
  State<SiteSelectionScreen> createState() => _SiteSelectionScreenState();
}

class _SiteSelectionScreenState extends State<SiteSelectionScreen> {
  String? _displayValue;
  String? _selectedListItemTitle;
  final List<String> _siteTypes = ['Mall', 'Hospital', 'House', 'Factory'];

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      appBar: customAppBar(
        screenTittle: AppStrings.selectyoursite,
        context: context,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: ListView(
          children: [
            SizedBox(height: 60),
            CustomDropdownWidget(
              hintText: _displayValue ?? "Select site type",
              value: _siteTypes.contains(_displayValue) ? _displayValue : null,
              items: _siteTypes,
              onChanged: (newValue) {
                setState(() {
                  _displayValue = newValue;
                  _selectedListItemTitle = null;
                });
              },
            ),
            SizedBox(height: 30),
            CustomTextFeild(
              hintText: AppStrings.name,
              controller: nameController,
            ),
            SizedBox(height: 30),
            Text(
              "Or Select From your Site",
              style: TextStyle(color: ColorManager.textColor, fontSize: 18,textBaseline: TextBaseline.alphabetic),
            ),
            SizedBox(height: 30),
            SiteListItem(
              title: AppStrings.mallof,
              subtitle: AppStrings.camear152,
              isSelected: _selectedListItemTitle == AppStrings.mallof,

              onTap: () {
                setState(() {
                  _displayValue =  AppStrings.mallof;
                  _selectedListItemTitle = AppStrings.mallof;
                });
              },
            ),
            SizedBox(height: 20),
            SiteListItem(
              title: AppStrings.dubaimall,
              subtitle: AppStrings.camear120,
              isSelected: _selectedListItemTitle == AppStrings.dubaimall,
              onTap: () {
                setState(() {
                  _displayValue = AppStrings.dubaimall;
                  _selectedListItemTitle = AppStrings.dubaimall;
                });
              },
            ),
            SizedBox(height: 20),
            SiteListItem(
              title: AppStrings.CityWalk,
              subtitle: AppStrings.camear88,
              isSelected: _selectedListItemTitle == AppStrings.CityWalk,

              onTap: () {
                setState(() {
                  _displayValue = AppStrings.CityWalk;
                  _selectedListItemTitle = AppStrings.CityWalk;
                });
              },
            ),
            SizedBox(height: 75),
            CustomButton(
                buttonColor: Color(0xFF1D5297),
                onTap: (){
              PushNavigation().navigation(context: context, screen: CameraSetup());

            }, buttonText: AppStrings.continuee, width: 19)

          ],
        ),
      ),
    );
  }
}

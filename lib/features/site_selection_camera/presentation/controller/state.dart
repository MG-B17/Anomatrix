import 'package:anomatrix/features/site_selection_camera/domain/entity/site_selection_entity.dart';

abstract class SiteSelectioStates {}

class SiteSelectioInitialState extends SiteSelectioStates{}

class LoadingSiteSelectio extends SiteSelectioStates{}

class GetSiteSelectioSuccessful extends SiteSelectioStates{
  final SiteSelectionEntity data;

  GetSiteSelectioSuccessful({required this.data});
}

class GetSiteSelectioFail extends SiteSelectioStates{
  final String message ;

  GetSiteSelectioFail({required this.message});
}

class ChangeDropDownValue extends SiteSelectioStates{}

class ChangeSelectFormUserSite extends SiteSelectioStates{}


class LoadingAddCamera extends SiteSelectioStates{}

class AddCameraSuccessful extends SiteSelectioStates{
}

class AddCameraFail extends SiteSelectioStates{
  final String message ;

  AddCameraFail({required this.message});
}

import 'package:anomatrix/features/profile/domain/entity/user_data_entity.dart';

abstract class ProfileStates {}

class ProfileInitialState extends ProfileStates{}

class LoadingGetProfileData extends ProfileStates{}

class GetProfileDataSuccess extends ProfileStates{
  final UserDataEntity userData;
  GetProfileDataSuccess({required this.userData});
}

class GetProfileDataFail extends ProfileStates{
  final String errorMessage ;

  GetProfileDataFail({required this.errorMessage});
}


class LoadingLogout extends ProfileStates{}

class LogoutSuccess extends ProfileStates{
  final String message;
  LogoutSuccess({required this.message});
}

class LogoutFail extends ProfileStates{
  final String errorMessage ;

  LogoutFail({required this.errorMessage});
}

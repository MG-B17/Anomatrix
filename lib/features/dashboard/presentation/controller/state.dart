import 'package:anomatrix/features/dashboard/domain/entity/dashboard_entity.dart';

abstract class DashboardStates {}

class DashboardInitialStata extends DashboardStates{}

class LoadingGetDashboard extends DashboardStates{}

class GetDashboardSuccessful extends DashboardStates{
  final DashboardEntity data ;

  GetDashboardSuccessful({required this.data});
}

class GetDashboardFail extends DashboardStates{
  final String message ;

  GetDashboardFail({required this.message});
}
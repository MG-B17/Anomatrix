import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/dashboard/domain/entity/dashboard_entity.dart';
import 'package:anomatrix/features/dashboard/domain/repo/dashboard_repo.dart';
import 'package:dartz/dartz.dart';

class GetDashboardUseCase {

  final DashboardRepo dashboardRepo;

  GetDashboardUseCase({required this.dashboardRepo});

  Future<Either<Failure,DashboardEntity>>call()async{
    return await dashboardRepo.getDashboard();
  }
}
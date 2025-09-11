import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/dashboard/domain/entity/dashboard_entity.dart';
import 'package:dartz/dartz.dart';

abstract class DashboardRepo {

  Future<Either<Failure,DashboardEntity>>getDashboard();
}
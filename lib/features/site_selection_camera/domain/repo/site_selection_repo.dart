import 'package:anomatrix/features/site_selection_camera/domain/entity/site_selection_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure/failure.dart';

abstract class SiteSelectionRepo {

  Future<Either<Failure,SiteSelectionEntity>> getSiteSelection ();
}
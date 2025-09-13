import 'package:anomatrix/features/site_selection_camera/domain/repo/site_selection_repo.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure/failure.dart';
import '../entity/site_selection_entity.dart';

class GetSiteSelectionUseCase {
  final SiteSelectionRepo siteSelectionRepo;

  GetSiteSelectionUseCase({required this.siteSelectionRepo});

  Future<Either<Failure,SiteSelectionEntity>> call ()async{
    return await siteSelectionRepo.getSiteSelection();
  }
}
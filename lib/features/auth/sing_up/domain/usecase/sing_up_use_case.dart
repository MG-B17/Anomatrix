import 'package:anomatrix/core/errors/failure/failure.dart';
import 'package:anomatrix/features/auth/sing_up/domain/repo/sing_up_repo.dart';
import 'package:dartz/dartz.dart';

import '../entity/sing_up_entity.dart';

class SingUpUseCase{

  final SingUpRepo singUpRepo;

  SingUpUseCase({required this.singUpRepo});

  Future<Either<Failure,Map<String,dynamic>>>call({required SingUpEntity singUpEntity})async{
    return await singUpRepo.singUp(singUpEntity: singUpEntity);
  }
}
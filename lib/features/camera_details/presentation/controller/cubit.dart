import 'package:anomatrix/features/camera_details/domain/usecase/get_camera_details_use_case.dart';
import 'package:anomatrix/features/camera_details/presentation/controller/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CameraDetailsCubit extends Cubit<CameraDetailsStates>{

  final GetCameraDetailsUseCase getCameraDetailsUseCase;

  CameraDetailsCubit({required this.getCameraDetailsUseCase}):super(CameraDetailsInitialState());

  static CameraDetailsCubit get(context)=>BlocProvider.of(context);

  Future<void> getCameraDetails ({required int id})async{
    emit(LoadingCameraDetails());
    final result = await getCameraDetailsUseCase(id: id);
    result.fold((failure)=>emit(GetCameraDetailsFail(message: failure.errorMessage)),(data)=>emit(GetCameraDetailsSuccessful(cameraEntity: data)));
  }

}
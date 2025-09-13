import 'package:anomatrix/features/home/domain/use_case/get_all_camera_usecase.dart';
import 'package:anomatrix/features/home/presentation/controller/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LiveCameraCubit extends Cubit<LiveCameraState>{

  final LiveCameraUseCase liveCameraUseCase;

  LiveCameraCubit({required this.liveCameraUseCase}): super(LiveCameraInitialState());

  static LiveCameraCubit get(context)=> BlocProvider.of(context);

  Future<void> getLiveCamera ()async{
    emit(LoadingGetLiveCamera());
    final result = await liveCameraUseCase();
    result.fold((failure)=>emit(GetLiveCameraFail(errorMassage:failure.errorMessage)),(data)=>emit(GetLiveCameraSuccessful(data: data)));
  }
}
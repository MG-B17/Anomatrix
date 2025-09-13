import 'package:anomatrix/features/site_selection_camera/data/model/add_camera_model.dart';
import 'package:anomatrix/features/site_selection_camera/domain/usecase/add_camera_use_case.dart';
import 'package:anomatrix/features/site_selection_camera/domain/usecase/get_site_selection_use_case.dart';
import 'package:anomatrix/features/site_selection_camera/presentation/controller/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class SiteSelectionCubit extends Cubit<SiteSelectioStates>{
  final GetSiteSelectionUseCase getSiteSelectionUseCase;
  final AddCameraUseCase addCameraUseCase;

  SiteSelectionCubit({required this.getSiteSelectionUseCase,required this.addCameraUseCase}):super(SiteSelectioInitialState());

  String? displayValue;
  String? selectedListItemTitle;

  static SiteSelectionCubit get(context)=>BlocProvider.of(context);

  Future<void>getSiteSelection()async{
    emit(LoadingSiteSelectio());

    final result = await getSiteSelectionUseCase();

    result.fold((failure)=>emit(GetSiteSelectioFail(message: failure.errorMessage)),(data)=>emit(GetSiteSelectioSuccessful(data: data)));

  }

  void selectDropDownItem ({required newValue}){
    displayValue =newValue;
    selectedListItemTitle=null;
    emit(ChangeDropDownValue());
  }

  void selectFormUserSite({required String siteName}){
    displayValue =  siteName;
    selectedListItemTitle = siteName;
    emit(ChangeSelectFormUserSite());
  }

  Future<void> addCamera ({
    required String host,
    required int port,
    required String userName,
    required String password,
    required String rtspPath,
    required String cameraLocation,
    required bool enabled
  })async{
    emit(LoadingAddCamera());
    final AddCameraModel addCameraModel= AddCameraModel(host: host, port: port, password: password, rtspPath: rtspPath, userName: userName, cameraLocation: cameraLocation, enabled: enabled);
    final result= await addCameraUseCase(addCameraModel: addCameraModel);
    result.fold((failure)=>emit(AddCameraFail(message: failure.errorMessage)),(_)=>emit(AddCameraSuccessful()));
  }

}
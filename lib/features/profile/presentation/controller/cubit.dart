import 'package:anomatrix/features/profile/domain/usecase/get_user_data.dart';
import 'package:anomatrix/features/profile/domain/usecase/logout_use_case.dart';
import 'package:anomatrix/features/profile/presentation/controller/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileCubit extends Cubit<ProfileStates>{

  final GetUserDataUseCase getUserDataUseCase;
  final LogOutUseCase logOutUseCase;

  ProfileCubit({required this.getUserDataUseCase,required this.logOutUseCase}):super(ProfileInitialState());

  static ProfileCubit get(context)=>BlocProvider.of(context);

  Future<void> getProfileData()async{
    emit(LoadingGetProfileData());
    final result = await getUserDataUseCase();
    result.fold((failure)=>emit(GetProfileDataFail(errorMessage: failure.errorMessage)),(data)=>emit(GetProfileDataSuccess(userData: data)));
  }

  Future<void> logout ()async{
    emit(LoadingLogout());
    final result = await logOutUseCase();
    result.fold((failure)=>emit(LogoutFail(errorMessage: failure.errorMessage)),(result)=>emit(LogoutSuccess(message: result.values.first)));
  }
}
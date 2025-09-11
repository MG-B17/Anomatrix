import 'package:anomatrix/core/errors/error_message.dart';
import 'package:anomatrix/features/profile/domain/entity/user_data_entity.dart';
import 'package:anomatrix/features/profile/domain/usecase/get_user_data.dart';
import 'package:anomatrix/features/profile/domain/usecase/logout_use_case.dart';
import 'package:anomatrix/features/profile/domain/usecase/update_user_data.dart';
import 'package:anomatrix/features/profile/presentation/controller/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileCubit extends Cubit<ProfileStates>{

  final GetUserDataUseCase getUserDataUseCase;
  final LogOutUseCase logOutUseCase;
  final UpdateUserDataUseCase updateUserDataUseCase;

  late UserDataEntity originalUserData ;

  ProfileCubit({required this.getUserDataUseCase,required this.logOutUseCase,required this.updateUserDataUseCase}):super(ProfileInitialState());

  static ProfileCubit get(context)=>BlocProvider.of(context);

  Future<void> getProfileData()async{
    emit(LoadingGetProfileData());
    final result = await getUserDataUseCase();
    result.fold((failure)=>emit(GetProfileDataFail(errorMessage: failure.errorMessage)),(data) {
      emit(GetProfileDataSuccess(userData: data));
      originalUserData = data;
    });
  }

  Future<void> logout ()async{
    emit(LoadingLogout());
    final result = await logOutUseCase();
    result.fold((failure)=>emit(LogoutFail(errorMessage: failure.errorMessage)),(result)=>emit(LogoutSuccess(message: result.values.first)));
  }

  Future<void> updateProfile({
    required String email,
    required String company,
    required String location,
    required String name,
    required String role,
    required String imageUrl,
    required String phoneNumber,
  })async
  {
    emit(LoadingUpdateProfile());
    final UserDataEntity userDataEntity =UserDataEntity(image: imageUrl, role: role, name: name, email: email, phoneNumber: phoneNumber, company: company, location: location);
    final bool changeResult = profileCheckDataChanges(editedData: userDataEntity);
    if(changeResult==false){
      final result = await updateUserDataUseCase(userData: userDataEntity);
      result.fold((failure)=>emit(UpdateProfileFail(errorMessage:failure.errorMessage)),(message){
        emit(UpdateProfileSuccess(message:message.values.first));
        getProfileData();
      });
    }else{
      UpdateProfileFail(errorMessage:ErrorStrings.noDataChanges);
    }
    
  }


  bool profileCheckDataChanges({required UserDataEntity editedData}){
    return originalUserData == editedData;
  }
}
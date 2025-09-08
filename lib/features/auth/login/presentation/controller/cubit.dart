import 'package:anomatrix/config/navigation/navigation.dart';
import 'package:anomatrix/features/auth/login/domain/entity/login_entity.dart';
import 'package:anomatrix/features/auth/login/domain/usecase/login_use_case.dart';
import 'package:anomatrix/features/auth/login/presentation/controller/state.dart';
import 'package:anomatrix/features/home/presentation/home.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginStates>{
  final LoginUseCase loginUseCase;

  static LoginCubit get(context)=>BlocProvider.of(context);
  LoginCubit({required this.loginUseCase}):super(LoginInitialState());


  Future<void>login({required String userName,required String password,required context})async{
    emit(LoadingLogin());
    final loginEntity = LoginEntity(userName: userName, password: password);
    final result = await loginUseCase(loginEntity: loginEntity);
    result.fold((failure)=>emit(LoginFail()),(_){
      emit(LoginSuccessful());
      PushNavigationAndRemove().navigation(context: context, screen: Home());
    });
  }
}
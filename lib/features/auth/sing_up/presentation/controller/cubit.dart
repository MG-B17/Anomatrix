import 'package:anomatrix/features/auth/sing_up/domain/entity/sing_up_entity.dart';
import 'package:anomatrix/features/auth/sing_up/domain/usecase/sing_up_use_case.dart';
import 'package:anomatrix/features/auth/sing_up/presentation/controller/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SingUpCubit extends Cubit<SingUpState>{
  final SingUpUseCase singUpUseCase;

  SingUpCubit({required this.singUpUseCase}):super(SingUpInitialState());

 static SingUpCubit get(context)=>BlocProvider.of(context);

 Future<void> singUp ({required String userName ,required String email,required String password ,required String confirmPassword})async{
   emit(LoadingSingUp());
   final SingUpEntity singUpEntity = SingUpEntity(userName: userName, email: email, password: password);
   final result = await singUpUseCase(singUpEntity: singUpEntity);
   result.fold((failure)=>emit(SingUpFail(errorMessage:failure.errorMessage)),(r)=>emit(SingUpSuccessful(message: r.values.first)));
 }
}
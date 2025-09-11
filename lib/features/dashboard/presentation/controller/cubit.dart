import 'package:anomatrix/features/dashboard/domain/usecase/get_dashboard_use_case.dart';
import 'package:anomatrix/features/dashboard/presentation/controller/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardCubit extends Cubit<DashboardStates>{

  final GetDashboardUseCase getDashboardUseCase;
  DashboardCubit({required this.getDashboardUseCase}):super(DashboardInitialStata());

  static DashboardCubit get(context)=>BlocProvider.of(context);

  Future<void> getDashboard ()async{
    emit(LoadingGetDashboard());
    final result = await getDashboardUseCase();
    result.fold((failure)=>emit(GetDashboardFail(message: failure.errorMessage)),(data)=>emit(GetDashboardSuccessful(data: data)));
  }
}
import 'package:anomatrix/core/network/network_info.dart';
import 'package:anomatrix/features/auth/login/data/login_remote_data/login_remote_data.dart';
import 'package:anomatrix/features/auth/login/data/repo_impl/login_repo_impl.dart';
import 'package:anomatrix/features/auth/login/domain/repo/login_repo.dart';
import 'package:anomatrix/features/auth/login/domain/usecase/login_use_case.dart';
import 'package:anomatrix/features/auth/login/presentation/controller/cubit.dart';
import 'package:anomatrix/features/auth/sing_up/data/remote_data/sing_up_remote_data.dart';
import 'package:anomatrix/features/auth/sing_up/data/repo_impl/sing_up_repo_impl.dart';
import 'package:anomatrix/features/auth/sing_up/domain/repo/sing_up_repo.dart';
import 'package:anomatrix/features/auth/sing_up/domain/usecase/sing_up_use_case.dart';
import 'package:anomatrix/features/auth/sing_up/presentation/controller/cubit.dart';
import 'package:anomatrix/features/profile/data/remote_data/profile_remote_data.dart';
import 'package:anomatrix/features/profile/data/repo_impl/profile_repo_impl.dart';
import 'package:anomatrix/features/profile/domain/repo/profile_repo.dart';
import 'package:anomatrix/features/profile/domain/usecase/get_user_data.dart';
import 'package:anomatrix/features/profile/domain/usecase/logout_use_case.dart';
import 'package:anomatrix/features/profile/presentation/controller/cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

final sl = GetIt.instance;

Future<void> init()async{
  //cubit
  sl.registerLazySingleton<LoginCubit>(()=>LoginCubit(loginUseCase: sl()));
  sl.registerLazySingleton<SingUpCubit>(()=>SingUpCubit(singUpUseCase: sl()));
  sl.registerLazySingleton<ProfileCubit>(()=>ProfileCubit(getUserDataUseCase: sl(),logOutUseCase: sl())..getProfileData());

  //useCases
  sl.registerLazySingleton<LoginUseCase>(()=>LoginUseCase(loginRepo: sl()));
  sl.registerLazySingleton<SingUpUseCase>(()=>SingUpUseCase(singUpRepo: sl()));
  sl.registerLazySingleton<GetUserDataUseCase>(()=>GetUserDataUseCase(profileRepo: sl()));
  sl.registerLazySingleton<LogOutUseCase>(()=>LogOutUseCase(profileRepo: sl()));


  //repos
  sl.registerLazySingleton<LoginRepo>(()=>LoginRepoImpl(networkInfo: sl(), loginRemoteData: LoginRemoteData()));
  sl.registerLazySingleton<SingUpRepo>(()=>SingUpRepoImpl(networkInfo: sl(), singUpRemoteData: sl()));
  sl.registerLazySingleton<ProfileRepo>(()=>ProfileRepoImpl(networkInfo: sl(), profileRemoteData: sl()));

  //remote Data
  sl.registerLazySingleton<LoginRemoteData>(()=>LoginRemoteData());
  sl.registerLazySingleton<SingUpRemoteData>(()=>SingUpRemoteData());
  sl.registerLazySingleton<ProfileRemoteData>(()=>ProfileRemoteData());

  //network
  sl.registerLazySingleton<NetworkInfo>(()=>NetworkInfoImpl(internetConnection: InternetConnection()));
}
import 'package:anomatrix/core/network/network_info.dart';
import 'package:anomatrix/features/auth/controller/auth_cubit.dart';
import 'package:anomatrix/features/auth/login/data/login_remote_data/login_remote_data.dart';
import 'package:anomatrix/features/auth/login/data/repo_impl/login_repo_impl.dart';
import 'package:anomatrix/features/auth/login/domain/repo/login_repo.dart';
import 'package:anomatrix/features/auth/login/domain/usecase/login_use_case.dart';
import 'package:anomatrix/features/auth/reset_password/data/remote_data/reste_passord_remote_data.dart';
import 'package:anomatrix/features/auth/reset_password/data/repo_impl/reset_password_repo_impl.dart';
import 'package:anomatrix/features/auth/reset_password/domain/repo/rest_password_repo.dart';
import 'package:anomatrix/features/auth/reset_password/domain/usecase/reset_password_use_case.dart';
import 'package:anomatrix/features/auth/sing_up/data/remote_data/sing_up_remote_data.dart';
import 'package:anomatrix/features/auth/sing_up/data/repo_impl/sing_up_repo_impl.dart';
import 'package:anomatrix/features/auth/sing_up/domain/repo/sing_up_repo.dart';
import 'package:anomatrix/features/auth/sing_up/domain/usecase/sing_up_use_case.dart';
import 'package:anomatrix/features/camera_details/data/remote_data/camera_datails_remote_data.dart';
import 'package:anomatrix/features/camera_details/data/repo_impl/camera_details_repo_impl.dart';
import 'package:anomatrix/features/camera_details/domain/repo/camera_details_repo.dart';
import 'package:anomatrix/features/camera_details/domain/usecase/get_camera_details_use_case.dart';
import 'package:anomatrix/features/camera_details/presentation/controller/cubit.dart';
import 'package:anomatrix/features/dashboard/data/remote_data/get_dashboard_remote_data.dart';
import 'package:anomatrix/features/dashboard/data/repo_impl/dashboard_repo_impl.dart';
import 'package:anomatrix/features/dashboard/domain/repo/dashboard_repo.dart';
import 'package:anomatrix/features/dashboard/domain/usecase/get_dashboard_use_case.dart';
import 'package:anomatrix/features/dashboard/presentation/controller/cubit.dart';
import 'package:anomatrix/features/full_video_detection/data/remote_data/upload_video_remote_data.dart';
import 'package:anomatrix/features/full_video_detection/data/repo_impl/video_detection_repo_impl.dart';
import 'package:anomatrix/features/full_video_detection/domain/repo/video_detection_repo.dart';
import 'package:anomatrix/features/full_video_detection/domain/usecase/ai_video_detection_use_case.dart';
import 'package:anomatrix/features/full_video_detection/presentation/controller/cubit.dart';
import 'package:anomatrix/features/home/data/remote_data/live_camer_remote_data.dart';
import 'package:anomatrix/features/home/data/repo_impl/live_camera_repo_iml.dart';
import 'package:anomatrix/features/home/domain/repo/repo.dart';
import 'package:anomatrix/features/home/domain/use_case/get_all_camera_usecase.dart';
import 'package:anomatrix/features/home/presentation/controller/cubit.dart';
import 'package:anomatrix/features/profile/data/remote_data/profile_remote_data.dart';
import 'package:anomatrix/features/profile/data/repo_impl/profile_repo_impl.dart';
import 'package:anomatrix/features/profile/domain/repo/profile_repo.dart';
import 'package:anomatrix/features/profile/domain/usecase/get_user_data.dart';
import 'package:anomatrix/features/profile/domain/usecase/logout_use_case.dart';
import 'package:anomatrix/features/profile/domain/usecase/update_user_data.dart';
import 'package:anomatrix/features/profile/presentation/controller/cubit.dart';
import 'package:anomatrix/features/site_selection_camera/data/remote_data/add_camera_remote_data.dart';
import 'package:anomatrix/features/site_selection_camera/data/remote_data/site_selection_remote_data.dart';
import 'package:anomatrix/features/site_selection_camera/data/repo_impl/add_camera_repo_impl.dart';
import 'package:anomatrix/features/site_selection_camera/data/repo_impl/site_selection_repo_impl.dart';
import 'package:anomatrix/features/site_selection_camera/domain/repo/add_camera_repo.dart';
import 'package:anomatrix/features/site_selection_camera/domain/repo/site_selection_repo.dart';
import 'package:anomatrix/features/site_selection_camera/domain/usecase/add_camera_use_case.dart';
import 'package:anomatrix/features/site_selection_camera/domain/usecase/get_site_selection_use_case.dart';
import 'package:anomatrix/features/site_selection_camera/presentation/controller/cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

final sl = GetIt.instance;

Future<void> init()async{
  //cubit
  sl.registerLazySingleton<AuthCubit>(()=>AuthCubit(singUpUseCase: sl(), loginUseCase: sl(), resetPasswordUseCase:  sl()));
  sl.registerLazySingleton<ProfileCubit>(()=>ProfileCubit(getUserDataUseCase: sl(),logOutUseCase: sl(),updateUserDataUseCase: sl())..getProfileData());
  sl.registerFactory<LiveCameraCubit>(()=>LiveCameraCubit(liveCameraUseCase: sl())..getLiveCamera());
  sl.registerLazySingleton<DashboardCubit>(()=>DashboardCubit(getDashboardUseCase: sl())..getDashboard());
  sl.registerFactory<CameraDetailsCubit>(()=>CameraDetailsCubit(getCameraDetailsUseCase: sl()));
  sl.registerFactory<SiteSelectionCubit>(()=>SiteSelectionCubit(getSiteSelectionUseCase: sl(),addCameraUseCase: sl())..getSiteSelection(),);
  sl.registerLazySingleton<VideoDetectionCubit>(()=>VideoDetectionCubit(aiVideoDetectionUseCase: sl()));

  //useCases
  sl.registerLazySingleton<LoginUseCase>(()=>LoginUseCase(loginRepo: sl()));
  sl.registerLazySingleton<SingUpUseCase>(()=>SingUpUseCase(singUpRepo: sl()));
  sl.registerLazySingleton<ResetPasswordUseCase>(()=>ResetPasswordUseCase(resetPasswordRepo: sl()));
  sl.registerLazySingleton<GetUserDataUseCase>(()=>GetUserDataUseCase(profileRepo: sl()));
  sl.registerLazySingleton<UpdateUserDataUseCase>(()=>UpdateUserDataUseCase(profileRepo: sl()));
  sl.registerLazySingleton<LogOutUseCase>(()=>LogOutUseCase(profileRepo: sl()));
  sl.registerFactory<LiveCameraUseCase>(()=>LiveCameraUseCase(liveCameraRepo: sl()));
  sl.registerLazySingleton<GetDashboardUseCase>(()=>GetDashboardUseCase(dashboardRepo: sl()));
  sl.registerFactory<GetCameraDetailsUseCase>(()=>GetCameraDetailsUseCase(cameraDetailsRepo: sl()));
  sl.registerFactory<GetSiteSelectionUseCase>(()=>GetSiteSelectionUseCase(siteSelectionRepo: sl()));
  sl.registerLazySingleton<AiVideoDetectionUseCase>(()=>AiVideoDetectionUseCase(videoDetectionRepo: sl()));
  sl.registerFactory<AddCameraUseCase>(()=>AddCameraUseCase(addCameraRepo:sl()));


  //repos
  sl.registerLazySingleton<LoginRepo>(()=>LoginRepoImpl(networkInfo: sl(), loginRemoteData: LoginRemoteData()));
  sl.registerLazySingleton<SingUpRepo>(()=>SingUpRepoImpl(networkInfo: sl(), singUpRemoteData: sl()));
  sl.registerLazySingleton<ResetPasswordRepo>(()=>ResetPasswordRepoImpl(resetPasswordRemoteData: sl(), networkInfo:  sl()));
  sl.registerLazySingleton<ProfileRepo>(()=>ProfileRepoImpl(networkInfo: sl(), profileRemoteData: sl()));
  sl.registerFactory<LiveCameraRepo>(()=>LiveCameraRepoImpl(liveCameraRemoteData: sl(), networkInfo: sl()));
  sl.registerLazySingleton<DashboardRepo>(()=>DashboardRepoImpl(getDashboardRemoteData: sl(), networkInfo:sl()));
  sl.registerFactory<CameraDetailsRepo>(()=>CameraDetailsRepoImpl(cameraDetailsRemoteData: sl(), networkInfo:sl()));
  sl.registerFactory<SiteSelectionRepo>(()=>SiteSelectionRepoImpl(selectionRemoteData: sl(), networkInfo: sl()));
  sl.registerLazySingleton<VideoDetectionRepo>(()=>VideoDetectionRepoImpl(uploadVideoRemoteData: sl(), networkInfo:sl()));
  sl.registerFactory<AddCameraRepo>(()=>AddCameraRepoImpl(addCameraRemoteData: sl(), networkInfo: sl()));

  //remote Data
  sl.registerLazySingleton<LoginRemoteData>(()=>LoginRemoteData());
  sl.registerLazySingleton<SingUpRemoteData>(()=>SingUpRemoteData());
  sl.registerLazySingleton<ProfileRemoteData>(()=>ProfileRemoteData());
  sl.registerFactory<LiveCameraRemoteData>(()=>LiveCameraRemoteData());
  sl.registerLazySingleton<GetDashboardRemoteData>(()=>GetDashboardRemoteData());
  sl.registerLazySingleton<ResetPasswordRemoteData>(()=>ResetPasswordRemoteData());
  sl.registerFactory<CameraDetailsRemoteData>(()=>CameraDetailsRemoteData());
  sl.registerFactory<SiteSelectionRemoteData>(()=>SiteSelectionRemoteData());
  sl.registerLazySingleton<UploadVideoRemoteData>(()=>UploadVideoRemoteData());
  sl.registerFactory<AddCameraRemoteData>(()=>AddCameraRemoteData());

  //network
  sl.registerLazySingleton<NetworkInfo>(()=>NetworkInfoImpl(internetConnection: InternetConnection()));
}
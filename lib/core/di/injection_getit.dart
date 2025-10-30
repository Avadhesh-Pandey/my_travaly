import 'package:get_it/get_it.dart';
import 'package:my_travaly/features/data/datasource/local/local_storage_service.dart';
import 'package:my_travaly/features/data/datasource/remote/auth_data_source.dart';
import 'package:my_travaly/features/data/datasource/remote/firebase/google_signin_services.dart';
import 'package:my_travaly/features/data/datasource/remote/hotels_remote_data_source.dart';
import 'package:my_travaly/features/data/datasource/remote/network/api_services.dart';
import 'package:my_travaly/features/data/repositories/auth_repository_impl.dart';
import 'package:my_travaly/features/data/repositories/hotels_repository_impl.dart';
import 'package:my_travaly/features/domain/repositories/auth_repository.dart';
import 'package:my_travaly/features/domain/repositories/hotels_repository.dart';
import 'package:my_travaly/features/domain/usecases/auth_usecase.dart';
import 'package:my_travaly/features/domain/usecases/hotels_usecase.dart';
import 'package:my_travaly/features/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:my_travaly/features/presentation/bloc/get_hotels_list_bloc/hotels_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await LocalStorageService.initialize();
  sl.registerSingleton<LocalStorageService>(LocalStorageService.instance);
  sl.registerLazySingleton(() => ApiServices());
  sl.registerLazySingleton(() => GoogleSignInServices());

  //bloc
  sl.registerFactory(
    () => GetHotelsListBloc(getHotelsUseCase: sl(),searchHotelsUseCase: sl()));
  sl.registerFactory(
    () => AuthCubit(sl(),sl(),sl()));

  //use cases
  sl.registerLazySingleton(() => HotelsUseCase(sl()));
  sl.registerLazySingleton(() => SearchHotelsUseCase(sl()));
  sl.registerLazySingleton(() => AuthSignInUseCase(sl()));
  sl.registerLazySingleton(() => AuthSignOutUseCase(sl()));
  sl.registerLazySingleton(() => GetAuthUserUseCase(sl()));

  //data sources
  sl.registerLazySingleton<HotelsDataSource>(
        () => HotelsRemoteDataSourceImpl(apiServices: sl()));
  sl.registerLazySingleton<AuthGoogleDataSource>(
        () => AuthGoogleDataSourceImpl(googleServices: sl()));

  //repos
  sl.registerLazySingleton<HotelsRepository>(
    () => HotelsRepositoryImpl(remoteDataSource: sl()));
  sl.registerLazySingleton<AuthRepository>(
          () => AuthRepositoryImpl(dataSource: sl(),localStorageService: sl()));
}

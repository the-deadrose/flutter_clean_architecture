import 'package:get_it/get_it.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/network/dio_client.dart';
import '../../core/network/network_info.dart';
import '../../features/sample/data/datasources/sample_remote_data_source.dart';
import '../../features/sample/data/datasources/sample_local_data_source.dart';
import '../../features/sample/data/repositories/sample_repository_impl.dart';
import '../../features/sample/domain/repositories/sample_repository.dart';
import '../../features/sample/domain/usecases/get_sample_data.dart';
import '../../features/sample/presentation/bloc/sample_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await _initExternal();
  _initFeatures();
  _initCore();
}

Future<void> _initExternal() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  sl.registerLazySingleton(() => DioClient());
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => NetworkInfo(sl()));
}

void _initFeatures() {
  // Sample feature
  _initSampleFeature();
}

void _initSampleFeature() {
  // Bloc
  sl.registerFactory(() => SampleBloc(getSampleData: sl()));

  // Use cases
  sl.registerLazySingleton(() => GetSampleData(sl()));

  // Repository
  sl.registerLazySingleton<SampleRepository>(
    () => SampleRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<SampleRemoteDataSource>(
    () => SampleRemoteDataSourceImpl(dioClient: sl()),
  );
  sl.registerLazySingleton<SampleLocalDataSource>(
    () => SampleLocalDataSourceImpl(sharedPreferences: sl()),
  );
}

void _initCore() {
  // Register core services here
}
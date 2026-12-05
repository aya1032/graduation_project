import 'package:aman_graduation_broject/core/routing/app_router.dart';
import 'package:aman_graduation_broject/core/routing/start_route_resolver.dart';
import 'package:aman_graduation_broject/features/assestments/data/repositories/assestment_repository.dart';
import 'package:aman_graduation_broject/features/assestments/data/repositories/fake_assestment_repository.dart';
import 'package:aman_graduation_broject/features/auth/data/data%20sources/auth_local_data_source.dart';
import 'package:aman_graduation_broject/features/auth/data/data%20sources/auth_remote_data_source.dart';
import 'package:aman_graduation_broject/features/fears/data/data_source/fear_remote_data_source.dart';
import 'package:aman_graduation_broject/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:aman_graduation_broject/features/fears/data/repositories/fear_repositories.dart';
import 'package:aman_graduation_broject/features/fears/data/repositories/fear_repository_impl.dart';
import 'package:aman_graduation_broject/features/profile/data/repository/profile_repository.dart';
import 'package:aman_graduation_broject/features/profile/data/repository/profile_repository_impl.dart';
import 'package:aman_graduation_broject/features/setting/data/data_source/setting_remote_data_source.dart';
import 'package:aman_graduation_broject/features/setting/data/repository/setting_repository.dart';
import 'package:aman_graduation_broject/features/setting/data/repository/setting_repository_impl.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/repositories/auth_repository.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../network/dio_client.dart';
import '../storage/secure_storage.dart';

final sl = GetIt.instance;

void setupDependencies() {
  // Core
  sl.registerLazySingleton<SecureStorage>(() => SecureStorage());
  sl.registerLazySingleton<DioClient>(
    () => DioClient(
      sl<SecureStorage>(),
      onUnauthorized: () => appRouter.go('/login'),
    ),
  );

  // Auth
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(sl<DioClient>().dio),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSource(sl<SecureStorage>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      sl<AuthRemoteDataSource>(),
      sl<AuthLocalDataSource>(),
    ),
  );

  // Fears
  sl.registerLazySingleton<FearRemoteDataSource>(
    () => FearRemoteDataSource(sl<DioClient>().dio),
  );
  sl.registerLazySingleton<FearRepository>(
    () => FearRepositoryImpl(sl<FearRemoteDataSource>()),
  );

  sl.registerLazySingleton<ProfileRemoteDataSource>(
  () => ProfileRemoteDataSource(sl<DioClient>().dio),
);
sl.registerLazySingleton<StartRouteResolver>(() => StartRouteResolver());

sl.registerLazySingleton<ProfileRepository>(
  () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
);
sl.registerLazySingleton<SettingsRemoteDataSource>(
  () => SettingsRemoteDataSource(sl<DioClient>().dio),
);
sl.registerLazySingleton<SettingsRepository>(
  () => SettingsRepositoryImpl(sl<SettingsRemoteDataSource>()),
);
sl.registerLazySingleton<AssessmentRepository>(
  () => FakeAssessmentRepository(), // نبدّله بالحقيقي لما الباك يجهز
);
}
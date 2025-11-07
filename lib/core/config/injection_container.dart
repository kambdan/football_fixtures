import 'package:get_it/get_it.dart';
import '../../features/favorites/data/datasources/favorite_local_datasource.dart';
import '../../features/favorites/data/repositories/favorite_repository_impl.dart';
import '../../features/favorites/domain/repositories/favorite_repository.dart';
import '../../features/favorites/domain/usecases/delete_favorite_usecase.dart';
import '../../features/favorites/domain/usecases/get_favorite_by_id_usecase.dart';
import '../../features/favorites/domain/usecases/get_favorites_usecase.dart';
import '../../features/favorites/domain/usecases/save_favorite_usecase.dart';
import '../../features/favorites/domain/usecases/update_favorite_usecase.dart';
import '../../features/favorites/presentation/cubit/favorites_cubit.dart';
import '../../features/fixtures/data/datasources/fixture_local_datasource.dart';
import '../../features/fixtures/data/repositories/fixture_repository_impl.dart';
import '../../features/fixtures/domain/repositories/fixture_repository.dart';
import '../../features/fixtures/domain/usecases/get_fixtures_usecase.dart';
import '../../features/fixtures/domain/usecases/search_fixtures_usecase.dart';
import '../../features/fixtures/presentation/cubit/fixtures_cubit.dart';

final sl = GetIt.instance;

/// Initialize dependency injection
Future<void> initializeDependencies() async {
  // ============ Fixtures Feature ============

  // Cubits
  sl.registerFactory(
    () => FixturesCubit(
      getFixturesUseCase: sl(),
      searchFixturesUseCase: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetFixturesUseCase(sl()));
  sl.registerLazySingleton(() => SearchFixturesUseCase(sl()));

  // Repository
  sl.registerLazySingleton<FixtureRepository>(
    () => FixtureRepositoryImpl(localDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<FixtureLocalDataSource>(
    () => FixtureLocalDataSourceImpl(),
  );

  // ============ Favorites Feature ============

  // Cubits
  sl.registerFactory(
    () => FavoritesCubit(
      getFavoritesUseCase: sl(),
      getFavoriteByIdUseCase: sl(),
      saveFavoriteUseCase: sl(),
      updateFavoriteUseCase: sl(),
      deleteFavoriteUseCase: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetFavoritesUseCase(sl()));
  sl.registerLazySingleton(() => GetFavoriteByIdUseCase(sl()));
  sl.registerLazySingleton(() => SaveFavoriteUseCase(sl()));
  sl.registerLazySingleton(() => UpdateFavoriteUseCase(sl()));
  sl.registerLazySingleton(() => DeleteFavoriteUseCase(sl()));

  // Repository
  sl.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(localDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<FavoriteLocalDataSource>(
    () => FavoriteLocalDataSourceImpl.fromHive(),
  );
}

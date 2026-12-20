import 'package:get_it/get_it.dart';

import '../data/app_database.dart';
import '../data/breeds_api.dart';
import '../data/breeds_cache.dart';
import '../data/drift_breeds_cache.dart';
import '../data/breeds_repository.dart';
import '../data/care_items_repository.dart';
import '../data/care_log_repository.dart';
import '../data/photos_repository.dart';
import '../data/reminders_repository.dart';
import '../domain/repositories.dart';
import '../domain/usecases/usecases.dart';

// get_it = dependency injection. This is the ONE place that decides
// which real class is behind each interface.
final sl = GetIt.instance;

void setupLocator() {
  // data sources
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase());
  sl.registerLazySingleton<BreedsApi>(() => BreedsApi());

  sl.registerLazySingleton<BreedsCache>(() => DriftBreedsCache(sl<AppDatabase>()));

  // repositories (registered as their interface)
  sl.registerLazySingleton<CareItemsRepository>(
      () => DriftCareItemsRepository(sl<AppDatabase>()));
  sl.registerLazySingleton<RemindersRepository>(
      () => DriftRemindersRepository(sl<AppDatabase>()));
  sl.registerLazySingleton<PhotosRepository>(
      () => DriftPhotosRepository(sl<AppDatabase>()));
  sl.registerLazySingleton<BreedsRepository>(
      () => BreedsRepositoryImpl(sl<BreedsApi>(), sl<BreedsCache>()));
  sl.registerLazySingleton<CareLogRepository>(
      () => FirestoreCareLogRepository());

  // use cases
  sl.registerFactory(() => RefreshBreeds(sl<BreedsRepository>()));
  sl.registerFactory(() => AddReminder(sl<RemindersRepository>()));
  sl.registerFactory(() => SetReminderDone(sl<RemindersRepository>()));
  sl.registerFactory(() => AddCareLogEntry(sl<CareLogRepository>()));
  sl.registerFactory(() => SavePhoto(sl<PhotosRepository>()));
}

import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';
import '../../features/favorites/data/models/favorite_fixture_model.dart';

/// Database configuration and initialization
class DatabaseConfig {
  DatabaseConfig._();

  static bool _initialized = false;

  /// Initialize Hive database
  static Future<void> initialize() async {
    if (_initialized) return;

    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(FavoriteFixtureModelAdapter());

    // Open boxes
    await Hive.openBox<FavoriteFixtureModel>(
      AppConstants.hiveBoxFavorites,
    );

    _initialized = true;
  }

  /// Close all boxes
  static Future<void> close() async {
    await Hive.close();
    _initialized = false;
  }

  /// Clear all data (useful for testing)
  static Future<void> clearAll() async {
    final box = Hive.box<FavoriteFixtureModel>(
      AppConstants.hiveBoxFavorites,
    );
    await box.clear();
  }
}

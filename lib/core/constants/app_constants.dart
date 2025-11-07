/// Application-wide constants
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Football Fixtures';
  static const String appVersion = '1.0.0';

  // Database
  static const String hiveBoxFavorites = 'favorites_box';

  // Assets
  static const String fixturesJsonPath = 'lib/api_fixtures_response.json';

  // UI
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;

  // Animation
  static const Duration animationDuration = Duration(milliseconds: 300);

  // Error Messages
  static const String errorLoadingFixtures = 'Failed to load fixtures';
  static const String errorLoadingFavorites = 'Failed to load favorites';
  static const String errorSavingFavorite = 'Failed to save favorite';
  static const String errorDeletingFavorite = 'Failed to delete favorite';
  static const String errorParsingData = 'Failed to parse data';

  // Success Messages
  static const String successSavedFavorite = 'Favorite saved successfully';
  static const String successDeletedFavorite = 'Favorite deleted successfully';
  static const String successUpdatedFavorite = 'Favorite updated successfully';
}

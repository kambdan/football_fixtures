import '../entities/favorite_fixture_entity.dart';

/// Repository interface for favorites
abstract class FavoriteRepository {
  /// Get all favorites
  Future<List<FavoriteFixtureEntity>> getFavorites();

  /// Get favorite by ID
  Future<FavoriteFixtureEntity?> getFavoriteById(String id);

  /// Save favorite
  Future<void> saveFavorite(FavoriteFixtureEntity favorite);

  /// Update favorite
  Future<void> updateFavorite(FavoriteFixtureEntity favorite);

  /// Delete favorite
  Future<void> deleteFavorite(String id);

  /// Check if fixture is favorited
  Future<bool> isFavorite(int fixtureId);
}

import 'package:hive/hive.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/favorite_fixture_model.dart';

/// Local data source for favorites using Hive
abstract class FavoriteLocalDataSource {
  Future<List<FavoriteFixtureModel>> getFavorites();
  Future<FavoriteFixtureModel?> getFavoriteById(String id);
  Future<void> saveFavorite(FavoriteFixtureModel favorite);
  Future<void> updateFavorite(FavoriteFixtureModel favorite);
  Future<void> deleteFavorite(String id);
  Future<bool> isFavorite(int fixtureId);
}

class FavoriteLocalDataSourceImpl implements FavoriteLocalDataSource {
  final Box<FavoriteFixtureModel> _box;

  FavoriteLocalDataSourceImpl(this._box);

  factory FavoriteLocalDataSourceImpl.fromHive() {
    return FavoriteLocalDataSourceImpl(
      Hive.box<FavoriteFixtureModel>(AppConstants.hiveBoxFavorites),
    );
  }

  @override
  Future<List<FavoriteFixtureModel>> getFavorites() async {
    try {
      return _box.values.toList();
    } catch (e) {
      throw Exception('Failed to get favorites: $e');
    }
  }

  @override
  Future<FavoriteFixtureModel?> getFavoriteById(String id) async {
    try {
      return _box.get(id);
    } catch (e) {
      throw Exception('Failed to get favorite by id: $e');
    }
  }

  @override
  Future<void> saveFavorite(FavoriteFixtureModel favorite) async {
    try {
      await _box.put(favorite.id, favorite);
    } catch (e) {
      throw Exception('Failed to save favorite: $e');
    }
  }

  @override
  Future<void> updateFavorite(FavoriteFixtureModel favorite) async {
    try {
      if (_box.containsKey(favorite.id)) {
        await _box.put(favorite.id, favorite);
      } else {
        throw Exception('Favorite not found');
      }
    } catch (e) {
      throw Exception('Failed to update favorite: $e');
    }
  }

  @override
  Future<void> deleteFavorite(String id) async {
    try {
      await _box.delete(id);
    } catch (e) {
      throw Exception('Failed to delete favorite: $e');
    }
  }

  @override
  Future<bool> isFavorite(int fixtureId) async {
    try {
      final favorites = _box.values.toList();
      return favorites.any(
        (favorite) => favorite.fixtureJson['fixture']['id'] == fixtureId,
      );
    } catch (e) {
      return false;
    }
  }
}

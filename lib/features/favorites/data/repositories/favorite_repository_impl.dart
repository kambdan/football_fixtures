import '../../domain/entities/favorite_fixture_entity.dart';
import '../../domain/repositories/favorite_repository.dart';
import '../datasources/favorite_local_datasource.dart';
import '../models/favorite_fixture_model.dart';

/// Implementation of FavoriteRepository
class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteLocalDataSource localDataSource;

  FavoriteRepositoryImpl({required this.localDataSource});

  @override
  Future<List<FavoriteFixtureEntity>> getFavorites() async {
    try {
      final models = await localDataSource.getFavorites();
      return models.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to get favorites: $e');
    }
  }

  @override
  Future<FavoriteFixtureEntity?> getFavoriteById(String id) async {
    try {
      final model = await localDataSource.getFavoriteById(id);
      return model?.toEntity();
    } catch (e) {
      throw Exception('Failed to get favorite by id: $e');
    }
  }

  @override
  Future<void> saveFavorite(FavoriteFixtureEntity favorite) async {
    try {
      final model = FavoriteFixtureModel.fromEntity(favorite);
      await localDataSource.saveFavorite(model);
    } catch (e) {
      throw Exception('Failed to save favorite: $e');
    }
  }

  @override
  Future<void> updateFavorite(FavoriteFixtureEntity favorite) async {
    try {
      final model = FavoriteFixtureModel.fromEntity(favorite);
      await localDataSource.updateFavorite(model);
    } catch (e) {
      throw Exception('Failed to update favorite: $e');
    }
  }

  @override
  Future<void> deleteFavorite(String id) async {
    try {
      await localDataSource.deleteFavorite(id);
    } catch (e) {
      throw Exception('Failed to delete favorite: $e');
    }
  }

  @override
  Future<bool> isFavorite(int fixtureId) async {
    try {
      return await localDataSource.isFavorite(fixtureId);
    } catch (e) {
      return false;
    }
  }
}

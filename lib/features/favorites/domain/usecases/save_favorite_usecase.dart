import '../../../../core/usecases/usecase.dart';
import '../entities/favorite_fixture_entity.dart';
import '../repositories/favorite_repository.dart';

/// Use case for saving a favorite
class SaveFavoriteUseCase implements UseCase<void, FavoriteFixtureEntity> {
  final FavoriteRepository repository;

  SaveFavoriteUseCase(this.repository);

  @override
  Future<void> call(FavoriteFixtureEntity params) async {
    return await repository.saveFavorite(params);
  }
}

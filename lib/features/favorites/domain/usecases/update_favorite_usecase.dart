import '../../../../core/usecases/usecase.dart';
import '../entities/favorite_fixture_entity.dart';
import '../repositories/favorite_repository.dart';

/// Use case for updating a favorite
class UpdateFavoriteUseCase implements UseCase<void, FavoriteFixtureEntity> {
  final FavoriteRepository repository;

  UpdateFavoriteUseCase(this.repository);

  @override
  Future<void> call(FavoriteFixtureEntity params) async {
    return await repository.updateFavorite(params);
  }
}

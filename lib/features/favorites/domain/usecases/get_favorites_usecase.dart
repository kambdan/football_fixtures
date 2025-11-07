import '../../../../core/usecases/usecase.dart';
import '../entities/favorite_fixture_entity.dart';
import '../repositories/favorite_repository.dart';

/// Use case for getting all favorites
class GetFavoritesUseCase
    implements UseCase<List<FavoriteFixtureEntity>, NoParams> {
  final FavoriteRepository repository;

  GetFavoritesUseCase(this.repository);

  @override
  Future<List<FavoriteFixtureEntity>> call(NoParams params) async {
    return await repository.getFavorites();
  }
}

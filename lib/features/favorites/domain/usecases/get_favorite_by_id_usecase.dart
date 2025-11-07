import '../../../../core/usecases/usecase.dart';
import '../entities/favorite_fixture_entity.dart';
import '../repositories/favorite_repository.dart';

/// Parameters for GetFavoriteByIdUseCase
class GetFavoriteByIdParams {
  final String id;

  GetFavoriteByIdParams(this.id);
}

/// Use case for getting favorite by ID
class GetFavoriteByIdUseCase
    implements UseCase<FavoriteFixtureEntity?, GetFavoriteByIdParams> {
  final FavoriteRepository repository;

  GetFavoriteByIdUseCase(this.repository);

  @override
  Future<FavoriteFixtureEntity?> call(GetFavoriteByIdParams params) async {
    return await repository.getFavoriteById(params.id);
  }
}

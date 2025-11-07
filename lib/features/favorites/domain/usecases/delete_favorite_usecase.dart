import '../../../../core/usecases/usecase.dart';
import '../repositories/favorite_repository.dart';

/// Parameters for DeleteFavoriteUseCase
class DeleteFavoriteParams {
  final String id;

  DeleteFavoriteParams(this.id);
}

/// Use case for deleting a favorite
class DeleteFavoriteUseCase implements UseCase<void, DeleteFavoriteParams> {
  final FavoriteRepository repository;

  DeleteFavoriteUseCase(this.repository);

  @override
  Future<void> call(DeleteFavoriteParams params) async {
    return await repository.deleteFavorite(params.id);
  }
}

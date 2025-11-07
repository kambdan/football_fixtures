import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../fixtures/domain/entities/fixture_entity.dart';
import '../../domain/entities/favorite_fixture_entity.dart';
import '../../domain/usecases/delete_favorite_usecase.dart';
import '../../domain/usecases/get_favorite_by_id_usecase.dart';
import '../../domain/usecases/get_favorites_usecase.dart';
import '../../domain/usecases/save_favorite_usecase.dart';
import '../../domain/usecases/update_favorite_usecase.dart';
import 'favorites_state.dart';

/// Cubit for managing favorites state (PreferenceCubit as per requirements)
class FavoritesCubit extends Cubit<FavoritesState> {
  final GetFavoritesUseCase getFavoritesUseCase;
  final GetFavoriteByIdUseCase getFavoriteByIdUseCase;
  final SaveFavoriteUseCase saveFavoriteUseCase;
  final UpdateFavoriteUseCase updateFavoriteUseCase;
  final DeleteFavoriteUseCase deleteFavoriteUseCase;

  final _uuid = const Uuid();

  FavoritesCubit({
    required this.getFavoritesUseCase,
    required this.getFavoriteByIdUseCase,
    required this.saveFavoriteUseCase,
    required this.updateFavoriteUseCase,
    required this.deleteFavoriteUseCase,
  }) : super(FavoritesInitial());

  /// Load all favorites
  Future<void> loadFavorites() async {
    try {
      emit(FavoritesLoading());

      final favorites = await getFavoritesUseCase(NoParams());

      emit(FavoritesLoaded(favorites));
    } catch (e) {
      emit(FavoritesError('Failed to load favorites: ${e.toString()}'));
    }
  }

  /// Save a new favorite
  Future<void> saveFavorite({
    required FixtureEntity fixture,
    required String customName,
  }) async {
    try {
      emit(FavoritesSaving());

      final now = DateTime.now();
      final favorite = FavoriteFixtureEntity(
        id: _uuid.v4(),
        customName: customName,
        fixture: fixture,
        createdAt: now,
        updatedAt: now,
      );

      await saveFavoriteUseCase(favorite);

      emit(const FavoritesSaved('Favorite saved successfully'));

      // Reload favorites
      await loadFavorites();
    } catch (e) {
      emit(FavoritesError('Failed to save favorite: ${e.toString()}'));
    }
  }

  /// Update an existing favorite
  Future<void> updateFavorite({
    required String id,
    required String customName,
  }) async {
    try {
      emit(FavoritesSaving());

      final existing = await getFavoriteByIdUseCase(
        GetFavoriteByIdParams(id),
      );

      if (existing == null) {
        emit(const FavoritesError('Favorite not found'));
        return;
      }

      final updated = existing.copyWith(
        customName: customName,
        updatedAt: DateTime.now(),
      );

      await updateFavoriteUseCase(updated);

      emit(const FavoritesSaved('Favorite updated successfully'));

      // Reload favorites
      await loadFavorites();
    } catch (e) {
      emit(FavoritesError('Failed to update favorite: ${e.toString()}'));
    }
  }

  /// Delete a favorite
  Future<void> deleteFavorite(String id) async {
    try {
      emit(FavoritesDeleting());

      await deleteFavoriteUseCase(DeleteFavoriteParams(id));

      emit(const FavoritesDeleted('Favorite deleted successfully'));

      // Reload favorites
      await loadFavorites();
    } catch (e) {
      emit(FavoritesError('Failed to delete favorite: ${e.toString()}'));
    }
  }

  /// Refresh favorites
  Future<void> refresh() async {
    await loadFavorites();
  }
}

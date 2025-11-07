import 'package:equatable/equatable.dart';
import '../../domain/entities/favorite_fixture_entity.dart';

/// Base state for favorites
abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class FavoritesInitial extends FavoritesState {}

/// Loading state
class FavoritesLoading extends FavoritesState {}

/// Success state with loaded favorites
class FavoritesLoaded extends FavoritesState {
  final List<FavoriteFixtureEntity> favorites;

  const FavoritesLoaded(this.favorites);

  @override
  List<Object?> get props => [favorites];
}

/// Error state
class FavoritesError extends FavoritesState {
  final String message;

  const FavoritesError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Saving state
class FavoritesSaving extends FavoritesState {}

/// Successfully saved
class FavoritesSaved extends FavoritesState {
  final String message;

  const FavoritesSaved(this.message);

  @override
  List<Object?> get props => [message];
}

/// Deleting state
class FavoritesDeleting extends FavoritesState {}

/// Successfully deleted
class FavoritesDeleted extends FavoritesState {
  final String message;

  const FavoritesDeleted(this.message);

  @override
  List<Object?> get props => [message];
}

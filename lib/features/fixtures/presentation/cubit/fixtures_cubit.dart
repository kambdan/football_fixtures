import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_fixtures_usecase.dart';
import '../../domain/usecases/search_fixtures_usecase.dart';
import 'fixtures_state.dart';

/// Cubit for managing fixtures state (ApiCubit as per requirements)
class FixturesCubit extends Cubit<FixturesState> {
  final GetFixturesUseCase getFixturesUseCase;
  final SearchFixturesUseCase searchFixturesUseCase;

  FixturesCubit({
    required this.getFixturesUseCase,
    required this.searchFixturesUseCase,
  }) : super(FixturesInitial());

  /// Load all fixtures
  Future<void> loadFixtures() async {
    try {
      emit(FixturesLoading());

      final fixtures = await getFixturesUseCase(NoParams());

      emit(FixturesLoaded(
        fixtures: fixtures,
        filteredFixtures: fixtures,
      ));
    } catch (e) {
      emit(FixturesError('Failed to load fixtures: ${e.toString()}'));
    }
  }

  /// Search fixtures with debounce
  Future<void> searchFixtures(String query) async {
    final currentState = state;

    // If not loaded yet, load first
    if (currentState is! FixturesLoaded) {
      await loadFixtures();
      if (state is! FixturesLoaded) return;
    }

    final loadedState = state as FixturesLoaded;

    try {
      if (query.isEmpty) {
        // Show all fixtures when search is empty
        emit(loadedState.copyWith(
          filteredFixtures: loadedState.fixtures,
          searchQuery: '',
        ));
        return;
      }

      // Emit searching state (still show current results)
      emit(loadedState.copyWith(searchQuery: query));

      // Perform search
      final results = await searchFixturesUseCase(
        SearchFixturesParams(query),
      );

      // Only update if we're still in loaded state and query hasn't changed
      if (state is FixturesLoaded) {
        final currentLoadedState = state as FixturesLoaded;
        if (currentLoadedState.searchQuery == query) {
          emit(loadedState.copyWith(
            filteredFixtures: results,
            searchQuery: query,
          ));
        }
      }
    } catch (e) {
      emit(FixturesError('Failed to search fixtures: ${e.toString()}'));
    }
  }

  /// Refresh fixtures
  Future<void> refresh() async {
    await loadFixtures();
  }

  /// Clear search
  void clearSearch() {
    if (state is FixturesLoaded) {
      final loadedState = state as FixturesLoaded;
      emit(loadedState.copyWith(
        filteredFixtures: loadedState.fixtures,
        searchQuery: '',
      ));
    }
  }
}

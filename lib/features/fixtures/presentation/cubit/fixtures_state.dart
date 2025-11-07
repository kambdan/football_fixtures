import 'package:equatable/equatable.dart';
import '../../domain/entities/fixture_entity.dart';

/// Base state for fixtures
abstract class FixturesState extends Equatable {
  const FixturesState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class FixturesInitial extends FixturesState {}

/// Loading state
class FixturesLoading extends FixturesState {}

/// Success state with loaded fixtures
class FixturesLoaded extends FixturesState {
  final List<FixtureEntity> fixtures;
  final List<FixtureEntity> filteredFixtures;
  final String searchQuery;

  const FixturesLoaded({
    required this.fixtures,
    required this.filteredFixtures,
    this.searchQuery = '',
  });

  @override
  List<Object?> get props => [fixtures, filteredFixtures, searchQuery];

  /// Create a copy with updated fields
  FixturesLoaded copyWith({
    List<FixtureEntity>? fixtures,
    List<FixtureEntity>? filteredFixtures,
    String? searchQuery,
  }) {
    return FixturesLoaded(
      fixtures: fixtures ?? this.fixtures,
      filteredFixtures: filteredFixtures ?? this.filteredFixtures,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

/// Error state
class FixturesError extends FixturesState {
  final String message;

  const FixturesError(this.message);

  @override
  List<Object?> get props => [message];
}

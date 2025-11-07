import 'package:equatable/equatable.dart';
import '../../../fixtures/domain/entities/fixture_entity.dart';

/// Favorite fixture entity - Pure business object
class FavoriteFixtureEntity extends Equatable {
  final String id; // UUID for local storage
  final String customName;
  final FixtureEntity fixture;
  final DateTime createdAt;
  final DateTime updatedAt;

  const FavoriteFixtureEntity({
    required this.id,
    required this.customName,
    required this.fixture,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Create a copy with updated fields
  FavoriteFixtureEntity copyWith({
    String? id,
    String? customName,
    FixtureEntity? fixture,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FavoriteFixtureEntity(
      id: id ?? this.id,
      customName: customName ?? this.customName,
      fixture: fixture ?? this.fixture,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        customName,
        fixture,
        createdAt,
        updatedAt,
      ];
}

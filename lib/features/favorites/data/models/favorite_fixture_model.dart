import 'package:hive/hive.dart';
import '../../../fixtures/data/models/fixture_model.dart';
import '../../domain/entities/favorite_fixture_entity.dart';

part 'favorite_fixture_model.g.dart';

/// Favorite fixture data model - Handles JSON and Hive serialization
@HiveType(typeId: 0)
class FavoriteFixtureModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String customName;

  @HiveField(2)
  final Map<String, dynamic> fixtureJson;

  @HiveField(3)
  final DateTime createdAt;

  @HiveField(4)
  final DateTime updatedAt;

  FavoriteFixtureModel({
    required this.id,
    required this.customName,
    required this.fixtureJson,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Create from entity
  factory FavoriteFixtureModel.fromEntity(FavoriteFixtureEntity entity) {
    return FavoriteFixtureModel(
      id: entity.id,
      customName: entity.customName,
      fixtureJson: FixtureModel(
        id: entity.fixture.id,
        referee: entity.fixture.referee,
        date: entity.fixture.date,
        venueName: entity.fixture.venueName,
        venueCity: entity.fixture.venueCity,
        status: entity.fixture.status,
        leagueName: entity.fixture.leagueName,
        leagueCountry: entity.fixture.leagueCountry,
        leagueLogo: entity.fixture.leagueLogo,
        leagueSeason: entity.fixture.leagueSeason,
        round: entity.fixture.round,
        homeTeamName: entity.fixture.homeTeamName,
        homeTeamLogo: entity.fixture.homeTeamLogo,
        awayTeamName: entity.fixture.awayTeamName,
        awayTeamLogo: entity.fixture.awayTeamLogo,
        homeGoals: entity.fixture.homeGoals,
        awayGoals: entity.fixture.awayGoals,
        halftimeHomeGoals: entity.fixture.halftimeHomeGoals,
        halftimeAwayGoals: entity.fixture.halftimeAwayGoals,
      ).toJson(),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  /// Create from JSON
  factory FavoriteFixtureModel.fromJson(Map<String, dynamic> json) {
    return FavoriteFixtureModel(
      id: json['id'] as String,
      customName: json['customName'] as String,
      fixtureJson: json['fixture'] as Map<String, dynamic>,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customName': customName,
      'fixture': fixtureJson,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  /// Convert to entity
  FavoriteFixtureEntity toEntity() {
    return FavoriteFixtureEntity(
      id: id,
      customName: customName,
      fixture: FixtureModel.fromJson(fixtureJson),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Create a copy with updated fields
  FavoriteFixtureModel copyWith({
    String? id,
    String? customName,
    Map<String, dynamic>? fixtureJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FavoriteFixtureModel(
      id: id ?? this.id,
      customName: customName ?? this.customName,
      fixtureJson: fixtureJson ?? this.fixtureJson,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

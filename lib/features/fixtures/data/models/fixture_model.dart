import '../../domain/entities/fixture_entity.dart';

/// Fixture data model - Handles JSON serialization
class FixtureModel extends FixtureEntity {
  const FixtureModel({
    required super.id,
    super.referee,
    required super.date,
    required super.venueName,
    required super.venueCity,
    required super.status,
    required super.leagueName,
    required super.leagueCountry,
    required super.leagueLogo,
    required super.leagueSeason,
    required super.round,
    required super.homeTeamName,
    required super.homeTeamLogo,
    required super.awayTeamName,
    required super.awayTeamLogo,
    super.homeGoals,
    super.awayGoals,
    super.halftimeHomeGoals,
    super.halftimeAwayGoals,
  });

  /// Create from JSON
  factory FixtureModel.fromJson(Map<String, dynamic> json) {
    return FixtureModel(
      id: json['fixture']['id'] as int,
      referee: json['fixture']['referee'] as String?,
      date: DateTime.parse(json['fixture']['date'] as String),
      venueName: json['fixture']['venue']['name'] as String? ?? 'Unknown',
      venueCity: json['fixture']['venue']['city'] as String? ?? 'Unknown',
      status: json['fixture']['status']['long'] as String? ?? 'Unknown',
      leagueName: json['league']['name'] as String,
      leagueCountry: json['league']['country'] as String,
      leagueLogo: json['league']['logo'] as String,
      leagueSeason: json['league']['season'] as int,
      round: json['league']['round'] as String,
      homeTeamName: json['teams']['home']['name'] as String,
      homeTeamLogo: json['teams']['home']['logo'] as String,
      awayTeamName: json['teams']['away']['name'] as String,
      awayTeamLogo: json['teams']['away']['logo'] as String,
      homeGoals: json['goals']['home'] as int?,
      awayGoals: json['goals']['away'] as int?,
      halftimeHomeGoals: json['score']['halftime']['home'] as int?,
      halftimeAwayGoals: json['score']['halftime']['away'] as int?,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'fixture': {
        'id': id,
        'referee': referee,
        'date': date.toIso8601String(),
        'venue': {
          'name': venueName,
          'city': venueCity,
        },
        'status': {
          'long': status,
        },
      },
      'league': {
        'name': leagueName,
        'country': leagueCountry,
        'logo': leagueLogo,
        'season': leagueSeason,
        'round': round,
      },
      'teams': {
        'home': {
          'name': homeTeamName,
          'logo': homeTeamLogo,
        },
        'away': {
          'name': awayTeamName,
          'logo': awayTeamLogo,
        },
      },
      'goals': {
        'home': homeGoals,
        'away': awayGoals,
      },
      'score': {
        'halftime': {
          'home': halftimeHomeGoals,
          'away': halftimeAwayGoals,
        },
      },
    };
  }

  /// Convert to entity
  FixtureEntity toEntity() => this;
}

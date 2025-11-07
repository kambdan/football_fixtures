import 'package:equatable/equatable.dart';

/// Fixture entity - Pure business object
class FixtureEntity extends Equatable {
  final int id;
  final String? referee;
  final DateTime date;
  final String venueName;
  final String venueCity;
  final String status;
  final String leagueName;
  final String leagueCountry;
  final String leagueLogo;
  final int leagueSeason;
  final String round;
  final String homeTeamName;
  final String homeTeamLogo;
  final String awayTeamName;
  final String awayTeamLogo;
  final int? homeGoals;
  final int? awayGoals;
  final int? halftimeHomeGoals;
  final int? halftimeAwayGoals;

  const FixtureEntity({
    required this.id,
    this.referee,
    required this.date,
    required this.venueName,
    required this.venueCity,
    required this.status,
    required this.leagueName,
    required this.leagueCountry,
    required this.leagueLogo,
    required this.leagueSeason,
    required this.round,
    required this.homeTeamName,
    required this.homeTeamLogo,
    required this.awayTeamName,
    required this.awayTeamLogo,
    this.homeGoals,
    this.awayGoals,
    this.halftimeHomeGoals,
    this.halftimeAwayGoals,
  });

  @override
  List<Object?> get props => [
        id,
        referee,
        date,
        venueName,
        venueCity,
        status,
        leagueName,
        leagueCountry,
        leagueLogo,
        leagueSeason,
        round,
        homeTeamName,
        homeTeamLogo,
        awayTeamName,
        awayTeamLogo,
        homeGoals,
        awayGoals,
        halftimeHomeGoals,
        halftimeAwayGoals,
      ];
}

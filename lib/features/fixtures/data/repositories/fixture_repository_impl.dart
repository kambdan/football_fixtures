import '../../domain/entities/fixture_entity.dart';
import '../../domain/repositories/fixture_repository.dart';
import '../datasources/fixture_local_datasource.dart';

/// Implementation of FixtureRepository
class FixtureRepositoryImpl implements FixtureRepository {
  final FixtureLocalDataSource localDataSource;

  FixtureRepositoryImpl({required this.localDataSource});

  @override
  Future<List<FixtureEntity>> getFixtures() async {
    try {
      final fixtures = await localDataSource.getFixtures();
      return fixtures.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to get fixtures: $e');
    }
  }

  @override
  Future<List<FixtureEntity>> searchFixtures(String query) async {
    try {
      final allFixtures = await getFixtures();
      final lowercaseQuery = query.toLowerCase();

      return allFixtures.where((fixture) {
        final homeTeam = fixture.homeTeamName.toLowerCase();
        final awayTeam = fixture.awayTeamName.toLowerCase();
        final league = fixture.leagueName.toLowerCase();
        final venue = fixture.venueName.toLowerCase();

        // Check for score pattern (e.g., "2-1", "0-0", "3 2")
        final scorePattern = RegExp(r'^\d+[\s\-]\d+$');
        bool matchesScore = false;
        
        if (scorePattern.hasMatch(lowercaseQuery.trim())) {
          final parts = lowercaseQuery.trim().split(RegExp(r'[\s\-]'));
          if (parts.length == 2) {
            final homeGoal = int.tryParse(parts[0]);
            final awayGoal = int.tryParse(parts[1]);
            matchesScore = fixture.homeGoals == homeGoal && fixture.awayGoals == awayGoal;
          }
        }

        return homeTeam.contains(lowercaseQuery) ||
            awayTeam.contains(lowercaseQuery) ||
            league.contains(lowercaseQuery) ||
            venue.contains(lowercaseQuery) ||
            matchesScore;
      }).toList();
    } catch (e) {
      throw Exception('Failed to search fixtures: $e');
    }
  }

  @override
  Future<FixtureEntity?> getFixtureById(int id) async {
    try {
      final allFixtures = await getFixtures();
      return allFixtures.firstWhere(
        (fixture) => fixture.id == id,
        orElse: () => throw Exception('Fixture not found'),
      );
    } catch (e) {
      return null;
    }
  }
}

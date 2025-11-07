import '../entities/fixture_entity.dart';

/// Repository interface for fixtures
/// This defines the contract that the data layer must implement
abstract class FixtureRepository {
  /// Get all fixtures
  Future<List<FixtureEntity>> getFixtures();

  /// Search fixtures by team name
  Future<List<FixtureEntity>> searchFixtures(String query);

  /// Get fixture by ID
  Future<FixtureEntity?> getFixtureById(int id);
}

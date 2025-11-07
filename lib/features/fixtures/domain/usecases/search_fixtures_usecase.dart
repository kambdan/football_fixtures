import '../../../../core/usecases/usecase.dart';
import '../entities/fixture_entity.dart';
import '../repositories/fixture_repository.dart';

/// Parameters for SearchFixturesUseCase
class SearchFixturesParams {
  final String query;

  SearchFixturesParams(this.query);
}

/// Use case for searching fixtures
class SearchFixturesUseCase
    implements UseCase<List<FixtureEntity>, SearchFixturesParams> {
  final FixtureRepository repository;

  SearchFixturesUseCase(this.repository);

  @override
  Future<List<FixtureEntity>> call(SearchFixturesParams params) async {
    if (params.query.isEmpty) {
      return await repository.getFixtures();
    }
    return await repository.searchFixtures(params.query);
  }
}

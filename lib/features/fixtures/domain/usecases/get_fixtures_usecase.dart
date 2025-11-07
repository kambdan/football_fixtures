import '../../../../core/usecases/usecase.dart';
import '../entities/fixture_entity.dart';
import '../repositories/fixture_repository.dart';

/// Use case for getting all fixtures
class GetFixturesUseCase implements UseCase<List<FixtureEntity>, NoParams> {
  final FixtureRepository repository;

  GetFixturesUseCase(this.repository);

  @override
  Future<List<FixtureEntity>> call(NoParams params) async {
    return await repository.getFixtures();
  }
}

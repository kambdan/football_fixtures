import 'package:equatable/equatable.dart';

/// Base class for all failures
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Database failure
class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

/// Data parsing failure
class ParsingFailure extends Failure {
  const ParsingFailure(super.message);
}

/// General cache failure
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

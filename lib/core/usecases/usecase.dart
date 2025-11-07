import 'package:equatable/equatable.dart';

/// Base class for all use cases that return a result
/// [Type] is the type of the result
/// [Params] is the type of the parameters
abstract class UseCase<Type, Params> {
  Future<Type> call(Params params);
}

/// Use case with no parameters
class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}

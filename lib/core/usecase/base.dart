import 'package:fpdart/fpdart.dart';
import 'package:trogon_learning/core/errors/failure.dart';

abstract class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

class NoParams {}

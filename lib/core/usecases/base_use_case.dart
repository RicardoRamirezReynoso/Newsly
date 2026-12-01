import 'package:dartz/dartz.dart';
import 'package:newsly/core/error/failure.dart';

// Contrato de los casos de uso asíncronos que pueden fallar
abstract interface class BaseUseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

class NoParams {
  const NoParams();
}

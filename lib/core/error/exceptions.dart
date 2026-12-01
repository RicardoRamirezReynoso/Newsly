import 'package:newsly/core/error/failure.dart';

// Identifica errores de la fuente remota ajenos al código HTTP
class RemoteDataException implements Exception {
  const RemoteDataException(this.kind);

  final FailureKind kind;
}

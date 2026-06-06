import 'failure.dart';

sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;
  Failure toFailure();

  @override
  String toString() => '$runtimeType: $message';
}

class NetworkException extends AppException {
  const NetworkException(super.message);
  @override
  Failure toFailure() => Failure.network(message: message);
}

class UnauthorizedException extends AppException {
  const UnauthorizedException(super.message);
  @override
  Failure toFailure() => Failure.unauthorized(message: message);
}

class ForbiddenException extends AppException {
  const ForbiddenException(super.message);
  @override
  Failure toFailure() => Failure.unauthorized(message: message);
}

class NotFoundException extends AppException {
  const NotFoundException(super.message);
  @override
  Failure toFailure() => Failure.notFound(message: message);
}

class ServerException extends AppException {
  const ServerException(super.message, {this.statusCode});
  final int? statusCode;
  @override
  Failure toFailure() => Failure.server(message: message, statusCode: statusCode);
}

class CacheException extends AppException {
  const CacheException(super.message);
  @override
  Failure toFailure() => Failure.cache(message: message);
}

class UnknownException extends AppException {
  const UnknownException(super.message);
  @override
  Failure toFailure() => Failure.unknown(message: message);
}

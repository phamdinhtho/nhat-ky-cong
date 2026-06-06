import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const factory Failure.network({required String message}) = NetworkFailure;
  const factory Failure.unauthorized({required String message}) = UnauthorizedFailure;
  const factory Failure.notFound({required String message}) = NotFoundFailure;
  const factory Failure.server({required String message, int? statusCode}) = ServerFailure;
  const factory Failure.cache({required String message}) = CacheFailure;
  const factory Failure.unknown({required String message}) = UnknownFailure;

  const Failure._();

  String get displayMessage => message;
}

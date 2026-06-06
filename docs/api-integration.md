# API Integration — nhatky-cong

## 1. Dio Client Setup

```dart
// lib/core/network/dio_client.dart

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/logging_interceptor.dart';

part 'dio_client.g.dart';

@Riverpod(keepAlive: true)
Dio dioClient(DioClientRef ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: const String.fromEnvironment('API_BASE_URL',
          defaultValue: 'https://api.dev.nhatky-cong.com'),
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  dio.interceptors.addAll([
    ref.read(authInterceptorProvider),
    LoggingInterceptor(),              // chỉ trong debug
    // RetryInterceptor(dio, retries: 3), // nếu cần retry
  ]);

  return dio;
}
```

---

## 2. Auth Interceptor (JWT)

```dart
// lib/core/network/interceptors/auth_interceptor.dart

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_interceptor.g.dart';

@Riverpod(keepAlive: true)
AuthInterceptor authInterceptor(AuthInterceptorRef ref) {
  return AuthInterceptor(ref.read(secureStorageProvider));
}

class AuthInterceptor extends Interceptor {
  const AuthInterceptor(this._storage);

  final FlutterSecureStorage _storage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.read(key: 'access_token');
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      // Token hết hạn → thử refresh
      final refreshed = await _tryRefreshToken();
      if (refreshed) {
        // Retry request gốc với token mới
        final token = await _storage.read(key: 'access_token');
        final opts = err.requestOptions;
        opts.headers['Authorization'] = 'Bearer $token';
        try {
          final response = await Dio().fetch(opts);
          handler.resolve(response);
          return;
        } catch (_) {}
      }
      // Refresh thất bại → logout
      await _storage.deleteAll();
      // TODO: navigate to login via router
    }
    handler.next(err);
  }

  Future<bool> _tryRefreshToken() async {
    try {
      final refreshToken = await _storage.read(key: 'refresh_token');
      if (refreshToken == null) return false;

      final response = await Dio().post(
        '${const String.fromEnvironment('API_BASE_URL')}/auth/refresh',
        data: {'refresh_token': refreshToken},
      );
      await _storage.write(
          key: 'access_token', value: response.data['access_token'] as String);
      return true;
    } catch (_) {
      return false;
    }
  }
}
```

---

## 3. Error Mapping: DioException → AppException

```dart
// lib/core/network/error_mapper.dart

import 'package:dio/dio.dart';
import '../error/app_exception.dart';

AppException mapDioException(DioException e) {
  return switch (e.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.sendTimeout =>
      const NetworkException('Kết nối quá thời gian. Vui lòng thử lại.'),

    DioExceptionType.connectionError =>
      const NetworkException('Không có kết nối mạng. Vui lòng kiểm tra lại.'),

    DioExceptionType.badResponse => switch (e.response?.statusCode) {
        400 => ServerException(
            _extractMessage(e) ?? 'Dữ liệu không hợp lệ.',
            statusCode: 400,
          ),
        401 => const UnauthorizedException('Phiên đăng nhập hết hạn.'),
        403 => const ForbiddenException('Bạn không có quyền thực hiện thao tác này.'),
        404 => NotFoundExceptionImpl(_extractMessage(e) ?? 'Không tìm thấy dữ liệu.'),
        422 => ValidationException(
            _extractMessage(e) ?? 'Dữ liệu không hợp lệ.',
            errors: _extractValidationErrors(e),
          ),
        500 || 502 || 503 =>
          const ServerException('Lỗi máy chủ. Vui lòng thử lại sau.'),
        _ => ServerException(
            _extractMessage(e) ?? 'Đã có lỗi xảy ra.',
            statusCode: e.response?.statusCode,
          ),
      },

    _ => UnknownException(e.message ?? 'Đã có lỗi không xác định.'),
  };
}

String? _extractMessage(DioException e) {
  try {
    final data = e.response?.data;
    if (data is Map<String, dynamic>) {
      return data['message'] as String? ?? data['error'] as String?;
    }
  } catch (_) {}
  return null;
}

Map<String, List<String>> _extractValidationErrors(DioException e) {
  try {
    final data = e.response?.data as Map<String, dynamic>?;
    final errors = data?['errors'] as Map<String, dynamic>?;
    return errors?.map(
          (k, v) => MapEntry(k, (v as List).cast<String>()),
        ) ??
        {};
  } catch (_) {
    return {};
  }
}
```

---

## 4. Dùng trong DataSource

```dart
class AttendanceRemoteDataSourceImpl implements AttendanceRemoteDataSource {
  const AttendanceRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<AttendanceModel>> getAll({DateTime? date}) async {
    try {
      final response = await _dio.get('/attendances');
      return (response.data as List)
          .map((e) => AttendanceModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e); // convert sang AppException
    }
  }
}
```

---

## 5. Model Pattern: freezed + json_serializable

```dart
// Tên field API khác Dart → dùng @JsonKey
@freezed
class AppointmentModel with _$AppointmentModel {
  const factory AppointmentModel({
    required String id,
    required String title,
    @JsonKey(name: 'start_time') required DateTime startTime,
    @JsonKey(name: 'end_time') required DateTime endTime,
    @JsonKey(name: 'is_all_day', defaultValue: false) required bool isAllDay,
    @JsonKey(name: 'reminder_minutes') int? reminderMinutes,
    // Nested object
    @JsonKey(name: 'created_by') required UserModel createdBy,
    // List
    @Default([]) List<String> tags,
  }) = _AppointmentModel;

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);
}

// DateTime custom serializer (nếu API dùng Unix timestamp)
@JsonSerializable()
class SomeModel {
  @JsonKey(
    fromJson: _fromTimestamp,
    toJson: _toTimestamp,
  )
  final DateTime createdAt;

  static DateTime _fromTimestamp(int ts) =>
      DateTime.fromMillisecondsSinceEpoch(ts * 1000);
  static int _toTimestamp(DateTime dt) =>
      dt.millisecondsSinceEpoch ~/ 1000;
}
```

---

## 6. Logging Interceptor (debug only)

```dart
// lib/core/network/interceptors/logging_interceptor.dart

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('→ ${options.method} ${options.uri}');
      if (options.data != null) debugPrint('  Body: ${options.data}');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('← ${response.statusCode} ${response.requestOptions.uri}');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('✗ ${err.response?.statusCode} ${err.requestOptions.uri}');
      debugPrint('  ${err.message}');
    }
    handler.next(err);
  }
}
```

---

## 7. Mock Strategy trong Test

**Nguyên tắc: mock Repository, không mock Dio.**

```dart
// test/features/attendance/controllers/attendance_controller_test.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'package:nhatky_cong/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:nhatky_cong/features/attendance/presentation/controllers/attendance_controller.dart';

class MockAttendanceRepository extends Mock implements AttendanceRepository {}

void main() {
  late MockAttendanceRepository mockRepo;
  late ProviderContainer container;

  setUp(() {
    mockRepo = MockAttendanceRepository();
    container = ProviderContainer(
      overrides: [
        // Override repository provider với mock
        attendanceRepositoryProvider.overrideWithValue(mockRepo),
      ],
    );
  });

  tearDown(() => container.dispose());

  test('build() fetches attendances successfully', () async {
    when(() => mockRepo.getAll()).thenAnswer(
      (_) async => right([
        const Attendance(id: '1', checkInTime: DateTime(2024, 1, 1, 9), status: AttendanceStatus.present),
      ]),
    );

    final result = await container.read(attendanceControllerProvider.future);

    expect(result, hasLength(1));
    expect(result.first.id, '1');
  });

  test('build() returns error on failure', () async {
    when(() => mockRepo.getAll()).thenAnswer(
      (_) async => left(const Failure.network(message: 'No connection')),
    );

    final state = container.read(attendanceControllerProvider);

    await expectLater(
      container.read(attendanceControllerProvider.future),
      throwsA(isA<Exception>()),
    );
  });
}
```

---

## 8. Environments / Flavors

```dart
// lib/core/config/app_config.dart

class AppConfig {
  const AppConfig._();

  static const baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.dev.nhatky-cong.com',
  );

  static const flavor = String.fromEnvironment(
    'FLAVOR',
    defaultValue: 'dev',
  );

  static bool get isProduction => flavor == 'prod';
}

// Chạy với flavor:
// flutter run --flavor dev --dart-define=API_BASE_URL=https://api.dev.example.com --dart-define=FLAVOR=dev
// flutter run --flavor prod --dart-define=API_BASE_URL=https://api.example.com --dart-define=FLAVOR=prod
```

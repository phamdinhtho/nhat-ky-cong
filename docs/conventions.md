# Conventions — nhatky-cong

## 1. Naming

| Loại | Convention | Ví dụ |
|---|---|---|
| File | snake_case | `attendance_screen.dart`, `check_in_usecase.dart` |
| Class | PascalCase | `AttendanceScreen`, `CheckInUsecase` |
| Variable / field | camelCase | `attendanceList`, `isLoading` |
| Constant | lowerCamelCase hoặc SCREAMING_SNAKE | `defaultTimeout`, `MAX_RETRY` |
| Provider | `<noun>Provider` hoặc `<noun>ControllerProvider` | `attendanceControllerProvider` |
| Riverpod notifier | `<Feature>Controller` | `AttendanceController` |
| Repository (abstract) | `<Feature>Repository` | `AttendanceRepository` |
| Repository (impl) | `<Feature>RepositoryImpl` | `AttendanceRepositoryImpl` |
| DataSource (abstract) | `<Feature>RemoteDataSource` | `AttendanceRemoteDataSource` |
| DataSource (impl) | `<Feature>RemoteDataSourceImpl` | `AttendanceRemoteDataSourceImpl` |
| Entity | danh từ domain | `Attendance`, `Appointment`, `Reminder` |
| Model | entity + `Model` | `AttendanceModel`, `AppointmentModel` |

---

## 2. Controller Pattern (AsyncNotifier)

```dart
// lib/features/attendance/presentation/controllers/attendance_controller.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/attendance.dart';
import '../../domain/repositories/attendance_repository.dart';

part 'attendance_controller.g.dart';

@riverpod
class AttendanceController extends _$AttendanceController {
  // build() = initial state, chạy 1 lần khi provider được tạo
  // Có thể nhận params: build(String date) → tạo family provider
  @override
  Future<List<Attendance>> build() async {
    // ref.watch ở đây để tự rebuild khi dependency thay đổi
    return _loadAttendances();
  }

  Future<List<Attendance>> _loadAttendances() async {
    final result = await ref.read(attendanceRepositoryProvider).getAll();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (data) => data,
    );
  }

  Future<void> checkIn() async {
    state = const AsyncLoading();
    final result = await ref.read(attendanceRepositoryProvider).checkIn();
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (attendance) {
        // Thêm vào list hiện tại (optimistic / after success)
        return state.whenData((list) => [attendance, ...list]);
      },
    );
  }

  Future<void> refresh() async {
    // guard tự wrap try/catch
    state = const AsyncLoading();
    state = await AsyncValue.guard(_loadAttendances);
  }
}
```

---

## 3. State với freezed

### Entity (domain) — không có fromJson

```dart
// lib/features/attendance/domain/entities/attendance.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance.freezed.dart';

@freezed
class Attendance with _$Attendance {
  const factory Attendance({
    required String id,
    required DateTime checkInTime,
    DateTime? checkOutTime,
    required AttendanceStatus status,
    String? note,
  }) = _Attendance;
}

enum AttendanceStatus { present, late, absent, halfDay }
```

### Model (data) — có fromJson/toJson

```dart
// lib/features/attendance/data/models/attendance_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/attendance.dart';

part 'attendance_model.freezed.dart';
part 'attendance_model.g.dart';

@freezed
class AttendanceModel with _$AttendanceModel {
  const factory AttendanceModel({
    required String id,
    @JsonKey(name: 'check_in_time') required DateTime checkInTime,
    @JsonKey(name: 'check_out_time') DateTime? checkOutTime,
    required String status,
    String? note,
  }) = _AttendanceModel;

  factory AttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceModelFromJson(json);
}

extension AttendanceModelMapper on AttendanceModel {
  Attendance toDomain() => Attendance(
        id: id,
        checkInTime: checkInTime,
        checkOutTime: checkOutTime,
        status: AttendanceStatus.values.byName(status),
        note: note,
      );
}
```

### Sealed class cho UI state phức tạp

```dart
@freezed
sealed class AttendanceDetailState with _$AttendanceDetailState {
  const factory AttendanceDetailState.initial() = AttendanceDetailStateInitial;
  const factory AttendanceDetailState.loading() = AttendanceDetailStateLoading;
  const factory AttendanceDetailState.loaded(Attendance attendance) =
      AttendanceDetailStateLoaded;
  const factory AttendanceDetailState.error(String message) =
      AttendanceDetailStateError;
}

// Dùng trong widget:
switch (state) {
  AttendanceDetailStateInitial() => const SizedBox.shrink(),
  AttendanceDetailStateLoading() => const CircularProgressIndicator(),
  AttendanceDetailStateLoaded(:final attendance) => AttendanceCard(attendance),
  AttendanceDetailStateError(:final message) => ErrorView(message: message),
}
```

---

## 4. Repository Pattern

### Abstract (domain)

```dart
// lib/features/attendance/domain/repositories/attendance_repository.dart

import 'package:fpdart/fpdart.dart';
import '../../../core/error/failure.dart';
import '../entities/attendance.dart';

abstract interface class AttendanceRepository {
  Future<Either<Failure, List<Attendance>>> getAll({DateTime? date});
  Future<Either<Failure, Attendance>> checkIn();
  Future<Either<Failure, Attendance>> checkOut(String attendanceId);
  Future<Either<Failure, Unit>> delete(String id);
}
```

### Implementation (data)

```dart
// lib/features/attendance/data/repositories/attendance_repository_impl.dart

import 'package:fpdart/fpdart.dart';
import '../../../core/error/app_exception.dart';
import '../../../core/error/failure.dart';
import '../../domain/entities/attendance.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../datasources/attendance_remote_datasource.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  const AttendanceRepositoryImpl(this._dataSource);

  final AttendanceRemoteDataSource _dataSource;

  @override
  Future<Either<Failure, List<Attendance>>> getAll({DateTime? date}) async {
    try {
      final models = await _dataSource.getAll(date: date);
      return right(models.map((m) => m.toDomain()).toList());
    } on AppException catch (e) {
      return left(e.toFailure());
    }
  }

  @override
  Future<Either<Failure, Attendance>> checkIn() async {
    try {
      final model = await _dataSource.checkIn();
      return right(model.toDomain());
    } on AppException catch (e) {
      return left(e.toFailure());
    }
  }

  // ...
}
```

---

## 5. DataSource với dio

```dart
// lib/features/attendance/data/datasources/attendance_remote_datasource.dart

import 'package:dio/dio.dart';
import '../models/attendance_model.dart';

abstract interface class AttendanceRemoteDataSource {
  Future<List<AttendanceModel>> getAll({DateTime? date});
  Future<AttendanceModel> checkIn();
  Future<AttendanceModel> checkOut(String attendanceId);
}

class AttendanceRemoteDataSourceImpl implements AttendanceRemoteDataSource {
  const AttendanceRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<AttendanceModel>> getAll({DateTime? date}) async {
    final response = await _dio.get(
      '/attendances',
      queryParameters: date != null
          ? {'date': date.toIso8601String().split('T').first}
          : null,
    );
    return (response.data as List)
        .map((e) => AttendanceModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<AttendanceModel> checkIn() async {
    final response = await _dio.post('/attendances/check-in');
    return AttendanceModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<AttendanceModel> checkOut(String attendanceId) async {
    final response = await _dio.post('/attendances/$attendanceId/check-out');
    return AttendanceModel.fromJson(response.data as Map<String, dynamic>);
  }
}
```

---

## 6. Error Types

```dart
// lib/core/error/failure.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const factory Failure.network({required String message}) = NetworkFailure;
  const factory Failure.unauthorized({required String message}) = UnauthorizedFailure;
  const factory Failure.notFound({required String message}) = NotFoundFailure;
  const factory Failure.server({required String message, int? statusCode}) = ServerFailure;
  const factory Failure.unknown({required String message}) = UnknownFailure;
}

// lib/core/error/app_exception.dart

sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;
  Failure toFailure();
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
```

---

## 7. State Decision Tree

```
Cần manage state gì?
│
├── Server data (API) + loading/error
│   └── AsyncNotifier<T> với @riverpod codegen
│
├── Nhiều field đồng bộ (form, filter)
│   └── Notifier<MyState> với freezed state
│
├── 1 giá trị đơn giản, read-write
│   └── StateProvider (hoặc Notifier nếu cần logic)
│
├── Computed từ provider khác, read-only
│   └── Provider (@riverpod function)
│
└── UI-local: animation frame, focus, scroll offset
    └── StatefulWidget.setState (OK cho UI state thuần)
```

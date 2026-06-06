# Testing — nhatky-cong

Coverage target: **70%** (unit + widget tests)

---

## 1. Cấu trúc thư mục test

```
test/
├── core/
│   ├── network/
│   │   └── error_mapper_test.dart
│   └── error/
│       └── failure_test.dart
├── features/
│   ├── attendance/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── attendance_model_test.dart
│   │   │   └── repositories/
│   │   │       └── attendance_repository_impl_test.dart
│   │   ├── domain/
│   │   │   └── usecases/
│   │   │       └── get_attendances_usecase_test.dart  (nếu có usecase)
│   │   └── presentation/
│   │       ├── controllers/
│   │       │   └── attendance_controller_test.dart
│   │       └── screens/
│   │           └── attendance_screen_test.dart
│   └── appointment/
│       └── ...
└── shared/
    └── widgets/
        ├── app_button_test.dart
        └── error_view_test.dart
```

---

## 2. Unit Test: Repository Impl (mock DataSource)

```dart
// test/features/attendance/data/repositories/attendance_repository_impl_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'package:nhatky_cong/features/attendance/data/datasources/attendance_remote_datasource.dart';
import 'package:nhatky_cong/features/attendance/data/models/attendance_model.dart';
import 'package:nhatky_cong/features/attendance/data/repositories/attendance_repository_impl.dart';
import 'package:nhatky_cong/features/attendance/domain/entities/attendance.dart';

class MockAttendanceRemoteDataSource extends Mock
    implements AttendanceRemoteDataSource {}

void main() {
  late MockAttendanceRemoteDataSource mockDataSource;
  late AttendanceRepositoryImpl repository;

  setUp(() {
    mockDataSource = MockAttendanceRemoteDataSource();
    repository = AttendanceRepositoryImpl(mockDataSource);
  });

  group('getAll', () {
    final tModels = [
      const AttendanceModel(
        id: '1',
        checkInTime: DateTime(2024, 1, 15, 9, 0),
        status: 'present',
      ),
    ];
    final tEntities = [
      const Attendance(
        id: '1',
        checkInTime: DateTime(2024, 1, 15, 9, 0),
        status: AttendanceStatus.present,
      ),
    ];

    test('returns list of Attendance on success', () async {
      when(() => mockDataSource.getAll()).thenAnswer((_) async => tModels);

      final result = await repository.getAll();

      expect(result, isA<Right<dynamic, List<Attendance>>>());
      expect(result.getOrElse((_) => []), equals(tEntities));
      verify(() => mockDataSource.getAll()).called(1);
    });

    test('returns NetworkFailure on NetworkException', () async {
      when(() => mockDataSource.getAll())
          .thenThrow(const NetworkException('No connection'));

      final result = await repository.getAll();

      expect(result, isA<Left<dynamic, dynamic>>());
      result.fold(
        (failure) => expect(failure, isA<NetworkFailure>()),
        (_) => fail('Should be failure'),
      );
    });
  });
}
```

---

## 3. Unit Test: Riverpod Controller

```dart
// test/features/attendance/presentation/controllers/attendance_controller_test.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'package:nhatky_cong/features/attendance/domain/entities/attendance.dart';
import 'package:nhatky_cong/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:nhatky_cong/features/attendance/presentation/controllers/attendance_controller.dart';

class MockAttendanceRepository extends Mock implements AttendanceRepository {}

void main() {
  late MockAttendanceRepository mockRepo;

  setUp(() {
    mockRepo = MockAttendanceRepository();
  });

  ProviderContainer makeContainer() => ProviderContainer(
        overrides: [
          attendanceRepositoryProvider.overrideWithValue(mockRepo),
        ],
      );

  group('AttendanceController', () {
    test('initial state is loading then data', () async {
      when(() => mockRepo.getAll()).thenAnswer(
        (_) async => right([
          const Attendance(
            id: '1',
            checkInTime: DateTime(2024, 1, 15, 9, 0),
            status: AttendanceStatus.present,
          ),
        ]),
      );

      final container = makeContainer();
      addTearDown(container.dispose);

      // Lần đầu là loading
      expect(
        container.read(attendanceControllerProvider),
        isA<AsyncLoading<List<Attendance>>>(),
      );

      // Sau khi resolve
      final result = await container.read(attendanceControllerProvider.future);
      expect(result, hasLength(1));
    });

    test('refresh() re-fetches data', () async {
      when(() => mockRepo.getAll()).thenAnswer(
        (_) async => right(<Attendance>[]),
      );

      final container = makeContainer();
      addTearDown(container.dispose);

      await container.read(attendanceControllerProvider.future);
      await container.read(attendanceControllerProvider.notifier).refresh();

      verify(() => mockRepo.getAll()).called(2);
    });

    test('build() returns error when repository fails', () async {
      when(() => mockRepo.getAll()).thenAnswer(
        (_) async => left(const Failure.network(message: 'No connection')),
      );

      final container = makeContainer();
      addTearDown(container.dispose);

      await expectLater(
        container.read(attendanceControllerProvider.future),
        throwsA(anything),
      );

      expect(
        container.read(attendanceControllerProvider),
        isA<AsyncError<List<Attendance>>>(),
      );
    });
  });
}
```

---

## 4. Widget Test với ProviderScope override

```dart
// test/features/attendance/presentation/screens/attendance_screen_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

import 'package:nhatky_cong/features/attendance/domain/entities/attendance.dart';
import 'package:nhatky_cong/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:nhatky_cong/features/attendance/presentation/screens/attendance_screen.dart';

class MockAttendanceRepository extends Mock implements AttendanceRepository {}

Widget buildTestWidget({required List<Override> overrides}) {
  return ProviderScope(
    overrides: overrides,
    child: const MaterialApp(home: AttendanceScreen()),
  );
}

void main() {
  late MockAttendanceRepository mockRepo;

  setUp(() {
    mockRepo = MockAttendanceRepository();
  });

  testWidgets('shows loading initially', (tester) async {
    when(() => mockRepo.getAll()).thenAnswer(
      (_) async {
        await Future<void>.delayed(const Duration(seconds: 1));
        return right(<Attendance>[]);
      },
    );

    await tester.pumpWidget(
      buildTestWidget(overrides: [
        attendanceRepositoryProvider.overrideWithValue(mockRepo),
      ]),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows empty view when no attendance', (tester) async {
    when(() => mockRepo.getAll()).thenAnswer(
      (_) async => right(<Attendance>[]),
    );

    await tester.pumpWidget(
      buildTestWidget(overrides: [
        attendanceRepositoryProvider.overrideWithValue(mockRepo),
      ]),
    );

    await tester.pumpAndSettle();
    expect(find.text('Chưa có dữ liệu chấm công'), findsOneWidget);
  });

  testWidgets('shows attendance list when data loaded', (tester) async {
    when(() => mockRepo.getAll()).thenAnswer(
      (_) async => right([
        const Attendance(
          id: '1',
          checkInTime: DateTime(2024, 1, 15, 9, 0),
          status: AttendanceStatus.present,
        ),
      ]),
    );

    await tester.pumpWidget(
      buildTestWidget(overrides: [
        attendanceRepositoryProvider.overrideWithValue(mockRepo),
      ]),
    );

    await tester.pumpAndSettle();
    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets('shows error view on failure', (tester) async {
    when(() => mockRepo.getAll()).thenAnswer(
      (_) async => left(const Failure.network(message: 'Lỗi kết nối')),
    );

    await tester.pumpWidget(
      buildTestWidget(overrides: [
        attendanceRepositoryProvider.overrideWithValue(mockRepo),
      ]),
    );

    await tester.pumpAndSettle();
    expect(find.textContaining('Lỗi'), findsWidgets);
  });
}
```

---

## 5. Unit Test: Model fromJson/toJson

```dart
// test/features/attendance/data/models/attendance_model_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:nhatky_cong/features/attendance/data/models/attendance_model.dart';

void main() {
  group('AttendanceModel', () {
    final tJson = {
      'id': '1',
      'check_in_time': '2024-01-15T09:00:00.000Z',
      'check_out_time': '2024-01-15T18:00:00.000Z',
      'status': 'present',
      'note': null,
    };

    test('fromJson creates model correctly', () {
      final model = AttendanceModel.fromJson(tJson);
      expect(model.id, '1');
      expect(model.status, 'present');
      expect(model.checkInTime, DateTime.parse('2024-01-15T09:00:00.000Z'));
    });

    test('toJson serializes correctly', () {
      const model = AttendanceModel(
        id: '1',
        checkInTime: DateTime(2024, 1, 15, 9),
        status: 'present',
      );
      final json = model.toJson();
      expect(json['id'], '1');
      expect(json['status'], 'present');
    });

    test('toDomain maps to entity correctly', () {
      final model = AttendanceModel.fromJson(tJson);
      final entity = model.toDomain();
      expect(entity.id, model.id);
      expect(entity.status, AttendanceStatus.present);
    });
  });
}
```

---

## 6. Chạy test với coverage

```bash
# Chạy tất cả test
flutter test

# Với coverage report
flutter test --coverage

# Xem report (cần lcov)
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html

# Chạy 1 test file
flutter test test/features/attendance/

# Chạy với verbose output
flutter test --reporter expanded
```

---

## 7. Mocktail Cheatsheet

```dart
// Setup mock
class MockAttendanceRepository extends Mock implements AttendanceRepository {}

// Stub method
when(() => mockRepo.getAll()).thenAnswer((_) async => right([]));
when(() => mockRepo.getById(any())).thenAnswer((_) async => right(tEntity));
when(() => mockRepo.getById('123')).thenAnswer((_) async => right(tEntity));

// Stub với exception
when(() => mockRepo.checkIn()).thenThrow(const NetworkException('error'));

// Verify call
verify(() => mockRepo.getAll()).called(1);
verify(() => mockRepo.getById('123')).called(1);
verifyNever(() => mockRepo.delete(any()));

// Capture arguments
final captured = verify(() => mockRepo.save(captureAny())).captured;
expect(captured.first, isA<Attendance>());
```

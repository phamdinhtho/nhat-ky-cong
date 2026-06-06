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
Can manage state gi?
│
├── Server data (API) + loading/error
│   └── AsyncNotifier<T> voi @riverpod codegen
│
├── Nhieu field dong bo (form, filter)
│   └── Notifier<MyState> voi freezed state
│
├── 1 gia tri don gian, read-write
│   └── StateProvider (hoac Notifier neu can logic)
│
├── Computed tu provider khac, read-only
│   └── Provider (@riverpod function)
│
└── UI-local: animation frame, focus, scroll offset
    └── StatefulWidget.setState (OK cho UI state thuan)
```

---

## 8. Design System — Tokens & Usage

### 8.1 Colors

```dart
// DUNG — lay tu AppColors hoac colorScheme
final cs = Theme.of(context).colorScheme;

// Brand primary (Indigo-600 light / Indigo-400 dark)
cs.primary

// Amber accent — danh rieng cho lunar calendar UI
AppColors.lunarGold          // text, icon mau am lich
AppColors.secondary          // light mode
AppColors.secondaryLight     // dark mode (tu dong qua theme)

// Semantic
AppColors.success  // check-in thanh cong, trang thai "present"
AppColors.warning  // di tre, canh bao
AppColors.error    // loi, vang mat

// Attendance status
AppColors.present   AppColors.late   AppColors.absent   AppColors.halfDay

// Surfaces — luon lay tu colorScheme, khong dung AppColors truc tiep
cs.surface                   // card background
cs.surfaceContainerLow       // input background
cs.surfaceContainerHigh      // modal / overlay
```

**Quy tac mau:**
- Khong hardcode `Color(0xFF...)` trong widget — luon qua `colorScheme` hoac `AppColors`
- Khong dung `AppColors.darkBackground` truc tiep trong widget — de theme xu ly
- `AppColors.*Light` chi dung khi can override cho dark mode trong custom component

### 8.2 Spacing & Radius

```dart
import 'package:nhatky_cong/core/theme/app_spacing.dart';

// Spacing (4dp grid)
SizedBox(height: AppSpacing.sm)         // 8dp
Padding(padding: AppSpacing.pagePadding) // h:16 v:16
Padding(padding: AppSpacing.cardPadding) // h:16 v:16

// Border radius
borderRadius: AppRadius.cardRadius      // 16dp — cards
borderRadius: AppRadius.inputRadius     // 10dp — inputs (dia chi thay the: BorderRadius.circular(AppRadius.input))
borderRadius: AppRadius.chipRadius      // 6dp  — chips / badges
borderRadius: AppRadius.dialogRadius    // 28dp — dialog
borderRadius: AppRadius.bottomSheetRadius // top 28dp

// Shadows (chi dung trong light mode)
decoration: BoxDecoration(
  boxShadow: AppShadow.card,            // card mac dinh
  boxShadow: AppShadow.cardElevated,    // card hover / active
)
// Dark mode: dung tonal elevation thay shadow, AppShadow.none
```

### 8.3 Typography

```dart
// Thong thuong — dung textTheme (Be Vietnam Pro tu dong)
Text('Tieu de', style: context.textTheme.titleMedium)
Text('Mo ta',   style: context.textTheme.bodyMedium)

// Dac biet — chi dung AppTextStyles khi ngoai M3 scale
import 'package:nhatky_cong/core/theme/app_text_styles.dart';

// Dong ho cham cong (tabular figures, letter-spacing am)
Text(timeString, style: AppTextStyles.timerDisplay(isDark: isDark))

// Ngay am lich (amber color, always)
Text(lunarDate, style: AppTextStyles.lunarDate(isDark: isDark))

// So lon tren stat card
Text('8h 30p', style: AppTextStyles.statHero(isDark: isDark))
```

**Quy tac font:**
- Line-height = 1.5 (da set san trong theme — khong override)
- Tabular figures cho so co do rong thay doi (timer, stat numbers)
- Khong dung `TextStyle(fontSize: ...)` truc tiep — qua textTheme hoac AppTextStyles

### 8.4 Navigation — 4 tabs

```dart
// home_screen.dart — NavigationBar M3, KHONG dung BottomNavigationBar
NavigationBar(
  selectedIndex: selectedIndex,
  labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
  destinations: const [
    NavigationDestination(
      icon: Icon(Icons.schedule_outlined),
      selectedIcon: Icon(Icons.schedule_rounded),
      label: 'Cham cong',
    ),
    NavigationDestination(
      icon: Icon(Icons.calendar_today_outlined),
      selectedIcon: Icon(Icons.today_rounded),
      label: 'Lich',
    ),
    NavigationDestination(
      icon: Icon(Icons.bar_chart_outlined),
      selectedIcon: Icon(Icons.bar_chart_rounded),
      label: 'Thong ke',
    ),
    NavigationDestination(
      icon: Icon(Icons.person_outline_rounded),
      selectedIcon: Icon(Icons.person_rounded),
      label: 'Ho so',
    ),
  ],
)
```

**Quy tac navigation:**
- `NavigationBar` (M3) — KHONG dung `BottomNavigationBar` (M2 cu)
- Max 4 tabs — tuan theo MoMo/Zalo VN design guideline
- Label luon hien (`alwaysShow`) — khong dung `onlyShowSelected`
- Icon: outlined khi inactive, rounded/filled khi active

### 8.5 Dark Mode

```dart
// Trong widget — doc tu context
final isDark = Theme.of(context).brightness == Brightness.dark;

// Chon mau theo mode
color: isDark ? AppColors.secondaryLight : AppColors.secondary

// KHONG hard-code dark colors trong widget
// DE theme tu xu ly qua colorScheme
final color = Theme.of(context).colorScheme.primary; // tu dong dung dung mau
```

### 8.6 Animations (flutter_animate + AnimatedSwitcher)

```dart
import 'package:flutter_animate/flutter_animate.dart';

// 1. Entrance — fade + slide up
Widget().animate().fadeIn(duration: 250.ms).slideY(begin: 0.04, end: 0)

// 2. Stagger sections trong Column (increment 80ms)
HeroCard().animate().fadeIn(duration: 300.ms).slideY(begin: 0.04, end: 0),
Button().animate(delay: 80.ms).fadeIn(duration: 260.ms).slideY(begin: 0.04, end: 0),
Stats().animate(delay: 160.ms).fadeIn(duration: 260.ms).slideY(begin: 0.04, end: 0),

// 3. Stagger list — cap delay tai 12 item tranh qua cham
itemBuilder: (_, i) => ItemCard(...)
    .animate(delay: (40 * i.clamp(0, 12)).ms)
    .fadeIn(duration: 220.ms)
    .slideY(begin: 0.05, end: 0, curve: Curves.easeOut)

// 4. State transition — AnimatedSwitcher + ValueKey
AnimatedSwitcher(
  duration: const Duration(milliseconds: 380),
  transitionBuilder: (child, animation) => FadeTransition(
    opacity: animation,
    child: ScaleTransition(
      scale: Tween<double>(begin: 0.94, end: 1.0).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOut),
      ),
      child: child,
    ),
  ),
  child: HeroWidget(key: ValueKey(boolState), ...),
)

// 5. One-shot success animation — didUpdateWidget + AnimationController
// (dung cho CheckInButton pulse ring — khong dung flutter_animate vi can didUpdateWidget)
@override
void didUpdateWidget(MyWidget old) {
  super.didUpdateWidget(old);
  if (!old.isSuccess && widget.isSuccess) {
    _animCtrl.forward(); // phat 1 lan khi chuyen false -> true
  }
}
```

**Thoi gian chuan:**

| Hang | ms | Dung cho |
|---|---|---|
| Fast | 150 | Button tap feedback |
| Normal | 250 | Widget entrance/exit |
| State | 380 | AnimatedSwitcher state transition |
| Slow | 600 | Success pulse ring, celebrate |

# Architecture — nhatky-cong

## 1. Clean Architecture 4 Layer

```
┌─────────────────────────────────────────────────────┐
│                  PRESENTATION                        │
│  Screens · Widgets · Controllers (Riverpod Notifier) │
│  Chỉ biết: domain entities + repository abstract     │
└────────────────────┬────────────────────────────────┘
                     │ depends on
┌────────────────────▼────────────────────────────────┐
│                    DOMAIN                            │
│  Entities (freezed) · Repository interfaces          │
│  UseCases (optional) · Failures                     │
│  Không phụ thuộc bất kỳ framework nào               │
└────────────────────▲────────────────────────────────┘
                     │ implements
┌────────────────────┴────────────────────────────────┐
│                     DATA                             │
│  Models (freezed+json) · Repository impl             │
│  Remote DataSources (dio) · Local DataSources        │
└────────────────────┬────────────────────────────────┘
                     │ calls
┌────────────────────▼────────────────────────────────┐
│              EXTERNAL (Infrastructure)               │
│  REST API · flutter_secure_storage · SharedPrefs     │
└─────────────────────────────────────────────────────┘
```

**Quy tắc dependency:**
- Presentation → Domain (chỉ abstract interface)
- Data → Domain (implements interface)
- Domain không phụ thuộc Data hay Presentation
- Presentation không bao giờ import Data trực tiếp

---

## 2. Cấu trúc thư mục

```
lib/
├── core/
│   ├── network/
│   │   ├── dio_client.dart          # DioClient với interceptors
│   │   └── interceptors/
│   │       ├── auth_interceptor.dart
│   │       ├── logging_interceptor.dart
│   │       └── retry_interceptor.dart
│   ├── error/
│   │   ├── failure.dart             # sealed class Failure
│   │   └── app_exception.dart       # AppException hierarchy
│   ├── router/
│   │   └── app_router.dart          # GoRouter config
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   └── app_text_styles.dart
│   └── utils/
│       ├── date_utils.dart
│       └── validators.dart
│
├── shared/
│   ├── widgets/
│   │   ├── app_button.dart
│   │   ├── app_text_field.dart
│   │   ├── app_dialog.dart
│   │   ├── loading_view.dart
│   │   ├── error_view.dart
│   │   └── empty_view.dart
│   └── extensions/
│       ├── context_extensions.dart
│       ├── string_extensions.dart
│       └── datetime_extensions.dart
│
├── features/
│   ├── attendance/                  # Chấm công
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   ├── widgets/
│   │   │   └── controllers/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   ├── datasources/
│   │   │   └── repositories/
│   │   └── attendance.dart
│   │
│   ├── appointment/                 # Lịch hẹn
│   │   └── ... (cấu trúc tương tự)
│   │
│   ├── reminder/                    # Nhắc việc
│   │   └── ... (cấu trúc tương tự)
│   │
│   └── auth/                        # Xác thực
│       └── ... (cấu trúc tương tự)
│
└── main.dart                        # ProviderScope + app bootstrap
```

---

## 3. Data Flow

```
User taps "Chấm công"
        │
        ▼
AttendanceScreen.onPressed()
        │  ref.read(attendanceControllerProvider.notifier).checkIn()
        ▼
AttendanceController (AsyncNotifier)
        │  ref.read(attendanceRepositoryProvider).checkIn(...)
        ▼
AttendanceRepository (abstract interface — domain)
        │  (implements)
        ▼
AttendanceRepositoryImpl (data)
        │  _dataSource.checkIn(...)
        ▼
AttendanceRemoteDataSourceImpl
        │  _dio.post('/attendance/check-in', data: {...})
        ▼
DioClient → AuthInterceptor (attach JWT) → REST API
        │
        ▼  Response
AttendanceModel.fromJson() → toDomain() → AttendanceEntity
        │
        ▼  Either<Failure, AttendanceEntity>
AttendanceController.state = AsyncData(entity)
        │
        ▼
AttendanceScreen rebuild → hiển thị kết quả
```

---

## 4. Route Tree (go_router)

```
/ (root)
├── /auth
│   ├── /login
│   └── /register
│
├── /home (shell route — bottom nav)
│   ├── /attendance
│   │   └── /attendance/history
│   ├── /appointment
│   │   ├── /appointment/new
│   │   └── /appointment/:id
│   └── /reminder
│       ├── /reminder/new
│       └── /reminder/:id
│
└── /profile
    └── /profile/settings
```

---

## 5. Feature Areas → Folder Mapping

| Feature area | Folder | Mô tả |
|---|---|---|
| Chấm công | `features/attendance/` | Check-in/out, lịch sử, thống kê |
| Lịch hẹn | `features/appointment/` | Tạo, xem, huỷ lịch hẹn |
| Nhắc việc | `features/reminder/` | Task, notification, deadline |
| Xác thực | `features/auth/` | Login, token refresh, logout |
| Cốt lõi | `core/` | Network, router, theme, error |
| Dùng chung | `shared/` | Widgets, extensions |

---

## 6. DI / Provider Organization

Providers được tổ chức theo feature barrel:

```dart
// main.dart
void main() {
  runApp(
    ProviderScope(
      overrides: [
        // Override repository providers với impl thật
        attendanceRepositoryProvider.overrideWith(
          (ref) => AttendanceRepositoryImpl(
            ref.read(attendanceRemoteDataSourceProvider),
          ),
        ),
        // ... các feature khác
      ],
      child: const NhatKyCongApp(),
    ),
  );
}
```

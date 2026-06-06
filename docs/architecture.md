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
│   │   ├── dio_client.dart              # DioClient với interceptors
│   │   ├── error_mapper.dart            # DioException → AppException
│   │   └── interceptors/
│   │       ├── auth_interceptor.dart    # JWT attach + refresh
│   │       └── logging_interceptor.dart
│   ├── error/
│   │   ├── failure.dart                 # sealed class Failure (freezed)
│   │   └── app_exception.dart           # AppException hierarchy
│   ├── router/
│   │   └── app_router.dart              # GoRouter + ShellRoute
│   ├── theme/
│   │   ├── app_colors.dart              # Palette Indigo × Amber + dark surfaces
│   │   ├── app_theme.dart               # light/dark ThemeData (Be Vietnam Pro)
│   │   ├── app_spacing.dart             # Spacing tokens (4dp grid) + AppRadius + AppShadow
│   │   └── app_text_styles.dart         # Custom styles ngoài M3 scale
│   ├── services/
│   │   ├── notification_service.dart
│   │   └── location_service.dart
│   └── utils/
│       ├── date_utils.dart
│       └── lunar_utils.dart
│
├── shared/
│   ├── widgets/
│   │   ├── app_button.dart              # Filled / Outlined / Ghost / Destructive
│   │   ├── app_text_field.dart
│   │   ├── app_dialog.dart
│   │   ├── app_chip.dart                # Filter / choice chip M3
│   │   ├── stat_card.dart               # Hero number + label + trend
│   │   ├── time_entry_card.dart         # Left color bar + project + duration
│   │   ├── lunar_date_badge.dart        # "☽ Mùng 10 tháng 5" amber style
│   │   ├── section_header.dart          # Title + optional "Xem tất cả"
│   │   ├── skeleton_loader.dart         # Shimmer placeholder
│   │   ├── loading_view.dart
│   │   ├── error_view.dart
│   │   └── empty_view.dart
│   └── extensions/
│       ├── context_extensions.dart
│       └── datetime_extensions.dart
│
├── features/
│   ├── home/                            # Dashboard shell + bottom nav
│   │   └── presentation/screens/home_screen.dart
│   ├── attendance/                      # Chấm công (Phase 1 MVP)
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   │   ├── attendance_screen.dart
│   │   │   │   └── attendance_history_screen.dart
│   │   │   ├── widgets/
│   │   │   │   ├── check_in_button.dart
│   │   │   │   └── attendance_summary_card.dart
│   │   │   └── controllers/
│   │   ├── domain/ …
│   │   ├── data/ …
│   │   └── attendance.dart
│   ├── calendar/                        # Lịch âm dương (Phase 1 MVP)
│   │   └── …
│   ├── appointment/                     # Lịch hẹn (Phase 1 MVP)
│   │   └── …
│   ├── auth/                            # Xác thực
│   │   └── …
│   ├── stats/                           # Thống kê (Phase 1)
│   │   └── …
│   ├── leave/                           # Nghỉ phép (Phase 2)
│   │   └── …
│   ├── shift/                           # Ca làm việc (Phase 2)
│   │   └── …
│   ├── timesheet/                       # Timesheet (Phase 3)
│   │   └── …
│   └── audit/                           # Audit log (Phase 3)
│       └── …
│
└── main.dart                            # ProviderScope + app bootstrap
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

> **Navigation shell:** 4 tabs — `NavigationBar` M3, `ShellRoute` giữ state mỗi tab.

```
/ (root → splash)
│
├── /onboarding
├── /account-type
│
└── /home  ◀─ ShellRoute (AppShell — 4 tab NavigationBar)
    │
    ├── Tab 0  /attendance          # Chấm công
    │          /attendance/history
    │
    ├── Tab 1  /calendar            # Lịch âm dương
    │          /appointment/new     # FAB trong Calendar tab
    │          /appointment/:id
    │
    ├── Tab 2  /stats               # Thống kê
    │          /leave               # từ stats hoặc profile
    │          /shift
    │          /timesheet
    │
    └── Tab 3  /profile             # Hồ sơ & Cài đặt
               /profile/settings
               /audit-log
```

**Nguyên tắc navigation:**
- Tab 1 (Lịch) bao gồm cả Lịch hẹn — dùng FAB hoặc sub-tab, không tạo tab riêng
- Tab 2 (Thống kê) = hub truy cập báo cáo, nghỉ phép, ca làm
- Không dùng drawer / hamburger menu cho primary navigation
- `push` cho detail screens; `go` cho tab switching

---

## 5. Feature Areas → Folder Mapping

| Feature area | Folder | Phase | Nav tab |
|---|---|---|---|
| Chấm công | `features/attendance/` | MVP | Tab 0 |
| Lich am duong | `features/calendar/` | MVP | Tab 1 |
| Lich hen | `features/appointment/` | MVP | Tab 1 (trong Calendar) |
| Thong ke | `features/stats/` | MVP | Tab 2 |
| Ho so / Settings | `features/auth/` + `features/settings/` | MVP | Tab 3 |
| Nghi phep | `features/leave/` | Phase 2 | Tab 2 |
| Ca lam viec | `features/shift/` | Phase 2 | Tab 2 |
| Timesheet | `features/timesheet/` | Phase 3 | Tab 2 |
| Audit log | `features/audit/` | Phase 3 | Tab 3 |
| Core | `core/` | — | — |
| Shared | `shared/` | — | — |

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

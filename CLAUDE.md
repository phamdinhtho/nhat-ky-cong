# CLAUDE.md — nhatky-cong

> Chấm công, lịch hẹn & nhắc việc
> Flutter + Riverpod + Feature-first Clean Architecture + dio + freezed

---

## Tech Stack

| Layer | Package | Version |
|---|---|---|
| SDK | Flutter | 3.x.x |
| Language | Dart | 3.x.x |
| State / DI | flutter_riverpod + riverpod_annotation + riverpod_generator | ^2.x |
| Navigation | go_router | ^14.x |
| HTTP | dio | ^5.x |
| Serialization | freezed + json_serializable | ^2.x / ^6.x |
| Local storage | flutter_secure_storage + shared_preferences | ^9.x / ^2.x |
| Functional | fpdart | ^1.x |
| Testing | flutter_test + mocktail | ^0.x |

Target platforms: **iOS · Android · Web**

---

## CLI Commands

```bash
# Dev
flutter run                                         # chạy debug default device
flutter run --flavor dev -t lib/main_dev.dart       # chạy flavor dev
flutter run --flavor prod -t lib/main_prod.dart     # chạy flavor prod

# Build
flutter build apk --flavor prod -t lib/main_prod.dart
flutter build ipa --flavor prod -t lib/main_prod.dart
flutter build web --release

# Test
flutter test                                        # toàn bộ unit + widget test
flutter test --coverage                             # sinh coverage report
flutter test integration_test/                      # integration tests

# Code quality
dart analyze                                        # static analysis
dart format .                                       # format toàn bộ

# Code generation (PHẢI chạy sau khi thêm/sửa freezed/riverpod/injectable)
dart run build_runner build --delete-conflicting-outputs
dart run build_runner watch -d                      # watch mode trong dev
```

---

## Architecture

Feature-first + Clean Architecture 4 layer. Chi tiết: @docs/architecture.md

```
lib/
├── core/              # network, router, theme, error, utils (dùng chung toàn app)
├── shared/            # widgets & extensions dùng nhiều feature
├── features/
│   └── <feature>/
│       ├── presentation/   # screens, widgets, controllers (Notifier)
│       ├── domain/         # entities (freezed), abstract repos, usecases
│       ├── data/           # models (freezed+json), repo impl, datasources (dio)
│       └── <feature>.dart  # barrel export
└── main.dart
```

---

## Rules bắt buộc

1. **No direct API call in widget/controller** — chỉ qua repository abstract (domain) → impl (data).
2. **const constructor** — widget phải dùng `const` khi có thể.
3. **No setState cho business state** — dùng Riverpod `Notifier` / `AsyncNotifier`.
4. **freezed cho mọi entity & model** — không viết model bằng tay.
5. **Mounted check** — `if (!context.mounted) return;` sau mọi async gap có dùng `context`.
6. **Dispose** — mọi `TextEditingController` / `StreamSubscription` / `AnimationController`.
7. **No dynamic** — ưu tiên kiểu rõ ràng; không để `// ignore` lint trừ khi ghi chú lý do.
8. **Error handling nhất quán** — Repository trả về `Either<Failure, T>` (fpdart); không mixed.
9. **No generated file edit** — không sửa `.g.dart` / `.freezed.dart` bằng tay.
10. **ref.watch trong build** — `ref.read` chỉ trong callbacks/methods, không trong `build()`.

---

## Docs

| File | Nội dung |
|---|---|
| @docs/architecture.md | Sơ đồ layer, data flow, route tree, feature map |
| @docs/conventions.md | Naming, patterns, code examples Dart thật |
| @docs/widgets.md | Shared widget inventory, rules |
| @docs/state.md | Server state vs UI state, autoDispose, provider dep |
| @docs/api-integration.md | dio setup, interceptors, error mapping, freezed model |
| @docs/testing.md | Unit/widget/integration test patterns |
| @docs/adr/ | Architecture Decision Records |
| @docs/features.md | Danh sách ~110 tính năng phân loại theo nhóm & đối tượng |
| @docs/roadmap.md | Lộ trình 3 Phase, USP, mục tiêu ra mắt |

---

## Commands

| Slash command | Tác dụng |
|---|---|
| `/new-feature` | Scaffold 4-layer Clean cho 1 feature |
| `/new-widget` | Tạo widget + test |
| `/new-controller` | Tạo Riverpod controller |
| `/review` | Checklist review code |

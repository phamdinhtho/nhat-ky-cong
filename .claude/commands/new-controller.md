# /new-controller — Tạo Riverpod Controller

Tạo Riverpod controller `$ARGUMENTS` theo đúng pattern của project.

---

## Decision tree: chọn loại provider

```
Có async operation (API call, DB) không?
├── CÓ → AsyncNotifier<T>
│         (state = AsyncValue<T>, có loading/error tự động)
└── KHÔNG → State có phức tạp / nhiều method không?
            ├── CÓ  → Notifier<T>
            └── KHÔNG → State chỉ là 1 giá trị đơn giản?
                        ├── CÓ (read-write) → dùng StateProvider (nếu đủ đơn giản)
                        └── CÓ (read-only)  → dùng Provider hoặc riverpod_annotation @riverpod fn
```

**Lưu ý:**
- `AsyncNotifier` / `Notifier` cần `riverpod_annotation` + `build_runner`
- `StateProvider` / `Provider` dùng trực tiếp, không cần codegen
- Không bao giờ để business state trong `StatefulWidget.setState`

---

## Template: AsyncNotifier (data fetching, API)

```dart
// lib/features/<feature>/presentation/controllers/<feature>_controller.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:fpdart/fpdart.dart';

import '../../domain/entities/<entity>.dart';
import '../../domain/repositories/<feature>_repository.dart';

part '<feature>_controller.g.dart';

// State model dùng freezed khi có nhiều trạng thái
// (optional — đơn giản thì dùng thẳng entity type)

@riverpod
class <Feature>Controller extends _$<Feature>Controller {
  // build() chạy lần đầu (init + rebuild khi dependency thay đổi)
  @override
  Future<List<<Entity>>> build() async {
    return _fetch();
  }

  Future<List<<Entity>>> _fetch() async {
    final result = await ref.read(<feature>RepositoryProvider).getAll();
    return result.fold(
      (failure) => throw Exception(failure.message),
      (data) => data,
    );
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetch);
  }

  Future<void> delete(String id) async {
    final previous = state;
    // Optimistic update
    state = state.whenData(
      (items) => items.where((item) => item.id != id).toList(),
    );

    final result = await ref.read(<feature>RepositoryProvider).delete(id);
    result.fold(
      (failure) {
        state = previous; // rollback
        // TODO: hiển thị lỗi qua snackbar provider
      },
      (_) {}, // đã update optimistic rồi
    );
  }
}
```

---

## Template: Notifier (state đồng bộ, form state, UI state phức tạp)

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part '<feature>_form_state.freezed.dart';
part '<feature>_form_controller.g.dart';

// State model với freezed
@freezed
class <Feature>FormState with _$<Feature>FormState {
  const factory <Feature>FormState({
    @Default('') String title,
    @Default('') String description,
    @Default(false) bool isSubmitting,
    String? errorMessage,
  }) = _<Feature>FormState;
}

@riverpod
class <Feature>FormController extends _$<Feature>FormController {
  @override
  <Feature>FormState build() => const <Feature>FormState();

  void setTitle(String value) {
    state = state.copyWith(title: value, errorMessage: null);
  }

  void setDescription(String value) {
    state = state.copyWith(description: value, errorMessage: null);
  }

  Future<void> submit() async {
    if (state.title.isEmpty) {
      state = state.copyWith(errorMessage: 'Tiêu đề không được trống');
      return;
    }

    state = state.copyWith(isSubmitting: true, errorMessage: null);

    final result = await ref.read(<feature>RepositoryProvider).save(
      // tạo entity từ form state
    );

    result.fold(
      (failure) => state = state.copyWith(
        isSubmitting: false,
        errorMessage: failure.message,
      ),
      (_) => state = state.copyWith(isSubmitting: false),
    );
  }
}
```

---

## Template: AsyncNotifier với sealed state (nhiều trạng thái rõ ràng)

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part '<feature>_detail_state.freezed.dart';
part '<feature>_detail_controller.g.dart';

// Sealed class khi state có nhánh rõ ràng
@freezed
sealed class <Feature>DetailState with _$<Feature>DetailState {
  const factory <Feature>DetailState.initial() = <Feature>DetailStateInitial;
  const factory <Feature>DetailState.loading() = <Feature>DetailStateLoading;
  const factory <Feature>DetailState.loaded(<Entity> entity) = <Feature>DetailStateLoaded;
  const factory <Feature>DetailState.error(String message) = <Feature>DetailStateError;
}

@riverpod
class <Feature>DetailController extends _$<Feature>DetailController {
  @override
  <Feature>DetailState build(String id) => const <Feature>DetailState.initial();

  Future<void> load(String id) async {
    state = const <Feature>DetailState.loading();
    final result = await ref.read(<feature>RepositoryProvider).getById(id);
    state = result.fold(
      (failure) => <Feature>DetailState.error(failure.message),
      (entity) => <Feature>DetailState.loaded(entity),
    );
  }
}
```

---

## Dùng trong Widget

```dart
// Trong build() — luôn dùng ref.watch
final state = ref.watch(<feature>ControllerProvider);

// Trong callback — dùng ref.read
ElevatedButton(
  onPressed: () => ref.read(<feature>ControllerProvider.notifier).refresh(),
  child: const Text('Tải lại'),
);

// AsyncValue.when — xử lý đủ 3 trạng thái
state.when(
  loading: () => const CircularProgressIndicator(),
  error: (e, _) => Text('Lỗi: $e'),
  data: (items) => ListView.builder(...),
);
```

---

## Checklist

- [ ] Chạy `dart run build_runner build --delete-conflicting-outputs` sau khi tạo
- [ ] State model dùng freezed (không viết tay)
- [ ] `build()` là init state, không phải "fetch"
- [ ] `ref.watch` chỉ trong `build()`, `ref.read` trong methods
- [ ] AsyncNotifier dùng `AsyncValue.guard` để tránh quên try/catch
- [ ] Viết test: `test/features/<feature>/controllers/<feature>_controller_test.dart`

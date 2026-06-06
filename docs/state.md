# State Management — nhatky-cong

## 1. Phân tách Server State vs UI/Client State

### Server State (async, from API)
- Dữ liệu từ backend: danh sách chấm công, lịch hẹn, nhắc việc
- Dùng: **AsyncNotifier<T>** + `@riverpod` codegen
- State type: `AsyncValue<T>` (loading / error / data)
- Source of truth: remote API (không cache local trừ khi offline required)

```dart
@riverpod
class AttendanceController extends _$AttendanceController {
  @override
  Future<List<Attendance>> build() async {
    // auto loading khi build
    final result = await ref.read(attendanceRepositoryProvider).getAll();
    return result.fold((f) => throw f, (d) => d);
  }
}
```

### UI/Client State (synchronous, local)
- Form values, tab index, filter selection, dialog open/close
- Dùng: **Notifier<T>** với freezed state (nếu phức tạp) hoặc **StateProvider** (nếu đơn giản)
- Không persist (sống trong session)

```dart
// Đơn giản — StateProvider
final selectedTabProvider = StateProvider<int>((ref) => 0);

// Phức tạp — Notifier với freezed
@riverpod
class FilterController extends _$FilterController {
  @override
  FilterState build() => const FilterState();

  void setDateRange(DateTimeRange range) =>
      state = state.copyWith(dateRange: range);

  void clearFilter() => state = const FilterState();
}
```

---

## 2. Provider Naming Convention

| Pattern | Ví dụ |
|---|---|
| Data provider (repository) | `attendanceRepositoryProvider` |
| Async list/detail | `attendanceControllerProvider` |
| Form controller | `attendanceFormControllerProvider` |
| UI state | `selectedTabProvider`, `filterControllerProvider` |
| Computed/derived | `filteredAttendancesProvider` |
| Singleton service | `dioClientProvider`, `appRouterProvider` |

---

## 3. autoDispose vs keepAlive

### Dùng `@riverpod` (autoDispose mặc định)
Khi provider scoped theo màn hình — sẽ bị dispose khi không còn widget nào watch:

```dart
@riverpod // = @Riverpod(keepAlive: false) — autoDispose
class AttendanceController extends _$AttendanceController { ... }
```

Phù hợp: list screen, detail screen, form — data không cần giữ khi rời màn hình.

### Dùng `@Riverpod(keepAlive: true)`
Khi cần giữ state trong toàn bộ app lifecycle:

```dart
@Riverpod(keepAlive: true)
class AuthController extends _$AuthController { ... }

@Riverpod(keepAlive: true)
AppRouter appRouter(AppRouterRef ref) => AppRouter();
```

Phù hợp: auth state, global config, router, theme.

**Lưu ý:** `keepAlive: true` dùng bộ nhớ suốt vòng đời app — không lạm dụng.

---

## 4. Provider Dependency (ref.watch giữa providers)

```dart
// Provider A phụ thuộc vào Provider B
@riverpod
class FilteredAttendanceController extends _$FilteredAttendanceController {
  @override
  Future<List<Attendance>> build() async {
    // watch filter state — rebuild khi filter thay đổi
    final filter = ref.watch(filterControllerProvider);
    final allResult = await ref.read(attendanceRepositoryProvider)
        .getAll(date: filter.dateRange?.start);
    return allResult.fold(
      (f) => throw f,
      (list) => list.where((a) => _matchesFilter(a, filter)).toList(),
    );
  }
}
```

**Quy tắc:**
- `ref.watch` trong `build()` → rebuild khi dependency thay đổi
- `ref.read` trong methods → snapshot tại thời điểm gọi, không subscribe
- Không `ref.watch` trong async methods (dùng `ref.read` hoặc `ref.listen`)

```dart
// ĐÚNG
@override
Future<List<Attendance>> build() async {
  final filter = ref.watch(filterControllerProvider); // watch trong build
  ...
}

// SAI
Future<void> doSomething() async {
  final filter = ref.watch(filterControllerProvider); // watch ngoài build — không hợp lệ
}
```

---

## 5. ref.listen — Side effects khi state thay đổi

```dart
// Trong ConsumerWidget.build():
ref.listen<AsyncValue<List<Attendance>>>(
  attendanceControllerProvider,
  (previous, next) {
    next.whenOrNull(
      error: (error, _) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.toString())),
        );
      },
    );
  },
);
```

---

## 6. Persist Rules

| State | Storage | Khi nào |
|---|---|---|
| Auth token (JWT) | `flutter_secure_storage` | Luôn — sensitive |
| User profile | `shared_preferences` | Sau login thành công |
| App settings (theme, language) | `shared_preferences` | Khi user thay đổi |
| Attendance list | Không persist | Luôn fetch từ API |
| Draft form (chưa submit) | Không persist (mặc định) | Optional nếu UX cần |

```dart
// Đọc token khi app start
@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  Future<AuthState> build() async {
    final storage = ref.read(secureStorageProvider);
    final token = await storage.read(key: 'access_token');
    if (token == null) return const AuthState.unauthenticated();
    return AuthState.authenticated(token: token);
  }

  Future<void> logout() async {
    await ref.read(secureStorageProvider).delete(key: 'access_token');
    state = const AsyncData(AuthState.unauthenticated());
  }
}
```

---

## 7. AsyncValue — Pattern đầy đủ

```dart
// Trong widget:
final state = ref.watch(attendanceControllerProvider);

// Xử lý đủ 3 trạng thái
state.when(
  loading: () => const LoadingView(),
  error: (error, _) => ErrorView(
    message: error.toString(),
    onRetry: () => ref.invalidate(attendanceControllerProvider),
  ),
  data: (attendances) => attendances.isEmpty
      ? const EmptyView(message: 'Chưa có dữ liệu chấm công')
      : AttendanceList(attendances: attendances),
);

// Chỉ quan tâm data (giữ UI cũ khi loading)
state.whenData((list) => AttendanceList(attendances: list));

// Skip loading indicator (dùng khi refresh in background)
if (state.isLoading) const LinearProgressIndicator(),
state.valueOrNull?.let((list) => AttendanceList(attendances: list)),
```

# /review — Code Review Checklist

Review code diff / file `$ARGUMENTS` theo checklist dưới đây.
Báo cáo từng mục: ✅ OK / ⚠️ Cảnh báo / ❌ Lỗi + dòng code + gợi ý sửa.

---

## 1. Dart & Null Safety

- [ ] Không dùng `!` ép kiểu trừ khi đã kiểm tra null chắc chắn (ghi chú lý do nếu dùng)
- [ ] Không dùng `dynamic` — dùng kiểu rõ ràng hoặc generic
- [ ] `as Type` cast có được kiểm tra bằng `is` trước không?
- [ ] Không có `// ignore:` lint trừ khi có comment giải thích lý do

---

## 2. Riverpod

- [ ] `ref.watch` chỉ nằm trong `build()` — không trong methods, callbacks, initState
- [ ] `ref.read` chỉ dùng trong callbacks / methods — không trong `build()`
- [ ] AsyncNotifier: dùng `AsyncValue.guard` hoặc try/catch đầy đủ
- [ ] Provider `.autoDispose` hợp lý: screen-scoped thì autoDispose, global app state thì keepAlive
- [ ] Không leak provider: tránh tạo provider inside build()
- [ ] `ref.invalidate` / `ref.refresh` dùng đúng mục đích
- [ ] `AsyncValue.when` có đủ cả `loading`, `error`, `data` không?

---

## 3. Context & Async Safety

- [ ] Sau mọi `await` có dùng `context` → phải check `if (!context.mounted) return;`
- [ ] Không dùng `BuildContext` trong `async` method của Notifier (không được inject context vào controller)
- [ ] `Navigator.of(context)` / `showDialog` sau await → kiểm tra mounted

Ví dụ đúng:
```dart
Future<void> _submit() async {
  await ref.read(formControllerProvider.notifier).submit();
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(...);
}
```

---

## 4. Dispose & Memory Leak

- [ ] Mọi `TextEditingController` được dispose trong `dispose()`
- [ ] Mọi `AnimationController` được dispose
- [ ] Mọi `StreamSubscription` được cancel trong `dispose()`
- [ ] `FocusNode` được dispose
- [ ] `ScrollController` được dispose

---

## 5. Widget & Performance

- [ ] Widget dùng `const` constructor khi không có dynamic parameter
- [ ] Không có heavy compute (`sort`, `filter`, complex logic) trực tiếp trong `build()`
  → Move sang controller hoặc dùng `select` / computed provider
- [ ] `ListView` dài → dùng `ListView.builder`, không `ListView` với `children: [...]`
- [ ] Ảnh network → dùng `CachedNetworkImage`, không `Image.network` trực tiếp
- [ ] `setState` chỉ cho UI-local state (animation, focus) — không cho business state

---

## 6. Architecture & Layer Rules

- [ ] Widget / Screen không gọi API trực tiếp (không import dio trong presentation)
- [ ] Controller không import datasource / model — chỉ dùng domain repository
- [ ] Repository impl (data layer) không import presentation
- [ ] Entity (domain) không import model (data) — chỉ ngược lại

---

## 7. freezed & Code Generation

- [ ] Không sửa file `.g.dart` / `.freezed.dart` bằng tay
- [ ] Sau thay đổi freezed/riverpod → đã chạy `dart run build_runner build`?
- [ ] `copyWith` được dùng thay vì tạo object mới hoàn toàn
- [ ] `fromJson` / `toJson` qua `json_serializable` — không parse JSON thủ công

---

## 8. Error Handling

- [ ] Repository trả về `Either<Failure, T>` — không throw Exception raw lên UI
- [ ] DioException được catch và map sang AppException trong datasource / interceptor
- [ ] Failure có `message` đủ nghĩa để hiển thị cho user
- [ ] Empty state được xử lý riêng (không để list trống không có UI)

---

## 9. Accessibility

- [ ] `Icon` dùng trong action button có `semanticLabel`
- [ ] `Image` có `semanticLabel` hoặc `excludeFromSemantics: true` nếu decorative
- [ ] Tap target ≥ 48×48 dp (dùng `SizedBox` hoặc `IconButton` với constraints)
- [ ] Text dùng `Theme.of(context).textTheme` — không hardcode `fontSize`
- [ ] Color từ `Theme.of(context).colorScheme` — không hardcode hex

---

## 10. Testing Coverage

- [ ] Controller mới có unit test không?
- [ ] Repository impl mới có unit test không?
- [ ] Widget mới (shared) có widget test không?
- [ ] Các edge case (empty, error, loading) có test không?

---

## Báo cáo format

```
## Review: <tên file / PR>

### ❌ Lỗi bắt buộc sửa
1. `path/to/file.dart:42` — [mô tả] → [gợi ý sửa]

### ⚠️ Cảnh báo nên sửa
1. `path/to/file.dart:88` — [mô tả] → [gợi ý sửa]

### ✅ Tốt
- [điểm làm đúng đáng ghi nhận]

### Tổng: X lỗi, Y cảnh báo
```

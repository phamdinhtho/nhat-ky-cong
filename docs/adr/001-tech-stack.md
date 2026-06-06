# ADR-001: Tech Stack — nhatky-cong

**Ngày:** 2026-06-06
**Trạng thái:** Accepted
**Người quyết định:** Team nhatky-cong

---

## Bối cảnh

Dự án **nhatky-cong** (chấm công, lịch hẹn & nhắc việc) cần một mobile app cross-platform cho iOS và Android, có thể mở rộng ra Web sau này. Team nhỏ (2-4 người), cần ship nhanh nhưng phải maintainable lâu dài. Backend API chưa có, sẽ phát triển song song.

Các vấn đề cần quyết định:
1. Framework cross-platform
2. State management
3. Architecture pattern
4. HTTP client & serialization

---

## 1. Framework: Flutter

### Được chọn: Flutter 3.x + Dart 3.x

**Ưu điểm:**
- Single codebase cho iOS, Android, Web
- Hot reload nhanh, DX tốt
- Performance native-like (compiled, không WebView)
- Dart 3 null-safety mature, records, patterns
- Ecosystem phong phú

**Nhược điểm:**
- App size lớn hơn native (~10MB overhead)
- Một số platform-specific feature cần plugin bridge
- Team cần học Dart nếu chưa biết

**Đã loại bỏ:**
- **React Native**: bridge overhead, "brownfield" issues, JS runtime
- **Native (Swift/Kotlin)**: 2 codebase riêng, team nhỏ không đủ nguồn lực

---

## 2. State Management: Riverpod

### Được chọn: flutter_riverpod + riverpod_annotation + riverpod_generator

**Lý do chọn Riverpod thay vì Bloc:**

| Tiêu chí | Riverpod | Bloc |
|---|---|---|
| Boilerplate | Thấp (codegen) | Cao (Event/State class) |
| Learning curve | Trung bình | Cao |
| Async handling | `AsyncValue` built-in | Cần manual |
| Testability | Tốt (ProviderContainer) | Tốt (BlocTest) |
| Composability | `ref.watch` dễ compose | Khó compose giữa Blocs |
| Code generation | Có (riverpod_generator) | Không (phải viết tay) |

**Ưu điểm:**
- `AsyncNotifier` xử lý loading/error/data tự động
- `ref.watch` tạo reactive dependency graph tự nhiên
- Provider scoping, autoDispose, keepAlive linh hoạt
- `ProviderContainer.overrides` làm test rất clean

**Nhược điểm:**
- Cần build_runner (thêm bước trong workflow)
- Riverpod 2.x có breaking changes lớn — phải pin version
- Ít convention hơn Bloc (team cần tự đặt convention)

**Đã loại bỏ:**
- **Bloc**: quá nhiều boilerplate cho team nhỏ, khó compose
- **GetX**: không type-safe, khó test, anti-pattern
- **Provider (cũ)**: deprecated bởi Riverpod
- **MobX**: reactive nhưng codegen nặng, ít phổ biến trong Flutter

---

## 3. Architecture: Feature-first + Clean Architecture

### Được chọn: Feature-first + Clean 4-layer

**Lý do chọn Feature-first thay vì Layer-first:**

```
Feature-first:              Layer-first:
features/
  attendance/               presentation/
    presentation/             screens/attendance_screen.dart
    domain/               domain/
    data/                   repositories/attendance_repository.dart
  appointment/            data/
    ...                     ...
```

**Feature-first tốt hơn vì:**
- Dễ navigate: toàn bộ code 1 feature trong 1 folder
- Ít merge conflict khi nhiều người làm feature khác nhau
- Dễ delete/archive feature (xoá 1 folder)
- Scale tốt khi app lớn

**Clean Architecture 4 layer:**
- Domain thuần Dart — không phụ thuộc Flutter framework → dễ test
- Repository abstraction: dễ swap implementation (mock, cache, local)
- Presentation chỉ biết domain → separation of concerns rõ ràng

**Nhược điểm:**
- Nhiều file hơn cho feature nhỏ
- Overhead cho MVP — nhưng app này cần scale

---

## 4. HTTP Client: dio

### Được chọn: dio ^5.x

**Lý do chọn dio thay vì http (dart):**

| Feature | dio | http |
|---|---|---|
| Interceptors | Native support | Không có |
| Request/Response transform | Có | Không |
| Retry logic | Có (qua interceptor) | Không |
| Upload/Download progress | Có | Giới hạn |
| Cancel request | `CancelToken` | Không |
| Multipart form | Có | Cơ bản |

**Ưu điểm:**
- Interceptor chain cho auth, logging, retry — không cần wrapper
- `DioException` có đủ thông tin (statusCode, response, type)
- Phổ biến trong Flutter ecosystem — nhiều example

**Nhược điểm:**
- Dependency nặng hơn `http`
- Breaking changes giữa major version

---

## 5. Serialization: freezed + json_serializable

### Được chọn: freezed ^2.x + json_serializable ^6.x

**Lý do:**
- `freezed` cho immutable data classes với `copyWith`, `==`, `hashCode` tự động
- Sealed class với `when`/`maybeWhen` → exhaustive pattern matching
- `json_serializable` generate `fromJson`/`toJson` type-safe
- Không bao giờ viết boilerplate model bằng tay → giảm bug

**Đã loại bỏ:**
- **Viết tay**: error-prone, tốn thời gian, thiếu `copyWith`
- **built_value**: verbose hơn freezed, API khó dùng
- **Dart data class plugin**: chỉ là IDE plugin, không robust

---

## 6. Error Handling: fpdart Either

### Được chọn: fpdart ^1.x — `Either<Failure, T>`

**Lý do chọn Either thay vì throw/catch:**
- Repository signature rõ ràng: caller biết sẽ có lỗi
- Không bị "forget to catch" — compiler nhắc phải handle left
- Consistent: mọi repository return Either — không mixed

**Đã loại bỏ:**
- **Throw custom exception**: dễ quên catch, không force caller handle
- **Result class tự viết**: tốn thời gian, không đầy đủ bằng fpdart

---

## Hệ quả

### Tích cực
- Codebase nhất quán, dễ onboard người mới
- Test dễ viết nhờ abstraction rõ ràng
- Build_runner tự động hóa boilerplate

### Tiêu cực / Trade-off
- Build_runner cần chạy sau mỗi thay đổi freezed/riverpod — thêm bước
- Learning curve cho người mới biết Riverpod và fpdart

### Rủi ro & Mitigation
- **Rủi ro:** Build_runner chậm với project lớn
  **Mitigation:** Dùng `--delete-conflicting-outputs`, cân nhắc incremental build
- **Rủi ro:** Riverpod breaking changes
  **Mitigation:** Pin exact version trong pubspec, update có kế hoạch

---

## Ghi chú

- Quyết định này có thể review lại sau Sprint 3 khi có đủ codebase để đánh giá
- Backend API sẽ là REST (quyết định riêng khi backend bắt đầu)

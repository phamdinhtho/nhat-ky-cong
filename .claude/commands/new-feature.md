# /new-feature — Scaffold Clean Architecture Feature

Tạo scaffold đầy đủ 4-layer Clean Architecture cho feature `$ARGUMENTS`.

---

## Bước 1 — Xác nhận trước khi tạo

Hỏi nếu chưa rõ:
- Tên feature (snake_case, ví dụ: `attendance`, `appointment`)
- Domain entity chính (ví dụ: `Attendance`)
- Có usecase tách riêng không, hay để logic trong repository?
- Cần offline/cache không?

---

## Bước 2 — Tạo cấu trúc thư mục

```
lib/features/<feature>/
├── presentation/
│   ├── screens/
│   │   └── <feature>_screen.dart
│   ├── widgets/           (nếu có widget riêng)
│   └── controllers/
│       └── <feature>_controller.dart
│       └── <feature>_controller.g.dart   (generated)
├── domain/
│   ├── entities/
│   │   └── <entity>.dart
│   │   └── <entity>.freezed.dart         (generated)
│   ├── repositories/
│   │   └── <feature>_repository.dart     (abstract)
│   └── usecases/                         (nếu dùng)
│       └── get_<entity>_usecase.dart
├── data/
│   ├── models/
│   │   └── <entity>_model.dart
│   │   └── <entity>_model.freezed.dart   (generated)
│   │   └── <entity>_model.g.dart         (generated)
│   ├── datasources/
│   │   └── <feature>_remote_datasource.dart
│   └── repositories/
│       └── <feature>_repository_impl.dart
└── <feature>.dart                        (barrel export)
```

---

## Bước 3 — Code templates

### domain/entities/<entity>.dart
```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part '<entity>.freezed.dart';

@freezed
class <Entity> with _$<Entity> {
  const factory <Entity>({
    required String id,
    // thêm fields...
  }) = _<Entity>;
}
```

### domain/repositories/<feature>_repository.dart
```dart
import 'package:fpdart/fpdart.dart';
import '../../../core/error/failure.dart';
import '../entities/<entity>.dart';

abstract interface class <Feature>Repository {
  Future<Either<Failure, List<<Entity>>>> getAll();
  Future<Either<Failure, <Entity>>> getById(String id);
  Future<Either<Failure, Unit>> save(<Entity> entity);
  Future<Either<Failure, Unit>> delete(String id);
}
```

### domain/usecases/get_<entity>_usecase.dart (nếu dùng)
```dart
import 'package:fpdart/fpdart.dart';
import '../../../core/error/failure.dart';
import '../entities/<entity>.dart';
import '../repositories/<feature>_repository.dart';

class Get<Entity>Usecase {
  const Get<Entity>Usecase(this._repository);

  final <Feature>Repository _repository;

  Future<Either<Failure, List<<Entity>>>> call() => _repository.getAll();
}
```

### data/models/<entity>_model.dart
```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/<entity>.dart';

part '<entity>_model.freezed.dart';
part '<entity>_model.g.dart';

@freezed
class <Entity>Model with _$<Entity>Model {
  const factory <Entity>Model({
    required String id,
    // mirror entity fields, thêm @JsonKey nếu tên API khác
  }) = _<Entity>Model;

  factory <Entity>Model.fromJson(Map<String, dynamic> json) =>
      _$<Entity>ModelFromJson(json);
}

extension <Entity>ModelMapper on <Entity>Model {
  <Entity> toDomain() => <Entity>(id: id);
}
```

### data/datasources/<feature>_remote_datasource.dart
```dart
import 'package:dio/dio.dart';
import '../models/<entity>_model.dart';

abstract interface class <Feature>RemoteDataSource {
  Future<List<<Entity>Model>> getAll();
  Future<<Entity>Model> getById(String id);
}

class <Feature>RemoteDataSourceImpl implements <Feature>RemoteDataSource {
  const <Feature>RemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<<Entity>Model>> getAll() async {
    final response = await _dio.get('/<feature>s');
    return (response.data as List)
        .map((e) => <Entity>Model.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<<Entity>Model> getById(String id) async {
    final response = await _dio.get('/<feature>s/$id');
    return <Entity>Model.fromJson(response.data as Map<String, dynamic>);
  }
}
```

### data/repositories/<feature>_repository_impl.dart
```dart
import 'package:fpdart/fpdart.dart';
import '../../../core/error/failure.dart';
import '../../../core/error/app_exception.dart';
import '../../domain/entities/<entity>.dart';
import '../../domain/repositories/<feature>_repository.dart';
import '../datasources/<feature>_remote_datasource.dart';
import '../models/<entity>_model.dart';

class <Feature>RepositoryImpl implements <Feature>Repository {
  const <Feature>RepositoryImpl(this._dataSource);

  final <Feature>RemoteDataSource _dataSource;

  @override
  Future<Either<Failure, List<<Entity>>>> getAll() async {
    try {
      final models = await _dataSource.getAll();
      return right(models.map((m) => m.toDomain()).toList());
    } on AppException catch (e) {
      return left(e.toFailure());
    }
  }

  @override
  Future<Either<Failure, <Entity>>> getById(String id) async {
    try {
      final model = await _dataSource.getById(id);
      return right(model.toDomain());
    } on AppException catch (e) {
      return left(e.toFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> save(<Entity> entity) async {
    // TODO: implement
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Unit>> delete(String id) async {
    // TODO: implement
    throw UnimplementedError();
  }
}
```

### presentation/controllers/<feature>_controller.dart
```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/<entity>.dart';
import '../../domain/repositories/<feature>_repository.dart';

part '<feature>_controller.g.dart';

@riverpod
class <Feature>Controller extends _$<Feature>Controller {
  @override
  Future<List<<Entity>>> build() async {
    return _load();
  }

  Future<List<<Entity>>> _load() async {
    final result = await ref.read(<feature>RepositoryProvider).getAll();
    return result.fold(
      (failure) => throw failure,
      (data) => data,
    );
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_load);
  }
}

// Provider cho Repository — đăng ký ở đây hoặc trong core/di
@riverpod
<Feature>Repository <feature>Repository(<Feature>RepositoryRef ref) {
  // Inject datasource từ DI
  throw UnimplementedError('Register in ProviderScope overrides');
}
```

### presentation/screens/<feature>_screen.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/<feature>_controller.dart';

class <Feature>Screen extends ConsumerWidget {
  const <Feature>Screen({super.key});

  static const routePath = '/<feature>';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(<feature>ControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('<Feature>')),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Lỗi: $e')),
        data: (items) => items.isEmpty
            ? const Center(child: Text('Chưa có dữ liệu'))
            : ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text(items[index].id),
                ),
              ),
      ),
    );
  }
}
```

### <feature>.dart (barrel export)
```dart
export 'data/datasources/<feature>_remote_datasource.dart';
export 'data/models/<entity>_model.dart';
export 'data/repositories/<feature>_repository_impl.dart';
export 'domain/entities/<entity>.dart';
export 'domain/repositories/<feature>_repository.dart';
export 'presentation/controllers/<feature>_controller.dart';
export 'presentation/screens/<feature>_screen.dart';
```

---

## Bước 4 — Đăng ký route

Thêm vào `core/router/app_router.dart`:
```dart
GoRoute(
  path: <Feature>Screen.routePath,
  builder: (context, state) => const <Feature>Screen(),
),
```

---

## Bước 5 — Checklist sau khi scaffold

- [ ] Chạy `dart run build_runner build --delete-conflicting-outputs`
- [ ] Provider `<feature>RepositoryProvider` đã override với impl thật
- [ ] Datasource đã inject `Dio` từ `core/network/dio_client.dart`
- [ ] Route đã thêm vào router
- [ ] Tạo test file: `test/features/<feature>/...`
- [ ] Barrel export đúng và không có circular import

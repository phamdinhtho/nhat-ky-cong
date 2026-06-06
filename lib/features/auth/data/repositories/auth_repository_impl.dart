import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../models/user_model.dart';

part 'auth_repository_impl.g.dart';

@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(SharedPreferencesRef ref) {
  throw UnimplementedError('Override sharedPreferences in ProviderScope');
}

@riverpod
AuthLocalDataSource authLocalDataSource(AuthLocalDataSourceRef ref) {
  return AuthLocalDataSourceImpl(ref.read(sharedPreferencesProvider));
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepositoryImpl(ref.read(authLocalDataSourceProvider));
}

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._dataSource);

  final AuthLocalDataSource _dataSource;

  @override
  Future<Either<Failure, AppUser?>> getCurrentUser() async {
    try {
      final model = await _dataSource.getCachedUser();
      return right(model?.toDomain());
    } catch (e) {
      return left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AppUser>> signInAnonymously() async {
    try {
      const model = UserModel(
        id: 'anonymous',
        displayName: 'Khách',
        isAnonymous: true,
        accountType: 'individual',
      );
      await _dataSource.cacheUser(model);
      return right(model.toDomain());
    } catch (e) {
      return left(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AppUser>> signInWithGoogle() async {
    // TODO(phase2): Tích hợp google_sign_in
    return left(const Failure.unknown(message: 'Google Sign-In chưa được tích hợp'));
  }

  @override
  Future<Either<Failure, AppUser>> signInWithZalo() async {
    // TODO(phase2): Tích hợp Zalo SDK
    return left(const Failure.unknown(message: 'Zalo Sign-In chưa được tích hợp'));
  }

  @override
  Future<Either<Failure, AppUser>> setAccountType(AccountType type) async {
    try {
      final current = await _dataSource.getCachedUser();
      if (current == null) return left(const Failure.unknown(message: 'Chưa đăng nhập'));
      final updated = UserModel(
        id: current.id,
        displayName: current.displayName,
        email: current.email,
        avatarUrl: current.avatarUrl,
        accountType: type.name,
        isAnonymous: current.isAnonymous,
      );
      await _dataSource.cacheUser(updated);
      return right(updated.toDomain());
    } catch (e) {
      return left(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      await _dataSource.clearUser();
      return right(unit);
    } catch (e) {
      return left(Failure.unknown(message: e.toString()));
    }
  }
}

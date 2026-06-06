import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/user.dart';

part 'auth_controller.g.dart';

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  Future<AppUser?> build() async {
    final result = await ref.read(authRepositoryProvider).getCurrentUser();
    return result.fold((_) => null, (user) => user);
  }

  Future<bool> signInAnonymously() async {
    state = const AsyncLoading();
    final result = await ref.read(authRepositoryProvider).signInAnonymously();
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (user) => AsyncData(user),
    );
    return result.isRight();
  }

  Future<bool> signInWithGoogle() async {
    state = const AsyncLoading();
    final result = await ref.read(authRepositoryProvider).signInWithGoogle();
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (user) => AsyncData(user),
    );
    return result.isRight();
  }

  Future<bool> signInWithZalo() async {
    state = const AsyncLoading();
    final result = await ref.read(authRepositoryProvider).signInWithZalo();
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (user) => AsyncData(user),
    );
    return result.isRight();
  }

  Future<bool> setAccountType(AccountType type) async {
    final result = await ref.read(authRepositoryProvider).setAccountType(type);
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (user) => AsyncData(user),
    );
    return result.isRight();
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = const AsyncData(null);
  }
}

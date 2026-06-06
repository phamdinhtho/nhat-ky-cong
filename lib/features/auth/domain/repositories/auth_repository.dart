import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failure.dart';
import '../entities/user.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, AppUser>> signInAnonymously();
  Future<Either<Failure, AppUser>> signInWithGoogle();
  Future<Either<Failure, AppUser>> signInWithZalo();
  Future<Either<Failure, AppUser>> setAccountType(AccountType type);
  Future<Either<Failure, AppUser?>> getCurrentUser();
  Future<Either<Failure, Unit>> signOut();
}

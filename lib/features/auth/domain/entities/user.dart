import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';

enum AccountType { individual, organization }

@freezed
class AppUser with _$AppUser {
  const factory AppUser({
    required String id,
    required String displayName,
    String? email,
    String? avatarUrl,
    required AccountType accountType,
    required bool isAnonymous,
  }) = _AppUser;

  const AppUser._();

  bool get isOrganization => accountType == AccountType.organization;
}

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String displayName,
    String? email,
    String? avatarUrl,
    @Default('individual') String accountType,
    @Default(false) bool isAnonymous,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
}

extension UserModelMapper on UserModel {
  AppUser toDomain() => AppUser(
        id: id,
        displayName: displayName,
        email: email,
        avatarUrl: avatarUrl,
        accountType: AccountType.values.byName(accountType),
        isAnonymous: isAnonymous,
      );
}

extension AppUserToModel on AppUser {
  UserModel toModel() => UserModel(
        id: id,
        displayName: displayName,
        email: email,
        avatarUrl: avatarUrl,
        accountType: accountType.name,
        isAnonymous: isAnonymous,
      );
}

// ignore_for_file: invalid_annotation_target, non_constant_identifier_names

import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_models.freezed.dart';
part 'contact_models.g.dart';

@freezed
class ContactModel with _$ContactModel {
  const factory ContactModel({
    required String id,
    @Default('') String user_id,
    @JsonKey(name: 'contact_user') required UserSearchResultModel contactUser,
    required String created_at,
  }) = _ContactModel;

  factory ContactModel.fromJson(Map<String, dynamic> json) => _$ContactModelFromJson(json);
}

@freezed
class UserSearchResultModel with _$UserSearchResultModel {
  const factory UserSearchResultModel({
    required String id,
    required String username,
    required String phone_number,
  }) = _UserSearchResultModel;

  factory UserSearchResultModel.fromJson(Map<String, dynamic> json) => _$UserSearchResultModelFromJson(json);
}

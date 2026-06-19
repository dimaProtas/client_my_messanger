// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ContactModelImpl _$$ContactModelImplFromJson(Map<String, dynamic> json) =>
    _$ContactModelImpl(
      id: json['id'] as String,
      user_id: json['user_id'] as String? ?? '',
      contactUser: UserSearchResultModel.fromJson(
          json['contact_user'] as Map<String, dynamic>),
      created_at: json['created_at'] as String,
    );

Map<String, dynamic> _$$ContactModelImplToJson(_$ContactModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'contact_user': instance.contactUser,
      'created_at': instance.created_at,
    };

_$UserSearchResultModelImpl _$$UserSearchResultModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UserSearchResultModelImpl(
      id: json['id'] as String,
      username: json['username'] as String,
      phone_number: json['phone_number'] as String,
    );

Map<String, dynamic> _$$UserSearchResultModelImplToJson(
        _$UserSearchResultModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'phone_number': instance.phone_number,
    };

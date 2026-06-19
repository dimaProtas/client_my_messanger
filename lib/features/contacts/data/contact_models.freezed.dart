// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ContactModel _$ContactModelFromJson(Map<String, dynamic> json) {
  return _ContactModel.fromJson(json);
}

/// @nodoc
mixin _$ContactModel {
  String get id => throw _privateConstructorUsedError;
  String get user_id => throw _privateConstructorUsedError;
  @JsonKey(name: 'contact_user')
  UserSearchResultModel get contactUser => throw _privateConstructorUsedError;
  String get created_at => throw _privateConstructorUsedError;

  /// Serializes this ContactModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ContactModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ContactModelCopyWith<ContactModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContactModelCopyWith<$Res> {
  factory $ContactModelCopyWith(
          ContactModel value, $Res Function(ContactModel) then) =
      _$ContactModelCopyWithImpl<$Res, ContactModel>;
  @useResult
  $Res call(
      {String id,
      String user_id,
      @JsonKey(name: 'contact_user') UserSearchResultModel contactUser,
      String created_at});

  $UserSearchResultModelCopyWith<$Res> get contactUser;
}

/// @nodoc
class _$ContactModelCopyWithImpl<$Res, $Val extends ContactModel>
    implements $ContactModelCopyWith<$Res> {
  _$ContactModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContactModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? contactUser = null,
    Object? created_at = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as String,
      contactUser: null == contactUser
          ? _value.contactUser
          : contactUser // ignore: cast_nullable_to_non_nullable
              as UserSearchResultModel,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of ContactModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserSearchResultModelCopyWith<$Res> get contactUser {
    return $UserSearchResultModelCopyWith<$Res>(_value.contactUser, (value) {
      return _then(_value.copyWith(contactUser: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ContactModelImplCopyWith<$Res>
    implements $ContactModelCopyWith<$Res> {
  factory _$$ContactModelImplCopyWith(
          _$ContactModelImpl value, $Res Function(_$ContactModelImpl) then) =
      __$$ContactModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String user_id,
      @JsonKey(name: 'contact_user') UserSearchResultModel contactUser,
      String created_at});

  @override
  $UserSearchResultModelCopyWith<$Res> get contactUser;
}

/// @nodoc
class __$$ContactModelImplCopyWithImpl<$Res>
    extends _$ContactModelCopyWithImpl<$Res, _$ContactModelImpl>
    implements _$$ContactModelImplCopyWith<$Res> {
  __$$ContactModelImplCopyWithImpl(
      _$ContactModelImpl _value, $Res Function(_$ContactModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ContactModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user_id = null,
    Object? contactUser = null,
    Object? created_at = null,
  }) {
    return _then(_$ContactModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      user_id: null == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as String,
      contactUser: null == contactUser
          ? _value.contactUser
          : contactUser // ignore: cast_nullable_to_non_nullable
              as UserSearchResultModel,
      created_at: null == created_at
          ? _value.created_at
          : created_at // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ContactModelImpl implements _ContactModel {
  const _$ContactModelImpl(
      {required this.id,
      this.user_id = '',
      @JsonKey(name: 'contact_user') required this.contactUser,
      required this.created_at});

  factory _$ContactModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContactModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String user_id;
  @override
  @JsonKey(name: 'contact_user')
  final UserSearchResultModel contactUser;
  @override
  final String created_at;

  @override
  String toString() {
    return 'ContactModel(id: $id, user_id: $user_id, contactUser: $contactUser, created_at: $created_at)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContactModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.contactUser, contactUser) ||
                other.contactUser == contactUser) &&
            (identical(other.created_at, created_at) ||
                other.created_at == created_at));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, user_id, contactUser, created_at);

  /// Create a copy of ContactModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ContactModelImplCopyWith<_$ContactModelImpl> get copyWith =>
      __$$ContactModelImplCopyWithImpl<_$ContactModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ContactModelImplToJson(
      this,
    );
  }
}

abstract class _ContactModel implements ContactModel {
  const factory _ContactModel(
      {required final String id,
      final String user_id,
      @JsonKey(name: 'contact_user')
      required final UserSearchResultModel contactUser,
      required final String created_at}) = _$ContactModelImpl;

  factory _ContactModel.fromJson(Map<String, dynamic> json) =
      _$ContactModelImpl.fromJson;

  @override
  String get id;
  @override
  String get user_id;
  @override
  @JsonKey(name: 'contact_user')
  UserSearchResultModel get contactUser;
  @override
  String get created_at;

  /// Create a copy of ContactModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ContactModelImplCopyWith<_$ContactModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserSearchResultModel _$UserSearchResultModelFromJson(
    Map<String, dynamic> json) {
  return _UserSearchResultModel.fromJson(json);
}

/// @nodoc
mixin _$UserSearchResultModel {
  String get id => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  String get phone_number => throw _privateConstructorUsedError;

  /// Serializes this UserSearchResultModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserSearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserSearchResultModelCopyWith<UserSearchResultModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSearchResultModelCopyWith<$Res> {
  factory $UserSearchResultModelCopyWith(UserSearchResultModel value,
          $Res Function(UserSearchResultModel) then) =
      _$UserSearchResultModelCopyWithImpl<$Res, UserSearchResultModel>;
  @useResult
  $Res call({String id, String username, String phone_number});
}

/// @nodoc
class _$UserSearchResultModelCopyWithImpl<$Res,
        $Val extends UserSearchResultModel>
    implements $UserSearchResultModelCopyWith<$Res> {
  _$UserSearchResultModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserSearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? phone_number = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      phone_number: null == phone_number
          ? _value.phone_number
          : phone_number // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserSearchResultModelImplCopyWith<$Res>
    implements $UserSearchResultModelCopyWith<$Res> {
  factory _$$UserSearchResultModelImplCopyWith(
          _$UserSearchResultModelImpl value,
          $Res Function(_$UserSearchResultModelImpl) then) =
      __$$UserSearchResultModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String username, String phone_number});
}

/// @nodoc
class __$$UserSearchResultModelImplCopyWithImpl<$Res>
    extends _$UserSearchResultModelCopyWithImpl<$Res,
        _$UserSearchResultModelImpl>
    implements _$$UserSearchResultModelImplCopyWith<$Res> {
  __$$UserSearchResultModelImplCopyWithImpl(_$UserSearchResultModelImpl _value,
      $Res Function(_$UserSearchResultModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserSearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? phone_number = null,
  }) {
    return _then(_$UserSearchResultModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      phone_number: null == phone_number
          ? _value.phone_number
          : phone_number // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSearchResultModelImpl implements _UserSearchResultModel {
  const _$UserSearchResultModelImpl(
      {required this.id, required this.username, required this.phone_number});

  factory _$UserSearchResultModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSearchResultModelImplFromJson(json);

  @override
  final String id;
  @override
  final String username;
  @override
  final String phone_number;

  @override
  String toString() {
    return 'UserSearchResultModel(id: $id, username: $username, phone_number: $phone_number)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSearchResultModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.phone_number, phone_number) ||
                other.phone_number == phone_number));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, username, phone_number);

  /// Create a copy of UserSearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSearchResultModelImplCopyWith<_$UserSearchResultModelImpl>
      get copyWith => __$$UserSearchResultModelImplCopyWithImpl<
          _$UserSearchResultModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSearchResultModelImplToJson(
      this,
    );
  }
}

abstract class _UserSearchResultModel implements UserSearchResultModel {
  const factory _UserSearchResultModel(
      {required final String id,
      required final String username,
      required final String phone_number}) = _$UserSearchResultModelImpl;

  factory _UserSearchResultModel.fromJson(Map<String, dynamic> json) =
      _$UserSearchResultModelImpl.fromJson;

  @override
  String get id;
  @override
  String get username;
  @override
  String get phone_number;

  /// Create a copy of UserSearchResultModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserSearchResultModelImplCopyWith<_$UserSearchResultModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

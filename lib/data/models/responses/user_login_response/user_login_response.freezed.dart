// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_login_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserLoginResponseModel _$UserLoginResponseModelFromJson(
    Map<String, dynamic> json) {
  return _UserLoginResponseModel.fromJson(json);
}

/// @nodoc
mixin _$UserLoginResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  UserLoginDataModel get data => throw _privateConstructorUsedError;

  /// Serializes this UserLoginResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserLoginResponseModelCopyWith<UserLoginResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserLoginResponseModelCopyWith<$Res> {
  factory $UserLoginResponseModelCopyWith(UserLoginResponseModel value,
          $Res Function(UserLoginResponseModel) then) =
      _$UserLoginResponseModelCopyWithImpl<$Res, UserLoginResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) UserLoginDataModel data});

  $UserLoginDataModelCopyWith<$Res> get data;
}

/// @nodoc
class _$UserLoginResponseModelCopyWithImpl<$Res,
        $Val extends UserLoginResponseModel>
    implements $UserLoginResponseModelCopyWith<$Res> {
  _$UserLoginResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as UserLoginDataModel,
    ) as $Val);
  }

  /// Create a copy of UserLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserLoginDataModelCopyWith<$Res> get data {
    return $UserLoginDataModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserLoginResponseModelImplCopyWith<$Res>
    implements $UserLoginResponseModelCopyWith<$Res> {
  factory _$$UserLoginResponseModelImplCopyWith(
          _$UserLoginResponseModelImpl value,
          $Res Function(_$UserLoginResponseModelImpl) then) =
      __$$UserLoginResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) UserLoginDataModel data});

  @override
  $UserLoginDataModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$UserLoginResponseModelImplCopyWithImpl<$Res>
    extends _$UserLoginResponseModelCopyWithImpl<$Res,
        _$UserLoginResponseModelImpl>
    implements _$$UserLoginResponseModelImplCopyWith<$Res> {
  __$$UserLoginResponseModelImplCopyWithImpl(
      _$UserLoginResponseModelImpl _value,
      $Res Function(_$UserLoginResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$UserLoginResponseModelImpl(
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as UserLoginDataModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserLoginResponseModelImpl implements _UserLoginResponseModel {
  _$UserLoginResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$UserLoginResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserLoginResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final UserLoginDataModel data;

  @override
  String toString() {
    return 'UserLoginResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserLoginResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of UserLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserLoginResponseModelImplCopyWith<_$UserLoginResponseModelImpl>
      get copyWith => __$$UserLoginResponseModelImplCopyWithImpl<
          _$UserLoginResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserLoginResponseModelImplToJson(
      this,
    );
  }
}

abstract class _UserLoginResponseModel implements UserLoginResponseModel {
  factory _UserLoginResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final UserLoginDataModel data}) =
      _$UserLoginResponseModelImpl;

  factory _UserLoginResponseModel.fromJson(Map<String, dynamic> json) =
      _$UserLoginResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  UserLoginDataModel get data;

  /// Create a copy of UserLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserLoginResponseModelImplCopyWith<_$UserLoginResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

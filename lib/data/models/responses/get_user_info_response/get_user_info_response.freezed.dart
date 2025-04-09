// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_user_info_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetUserInfoResponseModel _$GetUserInfoResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetUserInfoResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetUserInfoResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  UserModel get data => throw _privateConstructorUsedError;

  /// Serializes this GetUserInfoResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetUserInfoResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetUserInfoResponseModelCopyWith<GetUserInfoResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetUserInfoResponseModelCopyWith<$Res> {
  factory $GetUserInfoResponseModelCopyWith(GetUserInfoResponseModel value,
          $Res Function(GetUserInfoResponseModel) then) =
      _$GetUserInfoResponseModelCopyWithImpl<$Res, GetUserInfoResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) UserModel data});

  $UserModelCopyWith<$Res> get data;
}

/// @nodoc
class _$GetUserInfoResponseModelCopyWithImpl<$Res,
        $Val extends GetUserInfoResponseModel>
    implements $GetUserInfoResponseModelCopyWith<$Res> {
  _$GetUserInfoResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetUserInfoResponseModel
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
              as UserModel,
    ) as $Val);
  }

  /// Create a copy of GetUserInfoResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res> get data {
    return $UserModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetUserInfoResponseModelImplCopyWith<$Res>
    implements $GetUserInfoResponseModelCopyWith<$Res> {
  factory _$$GetUserInfoResponseModelImplCopyWith(
          _$GetUserInfoResponseModelImpl value,
          $Res Function(_$GetUserInfoResponseModelImpl) then) =
      __$$GetUserInfoResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) UserModel data});

  @override
  $UserModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$GetUserInfoResponseModelImplCopyWithImpl<$Res>
    extends _$GetUserInfoResponseModelCopyWithImpl<$Res,
        _$GetUserInfoResponseModelImpl>
    implements _$$GetUserInfoResponseModelImplCopyWith<$Res> {
  __$$GetUserInfoResponseModelImplCopyWithImpl(
      _$GetUserInfoResponseModelImpl _value,
      $Res Function(_$GetUserInfoResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetUserInfoResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetUserInfoResponseModelImpl(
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
              as UserModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetUserInfoResponseModelImpl implements _GetUserInfoResponseModel {
  _$GetUserInfoResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetUserInfoResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetUserInfoResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final UserModel data;

  @override
  String toString() {
    return 'GetUserInfoResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetUserInfoResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetUserInfoResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetUserInfoResponseModelImplCopyWith<_$GetUserInfoResponseModelImpl>
      get copyWith => __$$GetUserInfoResponseModelImplCopyWithImpl<
          _$GetUserInfoResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetUserInfoResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetUserInfoResponseModel implements GetUserInfoResponseModel {
  factory _GetUserInfoResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final UserModel data}) =
      _$GetUserInfoResponseModelImpl;

  factory _GetUserInfoResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetUserInfoResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  UserModel get data;

  /// Create a copy of GetUserInfoResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetUserInfoResponseModelImplCopyWith<_$GetUserInfoResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

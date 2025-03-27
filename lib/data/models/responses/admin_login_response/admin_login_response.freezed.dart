// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_login_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdminLoginResponseModel _$AdminLoginResponseModelFromJson(
    Map<String, dynamic> json) {
  return _AdminLoginResponseModel.fromJson(json);
}

/// @nodoc
mixin _$AdminLoginResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  AdminLoginDataModel get data => throw _privateConstructorUsedError;

  /// Serializes this AdminLoginResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminLoginResponseModelCopyWith<AdminLoginResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminLoginResponseModelCopyWith<$Res> {
  factory $AdminLoginResponseModelCopyWith(AdminLoginResponseModel value,
          $Res Function(AdminLoginResponseModel) then) =
      _$AdminLoginResponseModelCopyWithImpl<$Res, AdminLoginResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) AdminLoginDataModel data});

  $AdminLoginDataModelCopyWith<$Res> get data;
}

/// @nodoc
class _$AdminLoginResponseModelCopyWithImpl<$Res,
        $Val extends AdminLoginResponseModel>
    implements $AdminLoginResponseModelCopyWith<$Res> {
  _$AdminLoginResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminLoginResponseModel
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
              as AdminLoginDataModel,
    ) as $Val);
  }

  /// Create a copy of AdminLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdminLoginDataModelCopyWith<$Res> get data {
    return $AdminLoginDataModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AdminLoginResponseModelImplCopyWith<$Res>
    implements $AdminLoginResponseModelCopyWith<$Res> {
  factory _$$AdminLoginResponseModelImplCopyWith(
          _$AdminLoginResponseModelImpl value,
          $Res Function(_$AdminLoginResponseModelImpl) then) =
      __$$AdminLoginResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) AdminLoginDataModel data});

  @override
  $AdminLoginDataModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$AdminLoginResponseModelImplCopyWithImpl<$Res>
    extends _$AdminLoginResponseModelCopyWithImpl<$Res,
        _$AdminLoginResponseModelImpl>
    implements _$$AdminLoginResponseModelImplCopyWith<$Res> {
  __$$AdminLoginResponseModelImplCopyWithImpl(
      _$AdminLoginResponseModelImpl _value,
      $Res Function(_$AdminLoginResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AdminLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$AdminLoginResponseModelImpl(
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
              as AdminLoginDataModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminLoginResponseModelImpl implements _AdminLoginResponseModel {
  _$AdminLoginResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$AdminLoginResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminLoginResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final AdminLoginDataModel data;

  @override
  String toString() {
    return 'AdminLoginResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminLoginResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of AdminLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminLoginResponseModelImplCopyWith<_$AdminLoginResponseModelImpl>
      get copyWith => __$$AdminLoginResponseModelImplCopyWithImpl<
          _$AdminLoginResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminLoginResponseModelImplToJson(
      this,
    );
  }
}

abstract class _AdminLoginResponseModel implements AdminLoginResponseModel {
  factory _AdminLoginResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final AdminLoginDataModel data}) =
      _$AdminLoginResponseModelImpl;

  factory _AdminLoginResponseModel.fromJson(Map<String, dynamic> json) =
      _$AdminLoginResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  AdminLoginDataModel get data;

  /// Create a copy of AdminLoginResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminLoginResponseModelImplCopyWith<_$AdminLoginResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

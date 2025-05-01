// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_stop_data_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SendStopDataResponseModel _$SendStopDataResponseModelFromJson(
    Map<String, dynamic> json) {
  return _SendStopDataResponseModel.fromJson(json);
}

/// @nodoc
mixin _$SendStopDataResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get data => throw _privateConstructorUsedError;

  /// Serializes this SendStopDataResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendStopDataResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendStopDataResponseModelCopyWith<SendStopDataResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendStopDataResponseModelCopyWith<$Res> {
  factory $SendStopDataResponseModelCopyWith(SendStopDataResponseModel value,
          $Res Function(SendStopDataResponseModel) then) =
      _$SendStopDataResponseModelCopyWithImpl<$Res, SendStopDataResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) String? data});
}

/// @nodoc
class _$SendStopDataResponseModelCopyWithImpl<$Res,
        $Val extends SendStopDataResponseModel>
    implements $SendStopDataResponseModelCopyWith<$Res> {
  _$SendStopDataResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendStopDataResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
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
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SendStopDataResponseModelImplCopyWith<$Res>
    implements $SendStopDataResponseModelCopyWith<$Res> {
  factory _$$SendStopDataResponseModelImplCopyWith(
          _$SendStopDataResponseModelImpl value,
          $Res Function(_$SendStopDataResponseModelImpl) then) =
      __$$SendStopDataResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) String? data});
}

/// @nodoc
class __$$SendStopDataResponseModelImplCopyWithImpl<$Res>
    extends _$SendStopDataResponseModelCopyWithImpl<$Res,
        _$SendStopDataResponseModelImpl>
    implements _$$SendStopDataResponseModelImplCopyWith<$Res> {
  __$$SendStopDataResponseModelImplCopyWithImpl(
      _$SendStopDataResponseModelImpl _value,
      $Res Function(_$SendStopDataResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendStopDataResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$SendStopDataResponseModelImpl(
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendStopDataResponseModelImpl implements _SendStopDataResponseModel {
  _$SendStopDataResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$SendStopDataResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendStopDataResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final String? data;

  @override
  String toString() {
    return 'SendStopDataResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendStopDataResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of SendStopDataResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendStopDataResponseModelImplCopyWith<_$SendStopDataResponseModelImpl>
      get copyWith => __$$SendStopDataResponseModelImplCopyWithImpl<
          _$SendStopDataResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendStopDataResponseModelImplToJson(
      this,
    );
  }
}

abstract class _SendStopDataResponseModel implements SendStopDataResponseModel {
  factory _SendStopDataResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final String? data}) =
      _$SendStopDataResponseModelImpl;

  factory _SendStopDataResponseModel.fromJson(Map<String, dynamic> json) =
      _$SendStopDataResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  String? get data;

  /// Create a copy of SendStopDataResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendStopDataResponseModelImplCopyWith<_$SendStopDataResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

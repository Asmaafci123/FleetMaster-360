// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_stop_options_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetStopOptionsResponseModel _$GetStopOptionsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetStopOptionsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetStopOptionsResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  StopOptionsInfoDataModel? get data => throw _privateConstructorUsedError;

  /// Serializes this GetStopOptionsResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetStopOptionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetStopOptionsResponseModelCopyWith<GetStopOptionsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetStopOptionsResponseModelCopyWith<$Res> {
  factory $GetStopOptionsResponseModelCopyWith(
          GetStopOptionsResponseModel value,
          $Res Function(GetStopOptionsResponseModel) then) =
      _$GetStopOptionsResponseModelCopyWithImpl<$Res,
          GetStopOptionsResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) StopOptionsInfoDataModel? data});

  $StopOptionsInfoDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$GetStopOptionsResponseModelCopyWithImpl<$Res,
        $Val extends GetStopOptionsResponseModel>
    implements $GetStopOptionsResponseModelCopyWith<$Res> {
  _$GetStopOptionsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetStopOptionsResponseModel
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
              as StopOptionsInfoDataModel?,
    ) as $Val);
  }

  /// Create a copy of GetStopOptionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StopOptionsInfoDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $StopOptionsInfoDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetStopOptionsResponseModelImplCopyWith<$Res>
    implements $GetStopOptionsResponseModelCopyWith<$Res> {
  factory _$$GetStopOptionsResponseModelImplCopyWith(
          _$GetStopOptionsResponseModelImpl value,
          $Res Function(_$GetStopOptionsResponseModelImpl) then) =
      __$$GetStopOptionsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) StopOptionsInfoDataModel? data});

  @override
  $StopOptionsInfoDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$GetStopOptionsResponseModelImplCopyWithImpl<$Res>
    extends _$GetStopOptionsResponseModelCopyWithImpl<$Res,
        _$GetStopOptionsResponseModelImpl>
    implements _$$GetStopOptionsResponseModelImplCopyWith<$Res> {
  __$$GetStopOptionsResponseModelImplCopyWithImpl(
      _$GetStopOptionsResponseModelImpl _value,
      $Res Function(_$GetStopOptionsResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetStopOptionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$GetStopOptionsResponseModelImpl(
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
              as StopOptionsInfoDataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetStopOptionsResponseModelImpl
    implements _GetStopOptionsResponseModel {
  _$GetStopOptionsResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetStopOptionsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetStopOptionsResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final StopOptionsInfoDataModel? data;

  @override
  String toString() {
    return 'GetStopOptionsResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetStopOptionsResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetStopOptionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetStopOptionsResponseModelImplCopyWith<_$GetStopOptionsResponseModelImpl>
      get copyWith => __$$GetStopOptionsResponseModelImplCopyWithImpl<
          _$GetStopOptionsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetStopOptionsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetStopOptionsResponseModel
    implements GetStopOptionsResponseModel {
  factory _GetStopOptionsResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final StopOptionsInfoDataModel? data}) =
      _$GetStopOptionsResponseModelImpl;

  factory _GetStopOptionsResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetStopOptionsResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  StopOptionsInfoDataModel? get data;

  /// Create a copy of GetStopOptionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetStopOptionsResponseModelImplCopyWith<_$GetStopOptionsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

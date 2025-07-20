// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_fuel_data_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SendFuelDataResponse _$SendFuelDataResponseFromJson(Map<String, dynamic> json) {
  return _SendFuelDataResponse.fromJson(json);
}

/// @nodoc
mixin _$SendFuelDataResponse {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  SendFuelDataModel? get data => throw _privateConstructorUsedError;

  /// Serializes this SendFuelDataResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendFuelDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendFuelDataResponseCopyWith<SendFuelDataResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendFuelDataResponseCopyWith<$Res> {
  factory $SendFuelDataResponseCopyWith(SendFuelDataResponse value,
          $Res Function(SendFuelDataResponse) then) =
      _$SendFuelDataResponseCopyWithImpl<$Res, SendFuelDataResponse>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) SendFuelDataModel? data});

  $SendFuelDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$SendFuelDataResponseCopyWithImpl<$Res,
        $Val extends SendFuelDataResponse>
    implements $SendFuelDataResponseCopyWith<$Res> {
  _$SendFuelDataResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendFuelDataResponse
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
              as SendFuelDataModel?,
    ) as $Val);
  }

  /// Create a copy of SendFuelDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SendFuelDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $SendFuelDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SendFuelDataResponseImplCopyWith<$Res>
    implements $SendFuelDataResponseCopyWith<$Res> {
  factory _$$SendFuelDataResponseImplCopyWith(_$SendFuelDataResponseImpl value,
          $Res Function(_$SendFuelDataResponseImpl) then) =
      __$$SendFuelDataResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) SendFuelDataModel? data});

  @override
  $SendFuelDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$SendFuelDataResponseImplCopyWithImpl<$Res>
    extends _$SendFuelDataResponseCopyWithImpl<$Res, _$SendFuelDataResponseImpl>
    implements _$$SendFuelDataResponseImplCopyWith<$Res> {
  __$$SendFuelDataResponseImplCopyWithImpl(_$SendFuelDataResponseImpl _value,
      $Res Function(_$SendFuelDataResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendFuelDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$SendFuelDataResponseImpl(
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
              as SendFuelDataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendFuelDataResponseImpl implements _SendFuelDataResponse {
  _$SendFuelDataResponseImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$SendFuelDataResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendFuelDataResponseImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final SendFuelDataModel? data;

  @override
  String toString() {
    return 'SendFuelDataResponse(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendFuelDataResponseImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of SendFuelDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendFuelDataResponseImplCopyWith<_$SendFuelDataResponseImpl>
      get copyWith =>
          __$$SendFuelDataResponseImplCopyWithImpl<_$SendFuelDataResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendFuelDataResponseImplToJson(
      this,
    );
  }
}

abstract class _SendFuelDataResponse implements SendFuelDataResponse {
  factory _SendFuelDataResponse(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final SendFuelDataModel? data}) =
      _$SendFuelDataResponseImpl;

  factory _SendFuelDataResponse.fromJson(Map<String, dynamic> json) =
      _$SendFuelDataResponseImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  SendFuelDataModel? get data;

  /// Create a copy of SendFuelDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendFuelDataResponseImplCopyWith<_$SendFuelDataResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

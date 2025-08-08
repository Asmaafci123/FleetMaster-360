// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_stop_end_time_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SendStopEndTimeResponse _$SendStopEndTimeResponseFromJson(
    Map<String, dynamic> json) {
  return _SendStopEndTimeResponse.fromJson(json);
}

/// @nodoc
mixin _$SendStopEndTimeResponse {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  SendStopEndTimeDataInfoModel? get data => throw _privateConstructorUsedError;

  /// Serializes this SendStopEndTimeResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendStopEndTimeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendStopEndTimeResponseCopyWith<SendStopEndTimeResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendStopEndTimeResponseCopyWith<$Res> {
  factory $SendStopEndTimeResponseCopyWith(SendStopEndTimeResponse value,
          $Res Function(SendStopEndTimeResponse) then) =
      _$SendStopEndTimeResponseCopyWithImpl<$Res, SendStopEndTimeResponse>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) SendStopEndTimeDataInfoModel? data});

  $SendStopEndTimeDataInfoModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$SendStopEndTimeResponseCopyWithImpl<$Res,
        $Val extends SendStopEndTimeResponse>
    implements $SendStopEndTimeResponseCopyWith<$Res> {
  _$SendStopEndTimeResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendStopEndTimeResponse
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
              as SendStopEndTimeDataInfoModel?,
    ) as $Val);
  }

  /// Create a copy of SendStopEndTimeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SendStopEndTimeDataInfoModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $SendStopEndTimeDataInfoModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SendStopEndTimeResponseImplCopyWith<$Res>
    implements $SendStopEndTimeResponseCopyWith<$Res> {
  factory _$$SendStopEndTimeResponseImplCopyWith(
          _$SendStopEndTimeResponseImpl value,
          $Res Function(_$SendStopEndTimeResponseImpl) then) =
      __$$SendStopEndTimeResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) SendStopEndTimeDataInfoModel? data});

  @override
  $SendStopEndTimeDataInfoModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$SendStopEndTimeResponseImplCopyWithImpl<$Res>
    extends _$SendStopEndTimeResponseCopyWithImpl<$Res,
        _$SendStopEndTimeResponseImpl>
    implements _$$SendStopEndTimeResponseImplCopyWith<$Res> {
  __$$SendStopEndTimeResponseImplCopyWithImpl(
      _$SendStopEndTimeResponseImpl _value,
      $Res Function(_$SendStopEndTimeResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendStopEndTimeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$SendStopEndTimeResponseImpl(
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
              as SendStopEndTimeDataInfoModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendStopEndTimeResponseImpl implements _SendStopEndTimeResponse {
  _$SendStopEndTimeResponseImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$SendStopEndTimeResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendStopEndTimeResponseImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final SendStopEndTimeDataInfoModel? data;

  @override
  String toString() {
    return 'SendStopEndTimeResponse(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendStopEndTimeResponseImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of SendStopEndTimeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendStopEndTimeResponseImplCopyWith<_$SendStopEndTimeResponseImpl>
      get copyWith => __$$SendStopEndTimeResponseImplCopyWithImpl<
          _$SendStopEndTimeResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendStopEndTimeResponseImplToJson(
      this,
    );
  }
}

abstract class _SendStopEndTimeResponse implements SendStopEndTimeResponse {
  factory _SendStopEndTimeResponse(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final SendStopEndTimeDataInfoModel? data}) =
      _$SendStopEndTimeResponseImpl;

  factory _SendStopEndTimeResponse.fromJson(Map<String, dynamic> json) =
      _$SendStopEndTimeResponseImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  SendStopEndTimeDataInfoModel? get data;

  /// Create a copy of SendStopEndTimeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendStopEndTimeResponseImplCopyWith<_$SendStopEndTimeResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

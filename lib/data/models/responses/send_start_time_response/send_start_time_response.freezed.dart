// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_start_time_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SendStartTimeResponse _$SendStartTimeResponseFromJson(
    Map<String, dynamic> json) {
  return _SendStartTimeResponse.fromJson(json);
}

/// @nodoc
mixin _$SendStartTimeResponse {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  StopModel? get data => throw _privateConstructorUsedError;

  /// Serializes this SendStartTimeResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendStartTimeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendStartTimeResponseCopyWith<SendStartTimeResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendStartTimeResponseCopyWith<$Res> {
  factory $SendStartTimeResponseCopyWith(SendStartTimeResponse value,
          $Res Function(SendStartTimeResponse) then) =
      _$SendStartTimeResponseCopyWithImpl<$Res, SendStartTimeResponse>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) StopModel? data});

  $StopModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$SendStartTimeResponseCopyWithImpl<$Res,
        $Val extends SendStartTimeResponse>
    implements $SendStartTimeResponseCopyWith<$Res> {
  _$SendStartTimeResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendStartTimeResponse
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
              as StopModel?,
    ) as $Val);
  }

  /// Create a copy of SendStartTimeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StopModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $StopModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SendStartTimeResponseImplCopyWith<$Res>
    implements $SendStartTimeResponseCopyWith<$Res> {
  factory _$$SendStartTimeResponseImplCopyWith(
          _$SendStartTimeResponseImpl value,
          $Res Function(_$SendStartTimeResponseImpl) then) =
      __$$SendStartTimeResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) StopModel? data});

  @override
  $StopModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$SendStartTimeResponseImplCopyWithImpl<$Res>
    extends _$SendStartTimeResponseCopyWithImpl<$Res,
        _$SendStartTimeResponseImpl>
    implements _$$SendStartTimeResponseImplCopyWith<$Res> {
  __$$SendStartTimeResponseImplCopyWithImpl(_$SendStartTimeResponseImpl _value,
      $Res Function(_$SendStartTimeResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendStartTimeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$SendStartTimeResponseImpl(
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
              as StopModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendStartTimeResponseImpl implements _SendStartTimeResponse {
  _$SendStartTimeResponseImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$SendStartTimeResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendStartTimeResponseImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final StopModel? data;

  @override
  String toString() {
    return 'SendStartTimeResponse(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendStartTimeResponseImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of SendStartTimeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendStartTimeResponseImplCopyWith<_$SendStartTimeResponseImpl>
      get copyWith => __$$SendStartTimeResponseImplCopyWithImpl<
          _$SendStartTimeResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendStartTimeResponseImplToJson(
      this,
    );
  }
}

abstract class _SendStartTimeResponse implements SendStartTimeResponse {
  factory _SendStartTimeResponse(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final StopModel? data}) =
      _$SendStartTimeResponseImpl;

  factory _SendStartTimeResponse.fromJson(Map<String, dynamic> json) =
      _$SendStartTimeResponseImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  StopModel? get data;

  /// Create a copy of SendStartTimeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendStartTimeResponseImplCopyWith<_$SendStartTimeResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

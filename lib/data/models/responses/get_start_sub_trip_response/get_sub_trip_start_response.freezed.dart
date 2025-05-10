// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_sub_trip_start_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetSubTripStartResponse _$GetSubTripStartResponseFromJson(
    Map<String, dynamic> json) {
  return _GetSubTripStartResponse.fromJson(json);
}

/// @nodoc
mixin _$GetSubTripStartResponse {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  SubTripStartDataModel get data => throw _privateConstructorUsedError;

  /// Serializes this GetSubTripStartResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetSubTripStartResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetSubTripStartResponseCopyWith<GetSubTripStartResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetSubTripStartResponseCopyWith<$Res> {
  factory $GetSubTripStartResponseCopyWith(GetSubTripStartResponse value,
          $Res Function(GetSubTripStartResponse) then) =
      _$GetSubTripStartResponseCopyWithImpl<$Res, GetSubTripStartResponse>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) SubTripStartDataModel data});

  $SubTripStartDataModelCopyWith<$Res> get data;
}

/// @nodoc
class _$GetSubTripStartResponseCopyWithImpl<$Res,
        $Val extends GetSubTripStartResponse>
    implements $GetSubTripStartResponseCopyWith<$Res> {
  _$GetSubTripStartResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetSubTripStartResponse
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
              as SubTripStartDataModel,
    ) as $Val);
  }

  /// Create a copy of GetSubTripStartResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubTripStartDataModelCopyWith<$Res> get data {
    return $SubTripStartDataModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetSubTripStartResponseImplCopyWith<$Res>
    implements $GetSubTripStartResponseCopyWith<$Res> {
  factory _$$GetSubTripStartResponseImplCopyWith(
          _$GetSubTripStartResponseImpl value,
          $Res Function(_$GetSubTripStartResponseImpl) then) =
      __$$GetSubTripStartResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) SubTripStartDataModel data});

  @override
  $SubTripStartDataModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$GetSubTripStartResponseImplCopyWithImpl<$Res>
    extends _$GetSubTripStartResponseCopyWithImpl<$Res,
        _$GetSubTripStartResponseImpl>
    implements _$$GetSubTripStartResponseImplCopyWith<$Res> {
  __$$GetSubTripStartResponseImplCopyWithImpl(
      _$GetSubTripStartResponseImpl _value,
      $Res Function(_$GetSubTripStartResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetSubTripStartResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetSubTripStartResponseImpl(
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
              as SubTripStartDataModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetSubTripStartResponseImpl implements _GetSubTripStartResponse {
  _$GetSubTripStartResponseImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetSubTripStartResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetSubTripStartResponseImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final SubTripStartDataModel data;

  @override
  String toString() {
    return 'GetSubTripStartResponse(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetSubTripStartResponseImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetSubTripStartResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetSubTripStartResponseImplCopyWith<_$GetSubTripStartResponseImpl>
      get copyWith => __$$GetSubTripStartResponseImplCopyWithImpl<
          _$GetSubTripStartResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetSubTripStartResponseImplToJson(
      this,
    );
  }
}

abstract class _GetSubTripStartResponse implements GetSubTripStartResponse {
  factory _GetSubTripStartResponse(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final SubTripStartDataModel data}) =
      _$GetSubTripStartResponseImpl;

  factory _GetSubTripStartResponse.fromJson(Map<String, dynamic> json) =
      _$GetSubTripStartResponseImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  SubTripStartDataModel get data;

  /// Create a copy of GetSubTripStartResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetSubTripStartResponseImplCopyWith<_$GetSubTripStartResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

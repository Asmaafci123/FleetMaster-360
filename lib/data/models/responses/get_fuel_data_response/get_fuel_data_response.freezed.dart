// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_fuel_data_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetFuelDataResponse _$GetFuelDataResponseFromJson(Map<String, dynamic> json) {
  return _GetFuelDataResponse.fromJson(json);
}

/// @nodoc
mixin _$GetFuelDataResponse {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  FuelDataModel get data => throw _privateConstructorUsedError;

  /// Serializes this GetFuelDataResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetFuelDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetFuelDataResponseCopyWith<GetFuelDataResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetFuelDataResponseCopyWith<$Res> {
  factory $GetFuelDataResponseCopyWith(
          GetFuelDataResponse value, $Res Function(GetFuelDataResponse) then) =
      _$GetFuelDataResponseCopyWithImpl<$Res, GetFuelDataResponse>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) FuelDataModel data});

  $FuelDataModelCopyWith<$Res> get data;
}

/// @nodoc
class _$GetFuelDataResponseCopyWithImpl<$Res, $Val extends GetFuelDataResponse>
    implements $GetFuelDataResponseCopyWith<$Res> {
  _$GetFuelDataResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetFuelDataResponse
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
              as FuelDataModel,
    ) as $Val);
  }

  /// Create a copy of GetFuelDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FuelDataModelCopyWith<$Res> get data {
    return $FuelDataModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetFuelDataResponseImplCopyWith<$Res>
    implements $GetFuelDataResponseCopyWith<$Res> {
  factory _$$GetFuelDataResponseImplCopyWith(_$GetFuelDataResponseImpl value,
          $Res Function(_$GetFuelDataResponseImpl) then) =
      __$$GetFuelDataResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) FuelDataModel data});

  @override
  $FuelDataModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$GetFuelDataResponseImplCopyWithImpl<$Res>
    extends _$GetFuelDataResponseCopyWithImpl<$Res, _$GetFuelDataResponseImpl>
    implements _$$GetFuelDataResponseImplCopyWith<$Res> {
  __$$GetFuelDataResponseImplCopyWithImpl(_$GetFuelDataResponseImpl _value,
      $Res Function(_$GetFuelDataResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetFuelDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetFuelDataResponseImpl(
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
              as FuelDataModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetFuelDataResponseImpl implements _GetFuelDataResponse {
  _$GetFuelDataResponseImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetFuelDataResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetFuelDataResponseImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final FuelDataModel data;

  @override
  String toString() {
    return 'GetFuelDataResponse(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetFuelDataResponseImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetFuelDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetFuelDataResponseImplCopyWith<_$GetFuelDataResponseImpl> get copyWith =>
      __$$GetFuelDataResponseImplCopyWithImpl<_$GetFuelDataResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetFuelDataResponseImplToJson(
      this,
    );
  }
}

abstract class _GetFuelDataResponse implements GetFuelDataResponse {
  factory _GetFuelDataResponse(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final FuelDataModel data}) =
      _$GetFuelDataResponseImpl;

  factory _GetFuelDataResponse.fromJson(Map<String, dynamic> json) =
      _$GetFuelDataResponseImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  FuelDataModel get data;

  /// Create a copy of GetFuelDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetFuelDataResponseImplCopyWith<_$GetFuelDataResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

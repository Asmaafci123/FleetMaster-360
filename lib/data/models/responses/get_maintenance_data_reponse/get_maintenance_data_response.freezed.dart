// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_maintenance_data_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetMaintenanceDataResponse _$GetMaintenanceDataResponseFromJson(
    Map<String, dynamic> json) {
  return _GetMaintenanceDataResponse.fromJson(json);
}

/// @nodoc
mixin _$GetMaintenanceDataResponse {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  MaintenanceDataModel get data => throw _privateConstructorUsedError;

  /// Serializes this GetMaintenanceDataResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetMaintenanceDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetMaintenanceDataResponseCopyWith<GetMaintenanceDataResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetMaintenanceDataResponseCopyWith<$Res> {
  factory $GetMaintenanceDataResponseCopyWith(GetMaintenanceDataResponse value,
          $Res Function(GetMaintenanceDataResponse) then) =
      _$GetMaintenanceDataResponseCopyWithImpl<$Res,
          GetMaintenanceDataResponse>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) MaintenanceDataModel data});

  $MaintenanceDataModelCopyWith<$Res> get data;
}

/// @nodoc
class _$GetMaintenanceDataResponseCopyWithImpl<$Res,
        $Val extends GetMaintenanceDataResponse>
    implements $GetMaintenanceDataResponseCopyWith<$Res> {
  _$GetMaintenanceDataResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetMaintenanceDataResponse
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
              as MaintenanceDataModel,
    ) as $Val);
  }

  /// Create a copy of GetMaintenanceDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MaintenanceDataModelCopyWith<$Res> get data {
    return $MaintenanceDataModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetMaintenanceDataResponseImplCopyWith<$Res>
    implements $GetMaintenanceDataResponseCopyWith<$Res> {
  factory _$$GetMaintenanceDataResponseImplCopyWith(
          _$GetMaintenanceDataResponseImpl value,
          $Res Function(_$GetMaintenanceDataResponseImpl) then) =
      __$$GetMaintenanceDataResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) MaintenanceDataModel data});

  @override
  $MaintenanceDataModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$GetMaintenanceDataResponseImplCopyWithImpl<$Res>
    extends _$GetMaintenanceDataResponseCopyWithImpl<$Res,
        _$GetMaintenanceDataResponseImpl>
    implements _$$GetMaintenanceDataResponseImplCopyWith<$Res> {
  __$$GetMaintenanceDataResponseImplCopyWithImpl(
      _$GetMaintenanceDataResponseImpl _value,
      $Res Function(_$GetMaintenanceDataResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetMaintenanceDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetMaintenanceDataResponseImpl(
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
              as MaintenanceDataModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetMaintenanceDataResponseImpl implements _GetMaintenanceDataResponse {
  _$GetMaintenanceDataResponseImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetMaintenanceDataResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetMaintenanceDataResponseImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final MaintenanceDataModel data;

  @override
  String toString() {
    return 'GetMaintenanceDataResponse(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetMaintenanceDataResponseImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetMaintenanceDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetMaintenanceDataResponseImplCopyWith<_$GetMaintenanceDataResponseImpl>
      get copyWith => __$$GetMaintenanceDataResponseImplCopyWithImpl<
          _$GetMaintenanceDataResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetMaintenanceDataResponseImplToJson(
      this,
    );
  }
}

abstract class _GetMaintenanceDataResponse
    implements GetMaintenanceDataResponse {
  factory _GetMaintenanceDataResponse(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final MaintenanceDataModel data}) =
      _$GetMaintenanceDataResponseImpl;

  factory _GetMaintenanceDataResponse.fromJson(Map<String, dynamic> json) =
      _$GetMaintenanceDataResponseImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  MaintenanceDataModel get data;

  /// Create a copy of GetMaintenanceDataResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetMaintenanceDataResponseImplCopyWith<_$GetMaintenanceDataResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

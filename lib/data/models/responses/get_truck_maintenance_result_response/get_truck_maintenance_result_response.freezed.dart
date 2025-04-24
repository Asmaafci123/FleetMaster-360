// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_truck_maintenance_result_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetTruckMaintenanceResultResponseModel
    _$GetTruckMaintenanceResultResponseModelFromJson(
        Map<String, dynamic> json) {
  return _GetTruckMaintenanceResultResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetTruckMaintenanceResultResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  TruckModel? get data => throw _privateConstructorUsedError;

  /// Serializes this GetTruckMaintenanceResultResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetTruckMaintenanceResultResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetTruckMaintenanceResultResponseModelCopyWith<
          GetTruckMaintenanceResultResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetTruckMaintenanceResultResponseModelCopyWith<$Res> {
  factory $GetTruckMaintenanceResultResponseModelCopyWith(
          GetTruckMaintenanceResultResponseModel value,
          $Res Function(GetTruckMaintenanceResultResponseModel) then) =
      _$GetTruckMaintenanceResultResponseModelCopyWithImpl<$Res,
          GetTruckMaintenanceResultResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) TruckModel? data});

  $TruckModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$GetTruckMaintenanceResultResponseModelCopyWithImpl<$Res,
        $Val extends GetTruckMaintenanceResultResponseModel>
    implements $GetTruckMaintenanceResultResponseModelCopyWith<$Res> {
  _$GetTruckMaintenanceResultResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetTruckMaintenanceResultResponseModel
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
              as TruckModel?,
    ) as $Val);
  }

  /// Create a copy of GetTruckMaintenanceResultResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TruckModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $TruckModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetTruckMaintenanceResultResponseModelImplCopyWith<$Res>
    implements $GetTruckMaintenanceResultResponseModelCopyWith<$Res> {
  factory _$$GetTruckMaintenanceResultResponseModelImplCopyWith(
          _$GetTruckMaintenanceResultResponseModelImpl value,
          $Res Function(_$GetTruckMaintenanceResultResponseModelImpl) then) =
      __$$GetTruckMaintenanceResultResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) TruckModel? data});

  @override
  $TruckModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$GetTruckMaintenanceResultResponseModelImplCopyWithImpl<$Res>
    extends _$GetTruckMaintenanceResultResponseModelCopyWithImpl<$Res,
        _$GetTruckMaintenanceResultResponseModelImpl>
    implements _$$GetTruckMaintenanceResultResponseModelImplCopyWith<$Res> {
  __$$GetTruckMaintenanceResultResponseModelImplCopyWithImpl(
      _$GetTruckMaintenanceResultResponseModelImpl _value,
      $Res Function(_$GetTruckMaintenanceResultResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetTruckMaintenanceResultResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$GetTruckMaintenanceResultResponseModelImpl(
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
              as TruckModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetTruckMaintenanceResultResponseModelImpl
    implements _GetTruckMaintenanceResultResponseModel {
  _$GetTruckMaintenanceResultResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetTruckMaintenanceResultResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetTruckMaintenanceResultResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final TruckModel? data;

  @override
  String toString() {
    return 'GetTruckMaintenanceResultResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetTruckMaintenanceResultResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetTruckMaintenanceResultResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetTruckMaintenanceResultResponseModelImplCopyWith<
          _$GetTruckMaintenanceResultResponseModelImpl>
      get copyWith =>
          __$$GetTruckMaintenanceResultResponseModelImplCopyWithImpl<
              _$GetTruckMaintenanceResultResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetTruckMaintenanceResultResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetTruckMaintenanceResultResponseModel
    implements GetTruckMaintenanceResultResponseModel {
  factory _GetTruckMaintenanceResultResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final TruckModel? data}) =
      _$GetTruckMaintenanceResultResponseModelImpl;

  factory _GetTruckMaintenanceResultResponseModel.fromJson(
          Map<String, dynamic> json) =
      _$GetTruckMaintenanceResultResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  TruckModel? get data;

  /// Create a copy of GetTruckMaintenanceResultResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetTruckMaintenanceResultResponseModelImplCopyWith<
          _$GetTruckMaintenanceResultResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

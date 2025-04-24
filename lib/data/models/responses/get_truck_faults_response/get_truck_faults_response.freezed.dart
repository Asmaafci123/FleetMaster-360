// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_truck_faults_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetTruckFaultsResponseModel _$GetTruckFaultsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetTruckFaultsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetTruckFaultsResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  TruckFaultsDataModel get data => throw _privateConstructorUsedError;

  /// Serializes this GetTruckFaultsResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetTruckFaultsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetTruckFaultsResponseModelCopyWith<GetTruckFaultsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetTruckFaultsResponseModelCopyWith<$Res> {
  factory $GetTruckFaultsResponseModelCopyWith(
          GetTruckFaultsResponseModel value,
          $Res Function(GetTruckFaultsResponseModel) then) =
      _$GetTruckFaultsResponseModelCopyWithImpl<$Res,
          GetTruckFaultsResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) TruckFaultsDataModel data});

  $TruckFaultsDataModelCopyWith<$Res> get data;
}

/// @nodoc
class _$GetTruckFaultsResponseModelCopyWithImpl<$Res,
        $Val extends GetTruckFaultsResponseModel>
    implements $GetTruckFaultsResponseModelCopyWith<$Res> {
  _$GetTruckFaultsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetTruckFaultsResponseModel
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
              as TruckFaultsDataModel,
    ) as $Val);
  }

  /// Create a copy of GetTruckFaultsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TruckFaultsDataModelCopyWith<$Res> get data {
    return $TruckFaultsDataModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetTruckFaultsResponseModelImplCopyWith<$Res>
    implements $GetTruckFaultsResponseModelCopyWith<$Res> {
  factory _$$GetTruckFaultsResponseModelImplCopyWith(
          _$GetTruckFaultsResponseModelImpl value,
          $Res Function(_$GetTruckFaultsResponseModelImpl) then) =
      __$$GetTruckFaultsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) TruckFaultsDataModel data});

  @override
  $TruckFaultsDataModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$GetTruckFaultsResponseModelImplCopyWithImpl<$Res>
    extends _$GetTruckFaultsResponseModelCopyWithImpl<$Res,
        _$GetTruckFaultsResponseModelImpl>
    implements _$$GetTruckFaultsResponseModelImplCopyWith<$Res> {
  __$$GetTruckFaultsResponseModelImplCopyWithImpl(
      _$GetTruckFaultsResponseModelImpl _value,
      $Res Function(_$GetTruckFaultsResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetTruckFaultsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetTruckFaultsResponseModelImpl(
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
              as TruckFaultsDataModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetTruckFaultsResponseModelImpl
    implements _GetTruckFaultsResponseModel {
  _$GetTruckFaultsResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetTruckFaultsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetTruckFaultsResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final TruckFaultsDataModel data;

  @override
  String toString() {
    return 'GetTruckFaultsResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetTruckFaultsResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetTruckFaultsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetTruckFaultsResponseModelImplCopyWith<_$GetTruckFaultsResponseModelImpl>
      get copyWith => __$$GetTruckFaultsResponseModelImplCopyWithImpl<
          _$GetTruckFaultsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetTruckFaultsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetTruckFaultsResponseModel
    implements GetTruckFaultsResponseModel {
  factory _GetTruckFaultsResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final TruckFaultsDataModel data}) =
      _$GetTruckFaultsResponseModelImpl;

  factory _GetTruckFaultsResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetTruckFaultsResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  TruckFaultsDataModel get data;

  /// Create a copy of GetTruckFaultsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetTruckFaultsResponseModelImplCopyWith<_$GetTruckFaultsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

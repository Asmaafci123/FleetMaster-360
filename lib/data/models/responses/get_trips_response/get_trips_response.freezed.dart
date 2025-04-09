// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_trips_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetTripsResponseModel _$GetTripsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetTripsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetTripsResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  HomeDataModel get data => throw _privateConstructorUsedError;

  /// Serializes this GetTripsResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetTripsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetTripsResponseModelCopyWith<GetTripsResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetTripsResponseModelCopyWith<$Res> {
  factory $GetTripsResponseModelCopyWith(GetTripsResponseModel value,
          $Res Function(GetTripsResponseModel) then) =
      _$GetTripsResponseModelCopyWithImpl<$Res, GetTripsResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) HomeDataModel data});

  $HomeDataModelCopyWith<$Res> get data;
}

/// @nodoc
class _$GetTripsResponseModelCopyWithImpl<$Res,
        $Val extends GetTripsResponseModel>
    implements $GetTripsResponseModelCopyWith<$Res> {
  _$GetTripsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetTripsResponseModel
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
              as HomeDataModel,
    ) as $Val);
  }

  /// Create a copy of GetTripsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HomeDataModelCopyWith<$Res> get data {
    return $HomeDataModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetTripsResponseModelImplCopyWith<$Res>
    implements $GetTripsResponseModelCopyWith<$Res> {
  factory _$$GetTripsResponseModelImplCopyWith(
          _$GetTripsResponseModelImpl value,
          $Res Function(_$GetTripsResponseModelImpl) then) =
      __$$GetTripsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) HomeDataModel data});

  @override
  $HomeDataModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$GetTripsResponseModelImplCopyWithImpl<$Res>
    extends _$GetTripsResponseModelCopyWithImpl<$Res,
        _$GetTripsResponseModelImpl>
    implements _$$GetTripsResponseModelImplCopyWith<$Res> {
  __$$GetTripsResponseModelImplCopyWithImpl(_$GetTripsResponseModelImpl _value,
      $Res Function(_$GetTripsResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetTripsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetTripsResponseModelImpl(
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
              as HomeDataModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetTripsResponseModelImpl implements _GetTripsResponseModel {
  _$GetTripsResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetTripsResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetTripsResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final HomeDataModel data;

  @override
  String toString() {
    return 'GetTripsResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetTripsResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetTripsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetTripsResponseModelImplCopyWith<_$GetTripsResponseModelImpl>
      get copyWith => __$$GetTripsResponseModelImplCopyWithImpl<
          _$GetTripsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetTripsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetTripsResponseModel implements GetTripsResponseModel {
  factory _GetTripsResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final HomeDataModel data}) =
      _$GetTripsResponseModelImpl;

  factory _GetTripsResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetTripsResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  HomeDataModel get data;

  /// Create a copy of GetTripsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetTripsResponseModelImplCopyWith<_$GetTripsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

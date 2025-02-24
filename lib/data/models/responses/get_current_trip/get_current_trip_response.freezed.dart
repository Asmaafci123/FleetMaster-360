// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_current_trip_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetCurrentTripResponseModel _$GetCurrentTripResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetCurrentTripResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetCurrentTripResponseModel {
  @HiveField(0)
  String get message => throw _privateConstructorUsedError;
  @HiveField(1)
  TripModel get data => throw _privateConstructorUsedError;

  /// Serializes this GetCurrentTripResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetCurrentTripResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetCurrentTripResponseModelCopyWith<GetCurrentTripResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetCurrentTripResponseModelCopyWith<$Res> {
  factory $GetCurrentTripResponseModelCopyWith(
          GetCurrentTripResponseModel value,
          $Res Function(GetCurrentTripResponseModel) then) =
      _$GetCurrentTripResponseModelCopyWithImpl<$Res,
          GetCurrentTripResponseModel>;
  @useResult
  $Res call({@HiveField(0) String message, @HiveField(1) TripModel data});

  $TripModelCopyWith<$Res> get data;
}

/// @nodoc
class _$GetCurrentTripResponseModelCopyWithImpl<$Res,
        $Val extends GetCurrentTripResponseModel>
    implements $GetCurrentTripResponseModelCopyWith<$Res> {
  _$GetCurrentTripResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetCurrentTripResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as TripModel,
    ) as $Val);
  }

  /// Create a copy of GetCurrentTripResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TripModelCopyWith<$Res> get data {
    return $TripModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetCurrentTripResponseModelImplCopyWith<$Res>
    implements $GetCurrentTripResponseModelCopyWith<$Res> {
  factory _$$GetCurrentTripResponseModelImplCopyWith(
          _$GetCurrentTripResponseModelImpl value,
          $Res Function(_$GetCurrentTripResponseModelImpl) then) =
      __$$GetCurrentTripResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) String message, @HiveField(1) TripModel data});

  @override
  $TripModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$GetCurrentTripResponseModelImplCopyWithImpl<$Res>
    extends _$GetCurrentTripResponseModelCopyWithImpl<$Res,
        _$GetCurrentTripResponseModelImpl>
    implements _$$GetCurrentTripResponseModelImplCopyWith<$Res> {
  __$$GetCurrentTripResponseModelImplCopyWithImpl(
      _$GetCurrentTripResponseModelImpl _value,
      $Res Function(_$GetCurrentTripResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetCurrentTripResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetCurrentTripResponseModelImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as TripModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetCurrentTripResponseModelImpl
    implements _GetCurrentTripResponseModel {
  _$GetCurrentTripResponseModelImpl(
      {@HiveField(0) required this.message, @HiveField(1) required this.data});

  factory _$GetCurrentTripResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetCurrentTripResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final String message;
  @override
  @HiveField(1)
  final TripModel data;

  @override
  String toString() {
    return 'GetCurrentTripResponseModel(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetCurrentTripResponseModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, message, data);

  /// Create a copy of GetCurrentTripResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetCurrentTripResponseModelImplCopyWith<_$GetCurrentTripResponseModelImpl>
      get copyWith => __$$GetCurrentTripResponseModelImplCopyWithImpl<
          _$GetCurrentTripResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetCurrentTripResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetCurrentTripResponseModel
    implements GetCurrentTripResponseModel {
  factory _GetCurrentTripResponseModel(
          {@HiveField(0) required final String message,
          @HiveField(1) required final TripModel data}) =
      _$GetCurrentTripResponseModelImpl;

  factory _GetCurrentTripResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetCurrentTripResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  String get message;
  @override
  @HiveField(1)
  TripModel get data;

  /// Create a copy of GetCurrentTripResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetCurrentTripResponseModelImplCopyWith<_$GetCurrentTripResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

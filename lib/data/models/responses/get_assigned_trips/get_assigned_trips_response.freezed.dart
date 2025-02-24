// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_assigned_trips_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetAssignedTripsResponseModel _$GetAssignedTripsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetAssignedTripsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetAssignedTripsResponseModel {
  @HiveField(0)
  String get message => throw _privateConstructorUsedError;
  @HiveField(1)
  List<TripModel> get data => throw _privateConstructorUsedError;

  /// Serializes this GetAssignedTripsResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetAssignedTripsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetAssignedTripsResponseModelCopyWith<GetAssignedTripsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetAssignedTripsResponseModelCopyWith<$Res> {
  factory $GetAssignedTripsResponseModelCopyWith(
          GetAssignedTripsResponseModel value,
          $Res Function(GetAssignedTripsResponseModel) then) =
      _$GetAssignedTripsResponseModelCopyWithImpl<$Res,
          GetAssignedTripsResponseModel>;
  @useResult
  $Res call({@HiveField(0) String message, @HiveField(1) List<TripModel> data});
}

/// @nodoc
class _$GetAssignedTripsResponseModelCopyWithImpl<$Res,
        $Val extends GetAssignedTripsResponseModel>
    implements $GetAssignedTripsResponseModelCopyWith<$Res> {
  _$GetAssignedTripsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetAssignedTripsResponseModel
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
              as List<TripModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetAssignedTripsResponseModelImplCopyWith<$Res>
    implements $GetAssignedTripsResponseModelCopyWith<$Res> {
  factory _$$GetAssignedTripsResponseModelImplCopyWith(
          _$GetAssignedTripsResponseModelImpl value,
          $Res Function(_$GetAssignedTripsResponseModelImpl) then) =
      __$$GetAssignedTripsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) String message, @HiveField(1) List<TripModel> data});
}

/// @nodoc
class __$$GetAssignedTripsResponseModelImplCopyWithImpl<$Res>
    extends _$GetAssignedTripsResponseModelCopyWithImpl<$Res,
        _$GetAssignedTripsResponseModelImpl>
    implements _$$GetAssignedTripsResponseModelImplCopyWith<$Res> {
  __$$GetAssignedTripsResponseModelImplCopyWithImpl(
      _$GetAssignedTripsResponseModelImpl _value,
      $Res Function(_$GetAssignedTripsResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetAssignedTripsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetAssignedTripsResponseModelImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TripModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetAssignedTripsResponseModelImpl
    implements _GetAssignedTripsResponseModel {
  _$GetAssignedTripsResponseModelImpl(
      {@HiveField(0) required this.message,
      @HiveField(1) required final List<TripModel> data})
      : _data = data;

  factory _$GetAssignedTripsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetAssignedTripsResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final String message;
  final List<TripModel> _data;
  @override
  @HiveField(1)
  List<TripModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'GetAssignedTripsResponseModel(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetAssignedTripsResponseModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, message, const DeepCollectionEquality().hash(_data));

  /// Create a copy of GetAssignedTripsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetAssignedTripsResponseModelImplCopyWith<
          _$GetAssignedTripsResponseModelImpl>
      get copyWith => __$$GetAssignedTripsResponseModelImplCopyWithImpl<
          _$GetAssignedTripsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetAssignedTripsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetAssignedTripsResponseModel
    implements GetAssignedTripsResponseModel {
  factory _GetAssignedTripsResponseModel(
          {@HiveField(0) required final String message,
          @HiveField(1) required final List<TripModel> data}) =
      _$GetAssignedTripsResponseModelImpl;

  factory _GetAssignedTripsResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetAssignedTripsResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  String get message;
  @override
  @HiveField(1)
  List<TripModel> get data;

  /// Create a copy of GetAssignedTripsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetAssignedTripsResponseModelImplCopyWith<
          _$GetAssignedTripsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gas_station_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GasStationModel _$GasStationModelFromJson(Map<String, dynamic> json) {
  return _GasStationModel.fromJson(json);
}

/// @nodoc
mixin _$GasStationModel {
  @HiveField(0)
  String get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String get name => throw _privateConstructorUsedError;
  @HiveField(2)
  double get lat => throw _privateConstructorUsedError;
  @HiveField(3)
  double get lng => throw _privateConstructorUsedError;

  /// Serializes this GasStationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GasStationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GasStationModelCopyWith<GasStationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GasStationModelCopyWith<$Res> {
  factory $GasStationModelCopyWith(
          GasStationModel value, $Res Function(GasStationModel) then) =
      _$GasStationModelCopyWithImpl<$Res, GasStationModel>;
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) String name,
      @HiveField(2) double lat,
      @HiveField(3) double lng});
}

/// @nodoc
class _$GasStationModelCopyWithImpl<$Res, $Val extends GasStationModel>
    implements $GasStationModelCopyWith<$Res> {
  _$GasStationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GasStationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? lat = null,
    Object? lng = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GasStationModelImplCopyWith<$Res>
    implements $GasStationModelCopyWith<$Res> {
  factory _$$GasStationModelImplCopyWith(_$GasStationModelImpl value,
          $Res Function(_$GasStationModelImpl) then) =
      __$$GasStationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) String name,
      @HiveField(2) double lat,
      @HiveField(3) double lng});
}

/// @nodoc
class __$$GasStationModelImplCopyWithImpl<$Res>
    extends _$GasStationModelCopyWithImpl<$Res, _$GasStationModelImpl>
    implements _$$GasStationModelImplCopyWith<$Res> {
  __$$GasStationModelImplCopyWithImpl(
      _$GasStationModelImpl _value, $Res Function(_$GasStationModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GasStationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? lat = null,
    Object? lng = null,
  }) {
    return _then(_$GasStationModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GasStationModelImpl implements _GasStationModel {
  _$GasStationModelImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) required this.name,
      @HiveField(2) required this.lat,
      @HiveField(3) required this.lng});

  factory _$GasStationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GasStationModelImplFromJson(json);

  @override
  @HiveField(0)
  final String id;
  @override
  @HiveField(1)
  final String name;
  @override
  @HiveField(2)
  final double lat;
  @override
  @HiveField(3)
  final double lng;

  @override
  String toString() {
    return 'GasStationModel(id: $id, name: $name, lat: $lat, lng: $lng)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GasStationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, lat, lng);

  /// Create a copy of GasStationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GasStationModelImplCopyWith<_$GasStationModelImpl> get copyWith =>
      __$$GasStationModelImplCopyWithImpl<_$GasStationModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GasStationModelImplToJson(
      this,
    );
  }
}

abstract class _GasStationModel implements GasStationModel {
  factory _GasStationModel(
      {@HiveField(0) required final String id,
      @HiveField(1) required final String name,
      @HiveField(2) required final double lat,
      @HiveField(3) required final double lng}) = _$GasStationModelImpl;

  factory _GasStationModel.fromJson(Map<String, dynamic> json) =
      _$GasStationModelImpl.fromJson;

  @override
  @HiveField(0)
  String get id;
  @override
  @HiveField(1)
  String get name;
  @override
  @HiveField(2)
  double get lat;
  @override
  @HiveField(3)
  double get lng;

  /// Create a copy of GasStationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GasStationModelImplCopyWith<_$GasStationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TripModel _$TripModelFromJson(Map<String, dynamic> json) {
  return _TripModel.fromJson(json);
}

/// @nodoc
mixin _$TripModel {
  @HiveField(0)
  String? get truckNumber => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get truckId => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get tripId => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get loadingDriver => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get roadDriver => throw _privateConstructorUsedError;
  @HiveField(5)
  List<SubTripModel>? get subTrips => throw _privateConstructorUsedError;

  /// Serializes this TripModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TripModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TripModelCopyWith<TripModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TripModelCopyWith<$Res> {
  factory $TripModelCopyWith(TripModel value, $Res Function(TripModel) then) =
      _$TripModelCopyWithImpl<$Res, TripModel>;
  @useResult
  $Res call(
      {@HiveField(0) String? truckNumber,
      @HiveField(1) String? truckId,
      @HiveField(2) String? tripId,
      @HiveField(3) String? loadingDriver,
      @HiveField(4) String? roadDriver,
      @HiveField(5) List<SubTripModel>? subTrips});
}

/// @nodoc
class _$TripModelCopyWithImpl<$Res, $Val extends TripModel>
    implements $TripModelCopyWith<$Res> {
  _$TripModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TripModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? truckNumber = freezed,
    Object? truckId = freezed,
    Object? tripId = freezed,
    Object? loadingDriver = freezed,
    Object? roadDriver = freezed,
    Object? subTrips = freezed,
  }) {
    return _then(_value.copyWith(
      truckNumber: freezed == truckNumber
          ? _value.truckNumber
          : truckNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      truckId: freezed == truckId
          ? _value.truckId
          : truckId // ignore: cast_nullable_to_non_nullable
              as String?,
      tripId: freezed == tripId
          ? _value.tripId
          : tripId // ignore: cast_nullable_to_non_nullable
              as String?,
      loadingDriver: freezed == loadingDriver
          ? _value.loadingDriver
          : loadingDriver // ignore: cast_nullable_to_non_nullable
              as String?,
      roadDriver: freezed == roadDriver
          ? _value.roadDriver
          : roadDriver // ignore: cast_nullable_to_non_nullable
              as String?,
      subTrips: freezed == subTrips
          ? _value.subTrips
          : subTrips // ignore: cast_nullable_to_non_nullable
              as List<SubTripModel>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TripModelImplCopyWith<$Res>
    implements $TripModelCopyWith<$Res> {
  factory _$$TripModelImplCopyWith(
          _$TripModelImpl value, $Res Function(_$TripModelImpl) then) =
      __$$TripModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String? truckNumber,
      @HiveField(1) String? truckId,
      @HiveField(2) String? tripId,
      @HiveField(3) String? loadingDriver,
      @HiveField(4) String? roadDriver,
      @HiveField(5) List<SubTripModel>? subTrips});
}

/// @nodoc
class __$$TripModelImplCopyWithImpl<$Res>
    extends _$TripModelCopyWithImpl<$Res, _$TripModelImpl>
    implements _$$TripModelImplCopyWith<$Res> {
  __$$TripModelImplCopyWithImpl(
      _$TripModelImpl _value, $Res Function(_$TripModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? truckNumber = freezed,
    Object? truckId = freezed,
    Object? tripId = freezed,
    Object? loadingDriver = freezed,
    Object? roadDriver = freezed,
    Object? subTrips = freezed,
  }) {
    return _then(_$TripModelImpl(
      truckNumber: freezed == truckNumber
          ? _value.truckNumber
          : truckNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      truckId: freezed == truckId
          ? _value.truckId
          : truckId // ignore: cast_nullable_to_non_nullable
              as String?,
      tripId: freezed == tripId
          ? _value.tripId
          : tripId // ignore: cast_nullable_to_non_nullable
              as String?,
      loadingDriver: freezed == loadingDriver
          ? _value.loadingDriver
          : loadingDriver // ignore: cast_nullable_to_non_nullable
              as String?,
      roadDriver: freezed == roadDriver
          ? _value.roadDriver
          : roadDriver // ignore: cast_nullable_to_non_nullable
              as String?,
      subTrips: freezed == subTrips
          ? _value._subTrips
          : subTrips // ignore: cast_nullable_to_non_nullable
              as List<SubTripModel>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TripModelImpl implements _TripModel {
  _$TripModelImpl(
      {@HiveField(0) required this.truckNumber,
      @HiveField(1) required this.truckId,
      @HiveField(2) required this.tripId,
      @HiveField(3) required this.loadingDriver,
      @HiveField(4) required this.roadDriver,
      @HiveField(5) required final List<SubTripModel>? subTrips})
      : _subTrips = subTrips;

  factory _$TripModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TripModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? truckNumber;
  @override
  @HiveField(1)
  final String? truckId;
  @override
  @HiveField(2)
  final String? tripId;
  @override
  @HiveField(3)
  final String? loadingDriver;
  @override
  @HiveField(4)
  final String? roadDriver;
  final List<SubTripModel>? _subTrips;
  @override
  @HiveField(5)
  List<SubTripModel>? get subTrips {
    final value = _subTrips;
    if (value == null) return null;
    if (_subTrips is EqualUnmodifiableListView) return _subTrips;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'TripModel(truckNumber: $truckNumber, truckId: $truckId, tripId: $tripId, loadingDriver: $loadingDriver, roadDriver: $roadDriver, subTrips: $subTrips)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TripModelImpl &&
            (identical(other.truckNumber, truckNumber) ||
                other.truckNumber == truckNumber) &&
            (identical(other.truckId, truckId) || other.truckId == truckId) &&
            (identical(other.tripId, tripId) || other.tripId == tripId) &&
            (identical(other.loadingDriver, loadingDriver) ||
                other.loadingDriver == loadingDriver) &&
            (identical(other.roadDriver, roadDriver) ||
                other.roadDriver == roadDriver) &&
            const DeepCollectionEquality().equals(other._subTrips, _subTrips));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      truckNumber,
      truckId,
      tripId,
      loadingDriver,
      roadDriver,
      const DeepCollectionEquality().hash(_subTrips));

  /// Create a copy of TripModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TripModelImplCopyWith<_$TripModelImpl> get copyWith =>
      __$$TripModelImplCopyWithImpl<_$TripModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TripModelImplToJson(
      this,
    );
  }
}

abstract class _TripModel implements TripModel {
  factory _TripModel(
          {@HiveField(0) required final String? truckNumber,
          @HiveField(1) required final String? truckId,
          @HiveField(2) required final String? tripId,
          @HiveField(3) required final String? loadingDriver,
          @HiveField(4) required final String? roadDriver,
          @HiveField(5) required final List<SubTripModel>? subTrips}) =
      _$TripModelImpl;

  factory _TripModel.fromJson(Map<String, dynamic> json) =
      _$TripModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get truckNumber;
  @override
  @HiveField(1)
  String? get truckId;
  @override
  @HiveField(2)
  String? get tripId;
  @override
  @HiveField(3)
  String? get loadingDriver;
  @override
  @HiveField(4)
  String? get roadDriver;
  @override
  @HiveField(5)
  List<SubTripModel>? get subTrips;

  /// Create a copy of TripModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TripModelImplCopyWith<_$TripModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

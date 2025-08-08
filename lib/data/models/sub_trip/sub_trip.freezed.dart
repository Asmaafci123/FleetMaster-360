// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sub_trip.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubTripModel _$SubTripModelFromJson(Map<String, dynamic> json) {
  return _SubTripModel.fromJson(json);
}

/// @nodoc
mixin _$SubTripModel {
  @HiveField(0)
  String? get truckNumber => throw _privateConstructorUsedError;
  @HiveField(1)
  String get truckId => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get tripId => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get material => throw _privateConstructorUsedError;
  @HiveField(4)
  double? get quantity => throw _privateConstructorUsedError;
  @HiveField(5)
  String? get status => throw _privateConstructorUsedError;
  @HiveField(6)
  int? get start => throw _privateConstructorUsedError;
  @HiveField(7)
  String? get fromAddress => throw _privateConstructorUsedError;
  @HiveField(8)
  String? get toAddress => throw _privateConstructorUsedError;
  @HiveField(9)
  String? get fromDate => throw _privateConstructorUsedError;
  @HiveField(10)
  String? get toDate => throw _privateConstructorUsedError;
  @HiveField(11)
  int? get tripType => throw _privateConstructorUsedError;
  @HiveField(12)
  List<LocationModel>? get fromLocations => throw _privateConstructorUsedError;
  @HiveField(13)
  List<LocationModel>? get toLocations => throw _privateConstructorUsedError;
  @HiveField(14)
  bool? get isConverted => throw _privateConstructorUsedError;

  /// Serializes this SubTripModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubTripModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubTripModelCopyWith<SubTripModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubTripModelCopyWith<$Res> {
  factory $SubTripModelCopyWith(
          SubTripModel value, $Res Function(SubTripModel) then) =
      _$SubTripModelCopyWithImpl<$Res, SubTripModel>;
  @useResult
  $Res call(
      {@HiveField(0) String? truckNumber,
      @HiveField(1) String truckId,
      @HiveField(2) String? tripId,
      @HiveField(3) String? material,
      @HiveField(4) double? quantity,
      @HiveField(5) String? status,
      @HiveField(6) int? start,
      @HiveField(7) String? fromAddress,
      @HiveField(8) String? toAddress,
      @HiveField(9) String? fromDate,
      @HiveField(10) String? toDate,
      @HiveField(11) int? tripType,
      @HiveField(12) List<LocationModel>? fromLocations,
      @HiveField(13) List<LocationModel>? toLocations,
      @HiveField(14) bool? isConverted});
}

/// @nodoc
class _$SubTripModelCopyWithImpl<$Res, $Val extends SubTripModel>
    implements $SubTripModelCopyWith<$Res> {
  _$SubTripModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubTripModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? truckNumber = freezed,
    Object? truckId = null,
    Object? tripId = freezed,
    Object? material = freezed,
    Object? quantity = freezed,
    Object? status = freezed,
    Object? start = freezed,
    Object? fromAddress = freezed,
    Object? toAddress = freezed,
    Object? fromDate = freezed,
    Object? toDate = freezed,
    Object? tripType = freezed,
    Object? fromLocations = freezed,
    Object? toLocations = freezed,
    Object? isConverted = freezed,
  }) {
    return _then(_value.copyWith(
      truckNumber: freezed == truckNumber
          ? _value.truckNumber
          : truckNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      truckId: null == truckId
          ? _value.truckId
          : truckId // ignore: cast_nullable_to_non_nullable
              as String,
      tripId: freezed == tripId
          ? _value.tripId
          : tripId // ignore: cast_nullable_to_non_nullable
              as String?,
      material: freezed == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      start: freezed == start
          ? _value.start
          : start // ignore: cast_nullable_to_non_nullable
              as int?,
      fromAddress: freezed == fromAddress
          ? _value.fromAddress
          : fromAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      toAddress: freezed == toAddress
          ? _value.toAddress
          : toAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      fromDate: freezed == fromDate
          ? _value.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as String?,
      toDate: freezed == toDate
          ? _value.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as String?,
      tripType: freezed == tripType
          ? _value.tripType
          : tripType // ignore: cast_nullable_to_non_nullable
              as int?,
      fromLocations: freezed == fromLocations
          ? _value.fromLocations
          : fromLocations // ignore: cast_nullable_to_non_nullable
              as List<LocationModel>?,
      toLocations: freezed == toLocations
          ? _value.toLocations
          : toLocations // ignore: cast_nullable_to_non_nullable
              as List<LocationModel>?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubTripModelImplCopyWith<$Res>
    implements $SubTripModelCopyWith<$Res> {
  factory _$$SubTripModelImplCopyWith(
          _$SubTripModelImpl value, $Res Function(_$SubTripModelImpl) then) =
      __$$SubTripModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String? truckNumber,
      @HiveField(1) String truckId,
      @HiveField(2) String? tripId,
      @HiveField(3) String? material,
      @HiveField(4) double? quantity,
      @HiveField(5) String? status,
      @HiveField(6) int? start,
      @HiveField(7) String? fromAddress,
      @HiveField(8) String? toAddress,
      @HiveField(9) String? fromDate,
      @HiveField(10) String? toDate,
      @HiveField(11) int? tripType,
      @HiveField(12) List<LocationModel>? fromLocations,
      @HiveField(13) List<LocationModel>? toLocations,
      @HiveField(14) bool? isConverted});
}

/// @nodoc
class __$$SubTripModelImplCopyWithImpl<$Res>
    extends _$SubTripModelCopyWithImpl<$Res, _$SubTripModelImpl>
    implements _$$SubTripModelImplCopyWith<$Res> {
  __$$SubTripModelImplCopyWithImpl(
      _$SubTripModelImpl _value, $Res Function(_$SubTripModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubTripModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? truckNumber = freezed,
    Object? truckId = null,
    Object? tripId = freezed,
    Object? material = freezed,
    Object? quantity = freezed,
    Object? status = freezed,
    Object? start = freezed,
    Object? fromAddress = freezed,
    Object? toAddress = freezed,
    Object? fromDate = freezed,
    Object? toDate = freezed,
    Object? tripType = freezed,
    Object? fromLocations = freezed,
    Object? toLocations = freezed,
    Object? isConverted = freezed,
  }) {
    return _then(_$SubTripModelImpl(
      truckNumber: freezed == truckNumber
          ? _value.truckNumber
          : truckNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      truckId: null == truckId
          ? _value.truckId
          : truckId // ignore: cast_nullable_to_non_nullable
              as String,
      tripId: freezed == tripId
          ? _value.tripId
          : tripId // ignore: cast_nullable_to_non_nullable
              as String?,
      material: freezed == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      start: freezed == start
          ? _value.start
          : start // ignore: cast_nullable_to_non_nullable
              as int?,
      fromAddress: freezed == fromAddress
          ? _value.fromAddress
          : fromAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      toAddress: freezed == toAddress
          ? _value.toAddress
          : toAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      fromDate: freezed == fromDate
          ? _value.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as String?,
      toDate: freezed == toDate
          ? _value.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as String?,
      tripType: freezed == tripType
          ? _value.tripType
          : tripType // ignore: cast_nullable_to_non_nullable
              as int?,
      fromLocations: freezed == fromLocations
          ? _value._fromLocations
          : fromLocations // ignore: cast_nullable_to_non_nullable
              as List<LocationModel>?,
      toLocations: freezed == toLocations
          ? _value._toLocations
          : toLocations // ignore: cast_nullable_to_non_nullable
              as List<LocationModel>?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubTripModelImpl implements _SubTripModel {
  _$SubTripModelImpl(
      {@HiveField(0) required this.truckNumber,
      @HiveField(1) required this.truckId,
      @HiveField(2) required this.tripId,
      @HiveField(3) required this.material,
      @HiveField(4) required this.quantity,
      @HiveField(5) required this.status,
      @HiveField(6) required this.start,
      @HiveField(7) required this.fromAddress,
      @HiveField(8) required this.toAddress,
      @HiveField(9) required this.fromDate,
      @HiveField(10) required this.toDate,
      @HiveField(11) required this.tripType,
      @HiveField(12) required final List<LocationModel>? fromLocations,
      @HiveField(13) required final List<LocationModel>? toLocations,
      @HiveField(14) required this.isConverted})
      : _fromLocations = fromLocations,
        _toLocations = toLocations;

  factory _$SubTripModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubTripModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? truckNumber;
  @override
  @HiveField(1)
  final String truckId;
  @override
  @HiveField(2)
  final String? tripId;
  @override
  @HiveField(3)
  final String? material;
  @override
  @HiveField(4)
  final double? quantity;
  @override
  @HiveField(5)
  final String? status;
  @override
  @HiveField(6)
  final int? start;
  @override
  @HiveField(7)
  final String? fromAddress;
  @override
  @HiveField(8)
  final String? toAddress;
  @override
  @HiveField(9)
  final String? fromDate;
  @override
  @HiveField(10)
  final String? toDate;
  @override
  @HiveField(11)
  final int? tripType;
  final List<LocationModel>? _fromLocations;
  @override
  @HiveField(12)
  List<LocationModel>? get fromLocations {
    final value = _fromLocations;
    if (value == null) return null;
    if (_fromLocations is EqualUnmodifiableListView) return _fromLocations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<LocationModel>? _toLocations;
  @override
  @HiveField(13)
  List<LocationModel>? get toLocations {
    final value = _toLocations;
    if (value == null) return null;
    if (_toLocations is EqualUnmodifiableListView) return _toLocations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @HiveField(14)
  final bool? isConverted;

  @override
  String toString() {
    return 'SubTripModel(truckNumber: $truckNumber, truckId: $truckId, tripId: $tripId, material: $material, quantity: $quantity, status: $status, start: $start, fromAddress: $fromAddress, toAddress: $toAddress, fromDate: $fromDate, toDate: $toDate, tripType: $tripType, fromLocations: $fromLocations, toLocations: $toLocations, isConverted: $isConverted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubTripModelImpl &&
            (identical(other.truckNumber, truckNumber) ||
                other.truckNumber == truckNumber) &&
            (identical(other.truckId, truckId) || other.truckId == truckId) &&
            (identical(other.tripId, tripId) || other.tripId == tripId) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.fromAddress, fromAddress) ||
                other.fromAddress == fromAddress) &&
            (identical(other.toAddress, toAddress) ||
                other.toAddress == toAddress) &&
            (identical(other.fromDate, fromDate) ||
                other.fromDate == fromDate) &&
            (identical(other.toDate, toDate) || other.toDate == toDate) &&
            (identical(other.tripType, tripType) ||
                other.tripType == tripType) &&
            const DeepCollectionEquality()
                .equals(other._fromLocations, _fromLocations) &&
            const DeepCollectionEquality()
                .equals(other._toLocations, _toLocations) &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      truckNumber,
      truckId,
      tripId,
      material,
      quantity,
      status,
      start,
      fromAddress,
      toAddress,
      fromDate,
      toDate,
      tripType,
      const DeepCollectionEquality().hash(_fromLocations),
      const DeepCollectionEquality().hash(_toLocations),
      isConverted);

  /// Create a copy of SubTripModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubTripModelImplCopyWith<_$SubTripModelImpl> get copyWith =>
      __$$SubTripModelImplCopyWithImpl<_$SubTripModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubTripModelImplToJson(
      this,
    );
  }
}

abstract class _SubTripModel implements SubTripModel {
  factory _SubTripModel(
      {@HiveField(0) required final String? truckNumber,
      @HiveField(1) required final String truckId,
      @HiveField(2) required final String? tripId,
      @HiveField(3) required final String? material,
      @HiveField(4) required final double? quantity,
      @HiveField(5) required final String? status,
      @HiveField(6) required final int? start,
      @HiveField(7) required final String? fromAddress,
      @HiveField(8) required final String? toAddress,
      @HiveField(9) required final String? fromDate,
      @HiveField(10) required final String? toDate,
      @HiveField(11) required final int? tripType,
      @HiveField(12) required final List<LocationModel>? fromLocations,
      @HiveField(13) required final List<LocationModel>? toLocations,
      @HiveField(14) required final bool? isConverted}) = _$SubTripModelImpl;

  factory _SubTripModel.fromJson(Map<String, dynamic> json) =
      _$SubTripModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get truckNumber;
  @override
  @HiveField(1)
  String get truckId;
  @override
  @HiveField(2)
  String? get tripId;
  @override
  @HiveField(3)
  String? get material;
  @override
  @HiveField(4)
  double? get quantity;
  @override
  @HiveField(5)
  String? get status;
  @override
  @HiveField(6)
  int? get start;
  @override
  @HiveField(7)
  String? get fromAddress;
  @override
  @HiveField(8)
  String? get toAddress;
  @override
  @HiveField(9)
  String? get fromDate;
  @override
  @HiveField(10)
  String? get toDate;
  @override
  @HiveField(11)
  int? get tripType;
  @override
  @HiveField(12)
  List<LocationModel>? get fromLocations;
  @override
  @HiveField(13)
  List<LocationModel>? get toLocations;
  @override
  @HiveField(14)
  bool? get isConverted;

  /// Create a copy of SubTripModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubTripModelImplCopyWith<_$SubTripModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

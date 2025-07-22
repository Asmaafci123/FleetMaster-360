// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) {
  return _LocationModel.fromJson(json);
}

/// @nodoc
mixin _$LocationModel {
  @HiveField(0)
  int? get tripLocationId => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get customerName => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get customerPhoneNumber => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get recipientName => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get recipientPhoneNumber => throw _privateConstructorUsedError;
  @HiveField(5)
  bool? get locationStatus => throw _privateConstructorUsedError;
  @HiveField(6)
  String? get address => throw _privateConstructorUsedError;
  @HiveField(7)
  String? get materialType => throw _privateConstructorUsedError;
  @HiveField(8)
  double? get lat => throw _privateConstructorUsedError;
  @HiveField(9)
  double? get lng => throw _privateConstructorUsedError;
  @HiveField(10)
  double? get qty => throw _privateConstructorUsedError;
  @HiveField(11)
  double? get remainqty => throw _privateConstructorUsedError;
  @HiveField(12)
  int? get locationType => throw _privateConstructorUsedError;
  @HiveField(13)
  bool? get arrivalFlag => throw _privateConstructorUsedError;

  /// Serializes this LocationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationModelCopyWith<LocationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationModelCopyWith<$Res> {
  factory $LocationModelCopyWith(
          LocationModel value, $Res Function(LocationModel) then) =
      _$LocationModelCopyWithImpl<$Res, LocationModel>;
  @useResult
  $Res call(
      {@HiveField(0) int? tripLocationId,
      @HiveField(1) String? customerName,
      @HiveField(2) String? customerPhoneNumber,
      @HiveField(3) String? recipientName,
      @HiveField(4) String? recipientPhoneNumber,
      @HiveField(5) bool? locationStatus,
      @HiveField(6) String? address,
      @HiveField(7) String? materialType,
      @HiveField(8) double? lat,
      @HiveField(9) double? lng,
      @HiveField(10) double? qty,
      @HiveField(11) double? remainqty,
      @HiveField(12) int? locationType,
      @HiveField(13) bool? arrivalFlag});
}

/// @nodoc
class _$LocationModelCopyWithImpl<$Res, $Val extends LocationModel>
    implements $LocationModelCopyWith<$Res> {
  _$LocationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tripLocationId = freezed,
    Object? customerName = freezed,
    Object? customerPhoneNumber = freezed,
    Object? recipientName = freezed,
    Object? recipientPhoneNumber = freezed,
    Object? locationStatus = freezed,
    Object? address = freezed,
    Object? materialType = freezed,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? qty = freezed,
    Object? remainqty = freezed,
    Object? locationType = freezed,
    Object? arrivalFlag = freezed,
  }) {
    return _then(_value.copyWith(
      tripLocationId: freezed == tripLocationId
          ? _value.tripLocationId
          : tripLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      customerName: freezed == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String?,
      customerPhoneNumber: freezed == customerPhoneNumber
          ? _value.customerPhoneNumber
          : customerPhoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      recipientName: freezed == recipientName
          ? _value.recipientName
          : recipientName // ignore: cast_nullable_to_non_nullable
              as String?,
      recipientPhoneNumber: freezed == recipientPhoneNumber
          ? _value.recipientPhoneNumber
          : recipientPhoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      locationStatus: freezed == locationStatus
          ? _value.locationStatus
          : locationStatus // ignore: cast_nullable_to_non_nullable
              as bool?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      materialType: freezed == materialType
          ? _value.materialType
          : materialType // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double?,
      qty: freezed == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as double?,
      remainqty: freezed == remainqty
          ? _value.remainqty
          : remainqty // ignore: cast_nullable_to_non_nullable
              as double?,
      locationType: freezed == locationType
          ? _value.locationType
          : locationType // ignore: cast_nullable_to_non_nullable
              as int?,
      arrivalFlag: freezed == arrivalFlag
          ? _value.arrivalFlag
          : arrivalFlag // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocationModelImplCopyWith<$Res>
    implements $LocationModelCopyWith<$Res> {
  factory _$$LocationModelImplCopyWith(
          _$LocationModelImpl value, $Res Function(_$LocationModelImpl) then) =
      __$$LocationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int? tripLocationId,
      @HiveField(1) String? customerName,
      @HiveField(2) String? customerPhoneNumber,
      @HiveField(3) String? recipientName,
      @HiveField(4) String? recipientPhoneNumber,
      @HiveField(5) bool? locationStatus,
      @HiveField(6) String? address,
      @HiveField(7) String? materialType,
      @HiveField(8) double? lat,
      @HiveField(9) double? lng,
      @HiveField(10) double? qty,
      @HiveField(11) double? remainqty,
      @HiveField(12) int? locationType,
      @HiveField(13) bool? arrivalFlag});
}

/// @nodoc
class __$$LocationModelImplCopyWithImpl<$Res>
    extends _$LocationModelCopyWithImpl<$Res, _$LocationModelImpl>
    implements _$$LocationModelImplCopyWith<$Res> {
  __$$LocationModelImplCopyWithImpl(
      _$LocationModelImpl _value, $Res Function(_$LocationModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tripLocationId = freezed,
    Object? customerName = freezed,
    Object? customerPhoneNumber = freezed,
    Object? recipientName = freezed,
    Object? recipientPhoneNumber = freezed,
    Object? locationStatus = freezed,
    Object? address = freezed,
    Object? materialType = freezed,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? qty = freezed,
    Object? remainqty = freezed,
    Object? locationType = freezed,
    Object? arrivalFlag = freezed,
  }) {
    return _then(_$LocationModelImpl(
      tripLocationId: freezed == tripLocationId
          ? _value.tripLocationId
          : tripLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      customerName: freezed == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String?,
      customerPhoneNumber: freezed == customerPhoneNumber
          ? _value.customerPhoneNumber
          : customerPhoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      recipientName: freezed == recipientName
          ? _value.recipientName
          : recipientName // ignore: cast_nullable_to_non_nullable
              as String?,
      recipientPhoneNumber: freezed == recipientPhoneNumber
          ? _value.recipientPhoneNumber
          : recipientPhoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      locationStatus: freezed == locationStatus
          ? _value.locationStatus
          : locationStatus // ignore: cast_nullable_to_non_nullable
              as bool?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      materialType: freezed == materialType
          ? _value.materialType
          : materialType // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double?,
      qty: freezed == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as double?,
      remainqty: freezed == remainqty
          ? _value.remainqty
          : remainqty // ignore: cast_nullable_to_non_nullable
              as double?,
      locationType: freezed == locationType
          ? _value.locationType
          : locationType // ignore: cast_nullable_to_non_nullable
              as int?,
      arrivalFlag: freezed == arrivalFlag
          ? _value.arrivalFlag
          : arrivalFlag // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationModelImpl implements _LocationModel {
  _$LocationModelImpl(
      {@HiveField(0) required this.tripLocationId,
      @HiveField(1) required this.customerName,
      @HiveField(2) required this.customerPhoneNumber,
      @HiveField(3) required this.recipientName,
      @HiveField(4) required this.recipientPhoneNumber,
      @HiveField(5) required this.locationStatus,
      @HiveField(6) required this.address,
      @HiveField(7) required this.materialType,
      @HiveField(8) required this.lat,
      @HiveField(9) required this.lng,
      @HiveField(10) required this.qty,
      @HiveField(11) required this.remainqty,
      @HiveField(12) required this.locationType,
      @HiveField(13) required this.arrivalFlag});

  factory _$LocationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationModelImplFromJson(json);

  @override
  @HiveField(0)
  final int? tripLocationId;
  @override
  @HiveField(1)
  final String? customerName;
  @override
  @HiveField(2)
  final String? customerPhoneNumber;
  @override
  @HiveField(3)
  final String? recipientName;
  @override
  @HiveField(4)
  final String? recipientPhoneNumber;
  @override
  @HiveField(5)
  final bool? locationStatus;
  @override
  @HiveField(6)
  final String? address;
  @override
  @HiveField(7)
  final String? materialType;
  @override
  @HiveField(8)
  final double? lat;
  @override
  @HiveField(9)
  final double? lng;
  @override
  @HiveField(10)
  final double? qty;
  @override
  @HiveField(11)
  final double? remainqty;
  @override
  @HiveField(12)
  final int? locationType;
  @override
  @HiveField(13)
  final bool? arrivalFlag;

  @override
  String toString() {
    return 'LocationModel(tripLocationId: $tripLocationId, customerName: $customerName, customerPhoneNumber: $customerPhoneNumber, recipientName: $recipientName, recipientPhoneNumber: $recipientPhoneNumber, locationStatus: $locationStatus, address: $address, materialType: $materialType, lat: $lat, lng: $lng, qty: $qty, remainqty: $remainqty, locationType: $locationType, arrivalFlag: $arrivalFlag)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationModelImpl &&
            (identical(other.tripLocationId, tripLocationId) ||
                other.tripLocationId == tripLocationId) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.customerPhoneNumber, customerPhoneNumber) ||
                other.customerPhoneNumber == customerPhoneNumber) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.recipientPhoneNumber, recipientPhoneNumber) ||
                other.recipientPhoneNumber == recipientPhoneNumber) &&
            (identical(other.locationStatus, locationStatus) ||
                other.locationStatus == locationStatus) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.materialType, materialType) ||
                other.materialType == materialType) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.qty, qty) || other.qty == qty) &&
            (identical(other.remainqty, remainqty) ||
                other.remainqty == remainqty) &&
            (identical(other.locationType, locationType) ||
                other.locationType == locationType) &&
            (identical(other.arrivalFlag, arrivalFlag) ||
                other.arrivalFlag == arrivalFlag));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      tripLocationId,
      customerName,
      customerPhoneNumber,
      recipientName,
      recipientPhoneNumber,
      locationStatus,
      address,
      materialType,
      lat,
      lng,
      qty,
      remainqty,
      locationType,
      arrivalFlag);

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationModelImplCopyWith<_$LocationModelImpl> get copyWith =>
      __$$LocationModelImplCopyWithImpl<_$LocationModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationModelImplToJson(
      this,
    );
  }
}

abstract class _LocationModel implements LocationModel {
  factory _LocationModel(
      {@HiveField(0) required final int? tripLocationId,
      @HiveField(1) required final String? customerName,
      @HiveField(2) required final String? customerPhoneNumber,
      @HiveField(3) required final String? recipientName,
      @HiveField(4) required final String? recipientPhoneNumber,
      @HiveField(5) required final bool? locationStatus,
      @HiveField(6) required final String? address,
      @HiveField(7) required final String? materialType,
      @HiveField(8) required final double? lat,
      @HiveField(9) required final double? lng,
      @HiveField(10) required final double? qty,
      @HiveField(11) required final double? remainqty,
      @HiveField(12) required final int? locationType,
      @HiveField(13) required final bool? arrivalFlag}) = _$LocationModelImpl;

  factory _LocationModel.fromJson(Map<String, dynamic> json) =
      _$LocationModelImpl.fromJson;

  @override
  @HiveField(0)
  int? get tripLocationId;
  @override
  @HiveField(1)
  String? get customerName;
  @override
  @HiveField(2)
  String? get customerPhoneNumber;
  @override
  @HiveField(3)
  String? get recipientName;
  @override
  @HiveField(4)
  String? get recipientPhoneNumber;
  @override
  @HiveField(5)
  bool? get locationStatus;
  @override
  @HiveField(6)
  String? get address;
  @override
  @HiveField(7)
  String? get materialType;
  @override
  @HiveField(8)
  double? get lat;
  @override
  @HiveField(9)
  double? get lng;
  @override
  @HiveField(10)
  double? get qty;
  @override
  @HiveField(11)
  double? get remainqty;
  @override
  @HiveField(12)
  int? get locationType;
  @override
  @HiveField(13)
  bool? get arrivalFlag;

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationModelImplCopyWith<_$LocationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

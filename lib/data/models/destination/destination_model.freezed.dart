// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'destination_model.dart';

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
  String? get customerName => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get customerPhoneNumber => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get recipientName => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get recipientPhoneNumber => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get status => throw _privateConstructorUsedError;
  @HiveField(5)
  String? get from => throw _privateConstructorUsedError;
  @HiveField(6)
  String? get to => throw _privateConstructorUsedError;
  @HiveField(7)
  String? get dateFrom => throw _privateConstructorUsedError;
  @HiveField(8)
  String? get dateTo => throw _privateConstructorUsedError;
  @HiveField(9)
  double? get latFrom => throw _privateConstructorUsedError;
  @HiveField(10)
  double? get latTo => throw _privateConstructorUsedError;
  @HiveField(11)
  double? get qty => throw _privateConstructorUsedError;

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
      {@HiveField(0) String? customerName,
      @HiveField(1) String? customerPhoneNumber,
      @HiveField(2) String? recipientName,
      @HiveField(3) String? recipientPhoneNumber,
      @HiveField(4) String? status,
      @HiveField(5) String? from,
      @HiveField(6) String? to,
      @HiveField(7) String? dateFrom,
      @HiveField(8) String? dateTo,
      @HiveField(9) double? latFrom,
      @HiveField(10) double? latTo,
      @HiveField(11) double? qty});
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
    Object? customerName = freezed,
    Object? customerPhoneNumber = freezed,
    Object? recipientName = freezed,
    Object? recipientPhoneNumber = freezed,
    Object? status = freezed,
    Object? from = freezed,
    Object? to = freezed,
    Object? dateFrom = freezed,
    Object? dateTo = freezed,
    Object? latFrom = freezed,
    Object? latTo = freezed,
    Object? qty = freezed,
  }) {
    return _then(_value.copyWith(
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
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as String?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as String?,
      dateFrom: freezed == dateFrom
          ? _value.dateFrom
          : dateFrom // ignore: cast_nullable_to_non_nullable
              as String?,
      dateTo: freezed == dateTo
          ? _value.dateTo
          : dateTo // ignore: cast_nullable_to_non_nullable
              as String?,
      latFrom: freezed == latFrom
          ? _value.latFrom
          : latFrom // ignore: cast_nullable_to_non_nullable
              as double?,
      latTo: freezed == latTo
          ? _value.latTo
          : latTo // ignore: cast_nullable_to_non_nullable
              as double?,
      qty: freezed == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as double?,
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
      {@HiveField(0) String? customerName,
      @HiveField(1) String? customerPhoneNumber,
      @HiveField(2) String? recipientName,
      @HiveField(3) String? recipientPhoneNumber,
      @HiveField(4) String? status,
      @HiveField(5) String? from,
      @HiveField(6) String? to,
      @HiveField(7) String? dateFrom,
      @HiveField(8) String? dateTo,
      @HiveField(9) double? latFrom,
      @HiveField(10) double? latTo,
      @HiveField(11) double? qty});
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
    Object? customerName = freezed,
    Object? customerPhoneNumber = freezed,
    Object? recipientName = freezed,
    Object? recipientPhoneNumber = freezed,
    Object? status = freezed,
    Object? from = freezed,
    Object? to = freezed,
    Object? dateFrom = freezed,
    Object? dateTo = freezed,
    Object? latFrom = freezed,
    Object? latTo = freezed,
    Object? qty = freezed,
  }) {
    return _then(_$LocationModelImpl(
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
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as String?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as String?,
      dateFrom: freezed == dateFrom
          ? _value.dateFrom
          : dateFrom // ignore: cast_nullable_to_non_nullable
              as String?,
      dateTo: freezed == dateTo
          ? _value.dateTo
          : dateTo // ignore: cast_nullable_to_non_nullable
              as String?,
      latFrom: freezed == latFrom
          ? _value.latFrom
          : latFrom // ignore: cast_nullable_to_non_nullable
              as double?,
      latTo: freezed == latTo
          ? _value.latTo
          : latTo // ignore: cast_nullable_to_non_nullable
              as double?,
      qty: freezed == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationModelImpl implements _LocationModel {
  _$LocationModelImpl(
      {@HiveField(0) required this.customerName,
      @HiveField(1) required this.customerPhoneNumber,
      @HiveField(2) required this.recipientName,
      @HiveField(3) required this.recipientPhoneNumber,
      @HiveField(4) required this.status,
      @HiveField(5) required this.from,
      @HiveField(6) required this.to,
      @HiveField(7) required this.dateFrom,
      @HiveField(8) required this.dateTo,
      @HiveField(9) required this.latFrom,
      @HiveField(10) required this.latTo,
      @HiveField(11) required this.qty});

  factory _$LocationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? customerName;
  @override
  @HiveField(1)
  final String? customerPhoneNumber;
  @override
  @HiveField(2)
  final String? recipientName;
  @override
  @HiveField(3)
  final String? recipientPhoneNumber;
  @override
  @HiveField(4)
  final String? status;
  @override
  @HiveField(5)
  final String? from;
  @override
  @HiveField(6)
  final String? to;
  @override
  @HiveField(7)
  final String? dateFrom;
  @override
  @HiveField(8)
  final String? dateTo;
  @override
  @HiveField(9)
  final double? latFrom;
  @override
  @HiveField(10)
  final double? latTo;
  @override
  @HiveField(11)
  final double? qty;

  @override
  String toString() {
    return 'LocationModel(customerName: $customerName, customerPhoneNumber: $customerPhoneNumber, recipientName: $recipientName, recipientPhoneNumber: $recipientPhoneNumber, status: $status, from: $from, to: $to, dateFrom: $dateFrom, dateTo: $dateTo, latFrom: $latFrom, latTo: $latTo, qty: $qty)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationModelImpl &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.customerPhoneNumber, customerPhoneNumber) ||
                other.customerPhoneNumber == customerPhoneNumber) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.recipientPhoneNumber, recipientPhoneNumber) ||
                other.recipientPhoneNumber == recipientPhoneNumber) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.dateFrom, dateFrom) ||
                other.dateFrom == dateFrom) &&
            (identical(other.dateTo, dateTo) || other.dateTo == dateTo) &&
            (identical(other.latFrom, latFrom) || other.latFrom == latFrom) &&
            (identical(other.latTo, latTo) || other.latTo == latTo) &&
            (identical(other.qty, qty) || other.qty == qty));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      customerName,
      customerPhoneNumber,
      recipientName,
      recipientPhoneNumber,
      status,
      from,
      to,
      dateFrom,
      dateTo,
      latFrom,
      latTo,
      qty);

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
      {@HiveField(0) required final String? customerName,
      @HiveField(1) required final String? customerPhoneNumber,
      @HiveField(2) required final String? recipientName,
      @HiveField(3) required final String? recipientPhoneNumber,
      @HiveField(4) required final String? status,
      @HiveField(5) required final String? from,
      @HiveField(6) required final String? to,
      @HiveField(7) required final String? dateFrom,
      @HiveField(8) required final String? dateTo,
      @HiveField(9) required final double? latFrom,
      @HiveField(10) required final double? latTo,
      @HiveField(11) required final double? qty}) = _$LocationModelImpl;

  factory _LocationModel.fromJson(Map<String, dynamic> json) =
      _$LocationModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get customerName;
  @override
  @HiveField(1)
  String? get customerPhoneNumber;
  @override
  @HiveField(2)
  String? get recipientName;
  @override
  @HiveField(3)
  String? get recipientPhoneNumber;
  @override
  @HiveField(4)
  String? get status;
  @override
  @HiveField(5)
  String? get from;
  @override
  @HiveField(6)
  String? get to;
  @override
  @HiveField(7)
  String? get dateFrom;
  @override
  @HiveField(8)
  String? get dateTo;
  @override
  @HiveField(9)
  double? get latFrom;
  @override
  @HiveField(10)
  double? get latTo;
  @override
  @HiveField(11)
  double? get qty;

  /// Create a copy of LocationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationModelImplCopyWith<_$LocationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

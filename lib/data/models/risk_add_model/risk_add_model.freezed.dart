// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'risk_add_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RiskAddModel _$RiskAddModelFromJson(Map<String, dynamic> json) {
  return _RiskAddModel.fromJson(json);
}

/// @nodoc
mixin _$RiskAddModel {
  @HiveField(0)
  int? get risk_ID => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get risk_En => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get risk_Ar => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get lat => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get long => throw _privateConstructorUsedError;
  @HiveField(5)
  double? get distance => throw _privateConstructorUsedError;
  @HiveField(6)
  String? get comment => throw _privateConstructorUsedError;
  @HiveField(7)
  String? get riskLevel => throw _privateConstructorUsedError;
  @HiveField(8)
  String? get status => throw _privateConstructorUsedError;
  @HiveField(9)
  String? get mobileNumber => throw _privateConstructorUsedError;
  @HiveField(10)
  String? get shipment_Id => throw _privateConstructorUsedError;
  @HiveField(11)
  String? get country => throw _privateConstructorUsedError;
  @HiveField(12)
  String? get company => throw _privateConstructorUsedError;

  /// Serializes this RiskAddModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiskAddModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiskAddModelCopyWith<RiskAddModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiskAddModelCopyWith<$Res> {
  factory $RiskAddModelCopyWith(
          RiskAddModel value, $Res Function(RiskAddModel) then) =
      _$RiskAddModelCopyWithImpl<$Res, RiskAddModel>;
  @useResult
  $Res call(
      {@HiveField(0) int? risk_ID,
      @HiveField(1) String? risk_En,
      @HiveField(2) String? risk_Ar,
      @HiveField(3) String? lat,
      @HiveField(4) String? long,
      @HiveField(5) double? distance,
      @HiveField(6) String? comment,
      @HiveField(7) String? riskLevel,
      @HiveField(8) String? status,
      @HiveField(9) String? mobileNumber,
      @HiveField(10) String? shipment_Id,
      @HiveField(11) String? country,
      @HiveField(12) String? company});
}

/// @nodoc
class _$RiskAddModelCopyWithImpl<$Res, $Val extends RiskAddModel>
    implements $RiskAddModelCopyWith<$Res> {
  _$RiskAddModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiskAddModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? risk_ID = freezed,
    Object? risk_En = freezed,
    Object? risk_Ar = freezed,
    Object? lat = freezed,
    Object? long = freezed,
    Object? distance = freezed,
    Object? comment = freezed,
    Object? riskLevel = freezed,
    Object? status = freezed,
    Object? mobileNumber = freezed,
    Object? shipment_Id = freezed,
    Object? country = freezed,
    Object? company = freezed,
  }) {
    return _then(_value.copyWith(
      risk_ID: freezed == risk_ID
          ? _value.risk_ID
          : risk_ID // ignore: cast_nullable_to_non_nullable
              as int?,
      risk_En: freezed == risk_En
          ? _value.risk_En
          : risk_En // ignore: cast_nullable_to_non_nullable
              as String?,
      risk_Ar: freezed == risk_Ar
          ? _value.risk_Ar
          : risk_Ar // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      long: freezed == long
          ? _value.long
          : long // ignore: cast_nullable_to_non_nullable
              as String?,
      distance: freezed == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double?,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      riskLevel: freezed == riskLevel
          ? _value.riskLevel
          : riskLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      mobileNumber: freezed == mobileNumber
          ? _value.mobileNumber
          : mobileNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      shipment_Id: freezed == shipment_Id
          ? _value.shipment_Id
          : shipment_Id // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      company: freezed == company
          ? _value.company
          : company // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RiskAddModelImplCopyWith<$Res>
    implements $RiskAddModelCopyWith<$Res> {
  factory _$$RiskAddModelImplCopyWith(
          _$RiskAddModelImpl value, $Res Function(_$RiskAddModelImpl) then) =
      __$$RiskAddModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int? risk_ID,
      @HiveField(1) String? risk_En,
      @HiveField(2) String? risk_Ar,
      @HiveField(3) String? lat,
      @HiveField(4) String? long,
      @HiveField(5) double? distance,
      @HiveField(6) String? comment,
      @HiveField(7) String? riskLevel,
      @HiveField(8) String? status,
      @HiveField(9) String? mobileNumber,
      @HiveField(10) String? shipment_Id,
      @HiveField(11) String? country,
      @HiveField(12) String? company});
}

/// @nodoc
class __$$RiskAddModelImplCopyWithImpl<$Res>
    extends _$RiskAddModelCopyWithImpl<$Res, _$RiskAddModelImpl>
    implements _$$RiskAddModelImplCopyWith<$Res> {
  __$$RiskAddModelImplCopyWithImpl(
      _$RiskAddModelImpl _value, $Res Function(_$RiskAddModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RiskAddModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? risk_ID = freezed,
    Object? risk_En = freezed,
    Object? risk_Ar = freezed,
    Object? lat = freezed,
    Object? long = freezed,
    Object? distance = freezed,
    Object? comment = freezed,
    Object? riskLevel = freezed,
    Object? status = freezed,
    Object? mobileNumber = freezed,
    Object? shipment_Id = freezed,
    Object? country = freezed,
    Object? company = freezed,
  }) {
    return _then(_$RiskAddModelImpl(
      risk_ID: freezed == risk_ID
          ? _value.risk_ID
          : risk_ID // ignore: cast_nullable_to_non_nullable
              as int?,
      risk_En: freezed == risk_En
          ? _value.risk_En
          : risk_En // ignore: cast_nullable_to_non_nullable
              as String?,
      risk_Ar: freezed == risk_Ar
          ? _value.risk_Ar
          : risk_Ar // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      long: freezed == long
          ? _value.long
          : long // ignore: cast_nullable_to_non_nullable
              as String?,
      distance: freezed == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double?,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      riskLevel: freezed == riskLevel
          ? _value.riskLevel
          : riskLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      mobileNumber: freezed == mobileNumber
          ? _value.mobileNumber
          : mobileNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      shipment_Id: freezed == shipment_Id
          ? _value.shipment_Id
          : shipment_Id // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      company: freezed == company
          ? _value.company
          : company // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RiskAddModelImpl implements _RiskAddModel {
  _$RiskAddModelImpl(
      {@HiveField(0) this.risk_ID,
      @HiveField(1) this.risk_En,
      @HiveField(2) this.risk_Ar,
      @HiveField(3) this.lat,
      @HiveField(4) this.long,
      @HiveField(5) this.distance,
      @HiveField(6) this.comment,
      @HiveField(7) this.riskLevel,
      @HiveField(8) this.status,
      @HiveField(9) this.mobileNumber,
      @HiveField(10) this.shipment_Id,
      @HiveField(11) this.country,
      @HiveField(12) this.company});

  factory _$RiskAddModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiskAddModelImplFromJson(json);

  @override
  @HiveField(0)
  final int? risk_ID;
  @override
  @HiveField(1)
  final String? risk_En;
  @override
  @HiveField(2)
  final String? risk_Ar;
  @override
  @HiveField(3)
  final String? lat;
  @override
  @HiveField(4)
  final String? long;
  @override
  @HiveField(5)
  final double? distance;
  @override
  @HiveField(6)
  final String? comment;
  @override
  @HiveField(7)
  final String? riskLevel;
  @override
  @HiveField(8)
  final String? status;
  @override
  @HiveField(9)
  final String? mobileNumber;
  @override
  @HiveField(10)
  final String? shipment_Id;
  @override
  @HiveField(11)
  final String? country;
  @override
  @HiveField(12)
  final String? company;

  @override
  String toString() {
    return 'RiskAddModel(risk_ID: $risk_ID, risk_En: $risk_En, risk_Ar: $risk_Ar, lat: $lat, long: $long, distance: $distance, comment: $comment, riskLevel: $riskLevel, status: $status, mobileNumber: $mobileNumber, shipment_Id: $shipment_Id, country: $country, company: $company)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiskAddModelImpl &&
            (identical(other.risk_ID, risk_ID) || other.risk_ID == risk_ID) &&
            (identical(other.risk_En, risk_En) || other.risk_En == risk_En) &&
            (identical(other.risk_Ar, risk_Ar) || other.risk_Ar == risk_Ar) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.long, long) || other.long == long) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.riskLevel, riskLevel) ||
                other.riskLevel == riskLevel) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.mobileNumber, mobileNumber) ||
                other.mobileNumber == mobileNumber) &&
            (identical(other.shipment_Id, shipment_Id) ||
                other.shipment_Id == shipment_Id) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.company, company) || other.company == company));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      risk_ID,
      risk_En,
      risk_Ar,
      lat,
      long,
      distance,
      comment,
      riskLevel,
      status,
      mobileNumber,
      shipment_Id,
      country,
      company);

  /// Create a copy of RiskAddModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiskAddModelImplCopyWith<_$RiskAddModelImpl> get copyWith =>
      __$$RiskAddModelImplCopyWithImpl<_$RiskAddModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiskAddModelImplToJson(
      this,
    );
  }
}

abstract class _RiskAddModel implements RiskAddModel {
  factory _RiskAddModel(
      {@HiveField(0) final int? risk_ID,
      @HiveField(1) final String? risk_En,
      @HiveField(2) final String? risk_Ar,
      @HiveField(3) final String? lat,
      @HiveField(4) final String? long,
      @HiveField(5) final double? distance,
      @HiveField(6) final String? comment,
      @HiveField(7) final String? riskLevel,
      @HiveField(8) final String? status,
      @HiveField(9) final String? mobileNumber,
      @HiveField(10) final String? shipment_Id,
      @HiveField(11) final String? country,
      @HiveField(12) final String? company}) = _$RiskAddModelImpl;

  factory _RiskAddModel.fromJson(Map<String, dynamic> json) =
      _$RiskAddModelImpl.fromJson;

  @override
  @HiveField(0)
  int? get risk_ID;
  @override
  @HiveField(1)
  String? get risk_En;
  @override
  @HiveField(2)
  String? get risk_Ar;
  @override
  @HiveField(3)
  String? get lat;
  @override
  @HiveField(4)
  String? get long;
  @override
  @HiveField(5)
  double? get distance;
  @override
  @HiveField(6)
  String? get comment;
  @override
  @HiveField(7)
  String? get riskLevel;
  @override
  @HiveField(8)
  String? get status;
  @override
  @HiveField(9)
  String? get mobileNumber;
  @override
  @HiveField(10)
  String? get shipment_Id;
  @override
  @HiveField(11)
  String? get country;
  @override
  @HiveField(12)
  String? get company;

  /// Create a copy of RiskAddModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiskAddModelImplCopyWith<_$RiskAddModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

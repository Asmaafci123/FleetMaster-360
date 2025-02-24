// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'risk_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RiskModel _$RiskModelFromJson(Map<String, dynamic> json) {
  return _RiskModel.fromJson(json);
}

/// @nodoc
mixin _$RiskModel {
  @HiveField(0)
  int? get risk_ID => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get risk_EN => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get risk_AR => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get lat => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get long => throw _privateConstructorUsedError;
  @HiveField(5)
  int? get done => throw _privateConstructorUsedError;
  @HiveField(6)
  double? get distance => throw _privateConstructorUsedError;
  @HiveField(7)
  dynamic get active => throw _privateConstructorUsedError;
  @HiveField(8)
  String? get comment => throw _privateConstructorUsedError;
  @HiveField(8)
  String? get riskLevel => throw _privateConstructorUsedError;

  /// Serializes this RiskModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiskModelCopyWith<RiskModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiskModelCopyWith<$Res> {
  factory $RiskModelCopyWith(RiskModel value, $Res Function(RiskModel) then) =
      _$RiskModelCopyWithImpl<$Res, RiskModel>;
  @useResult
  $Res call(
      {@HiveField(0) int? risk_ID,
      @HiveField(1) String? risk_EN,
      @HiveField(2) String? risk_AR,
      @HiveField(3) String? lat,
      @HiveField(4) String? long,
      @HiveField(5) int? done,
      @HiveField(6) double? distance,
      @HiveField(7) dynamic active,
      @HiveField(8) String? comment,
      @HiveField(8) String? riskLevel});
}

/// @nodoc
class _$RiskModelCopyWithImpl<$Res, $Val extends RiskModel>
    implements $RiskModelCopyWith<$Res> {
  _$RiskModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? risk_ID = freezed,
    Object? risk_EN = freezed,
    Object? risk_AR = freezed,
    Object? lat = freezed,
    Object? long = freezed,
    Object? done = freezed,
    Object? distance = freezed,
    Object? active = freezed,
    Object? comment = freezed,
    Object? riskLevel = freezed,
  }) {
    return _then(_value.copyWith(
      risk_ID: freezed == risk_ID
          ? _value.risk_ID
          : risk_ID // ignore: cast_nullable_to_non_nullable
              as int?,
      risk_EN: freezed == risk_EN
          ? _value.risk_EN
          : risk_EN // ignore: cast_nullable_to_non_nullable
              as String?,
      risk_AR: freezed == risk_AR
          ? _value.risk_AR
          : risk_AR // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      long: freezed == long
          ? _value.long
          : long // ignore: cast_nullable_to_non_nullable
              as String?,
      done: freezed == done
          ? _value.done
          : done // ignore: cast_nullable_to_non_nullable
              as int?,
      distance: freezed == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double?,
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as dynamic,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      riskLevel: freezed == riskLevel
          ? _value.riskLevel
          : riskLevel // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RiskModelImplCopyWith<$Res>
    implements $RiskModelCopyWith<$Res> {
  factory _$$RiskModelImplCopyWith(
          _$RiskModelImpl value, $Res Function(_$RiskModelImpl) then) =
      __$$RiskModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int? risk_ID,
      @HiveField(1) String? risk_EN,
      @HiveField(2) String? risk_AR,
      @HiveField(3) String? lat,
      @HiveField(4) String? long,
      @HiveField(5) int? done,
      @HiveField(6) double? distance,
      @HiveField(7) dynamic active,
      @HiveField(8) String? comment,
      @HiveField(8) String? riskLevel});
}

/// @nodoc
class __$$RiskModelImplCopyWithImpl<$Res>
    extends _$RiskModelCopyWithImpl<$Res, _$RiskModelImpl>
    implements _$$RiskModelImplCopyWith<$Res> {
  __$$RiskModelImplCopyWithImpl(
      _$RiskModelImpl _value, $Res Function(_$RiskModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RiskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? risk_ID = freezed,
    Object? risk_EN = freezed,
    Object? risk_AR = freezed,
    Object? lat = freezed,
    Object? long = freezed,
    Object? done = freezed,
    Object? distance = freezed,
    Object? active = freezed,
    Object? comment = freezed,
    Object? riskLevel = freezed,
  }) {
    return _then(_$RiskModelImpl(
      risk_ID: freezed == risk_ID
          ? _value.risk_ID
          : risk_ID // ignore: cast_nullable_to_non_nullable
              as int?,
      risk_EN: freezed == risk_EN
          ? _value.risk_EN
          : risk_EN // ignore: cast_nullable_to_non_nullable
              as String?,
      risk_AR: freezed == risk_AR
          ? _value.risk_AR
          : risk_AR // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      long: freezed == long
          ? _value.long
          : long // ignore: cast_nullable_to_non_nullable
              as String?,
      done: freezed == done
          ? _value.done
          : done // ignore: cast_nullable_to_non_nullable
              as int?,
      distance: freezed == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double?,
      active: freezed == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as dynamic,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
      riskLevel: freezed == riskLevel
          ? _value.riskLevel
          : riskLevel // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RiskModelImpl implements _RiskModel {
  _$RiskModelImpl(
      {@HiveField(0) this.risk_ID,
      @HiveField(1) this.risk_EN,
      @HiveField(2) this.risk_AR,
      @HiveField(3) this.lat,
      @HiveField(4) this.long,
      @HiveField(5) this.done,
      @HiveField(6) this.distance,
      @HiveField(7) this.active,
      @HiveField(8) this.comment,
      @HiveField(8) this.riskLevel});

  factory _$RiskModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiskModelImplFromJson(json);

  @override
  @HiveField(0)
  final int? risk_ID;
  @override
  @HiveField(1)
  final String? risk_EN;
  @override
  @HiveField(2)
  final String? risk_AR;
  @override
  @HiveField(3)
  final String? lat;
  @override
  @HiveField(4)
  final String? long;
  @override
  @HiveField(5)
  final int? done;
  @override
  @HiveField(6)
  final double? distance;
  @override
  @HiveField(7)
  final dynamic active;
  @override
  @HiveField(8)
  final String? comment;
  @override
  @HiveField(8)
  final String? riskLevel;

  @override
  String toString() {
    return 'RiskModel(risk_ID: $risk_ID, risk_EN: $risk_EN, risk_AR: $risk_AR, lat: $lat, long: $long, done: $done, distance: $distance, active: $active, comment: $comment, riskLevel: $riskLevel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiskModelImpl &&
            (identical(other.risk_ID, risk_ID) || other.risk_ID == risk_ID) &&
            (identical(other.risk_EN, risk_EN) || other.risk_EN == risk_EN) &&
            (identical(other.risk_AR, risk_AR) || other.risk_AR == risk_AR) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.long, long) || other.long == long) &&
            (identical(other.done, done) || other.done == done) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            const DeepCollectionEquality().equals(other.active, active) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.riskLevel, riskLevel) ||
                other.riskLevel == riskLevel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      risk_ID,
      risk_EN,
      risk_AR,
      lat,
      long,
      done,
      distance,
      const DeepCollectionEquality().hash(active),
      comment,
      riskLevel);

  /// Create a copy of RiskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiskModelImplCopyWith<_$RiskModelImpl> get copyWith =>
      __$$RiskModelImplCopyWithImpl<_$RiskModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiskModelImplToJson(
      this,
    );
  }
}

abstract class _RiskModel implements RiskModel {
  factory _RiskModel(
      {@HiveField(0) final int? risk_ID,
      @HiveField(1) final String? risk_EN,
      @HiveField(2) final String? risk_AR,
      @HiveField(3) final String? lat,
      @HiveField(4) final String? long,
      @HiveField(5) final int? done,
      @HiveField(6) final double? distance,
      @HiveField(7) final dynamic active,
      @HiveField(8) final String? comment,
      @HiveField(8) final String? riskLevel}) = _$RiskModelImpl;

  factory _RiskModel.fromJson(Map<String, dynamic> json) =
      _$RiskModelImpl.fromJson;

  @override
  @HiveField(0)
  int? get risk_ID;
  @override
  @HiveField(1)
  String? get risk_EN;
  @override
  @HiveField(2)
  String? get risk_AR;
  @override
  @HiveField(3)
  String? get lat;
  @override
  @HiveField(4)
  String? get long;
  @override
  @HiveField(5)
  int? get done;
  @override
  @HiveField(6)
  double? get distance;
  @override
  @HiveField(7)
  dynamic get active;
  @override
  @HiveField(8)
  String? get comment;
  @override
  @HiveField(8)
  String? get riskLevel;

  /// Create a copy of RiskModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiskModelImplCopyWith<_$RiskModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

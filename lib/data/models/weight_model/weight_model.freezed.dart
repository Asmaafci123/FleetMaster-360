// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weight_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WeightModel _$WeightModelFromJson(Map<String, dynamic> json) {
  return _WeightModel.fromJson(json);
}

/// @nodoc
mixin _$WeightModel {
  @HiveField(0)
  DateTime? get startTime => throw _privateConstructorUsedError;
  @HiveField(1)
  DateTime? get endTime => throw _privateConstructorUsedError;
  @HiveField(2)
  double? get weight => throw _privateConstructorUsedError;

  /// Serializes this WeightModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WeightModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeightModelCopyWith<WeightModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeightModelCopyWith<$Res> {
  factory $WeightModelCopyWith(
          WeightModel value, $Res Function(WeightModel) then) =
      _$WeightModelCopyWithImpl<$Res, WeightModel>;
  @useResult
  $Res call(
      {@HiveField(0) DateTime? startTime,
      @HiveField(1) DateTime? endTime,
      @HiveField(2) double? weight});
}

/// @nodoc
class _$WeightModelCopyWithImpl<$Res, $Val extends WeightModel>
    implements $WeightModelCopyWith<$Res> {
  _$WeightModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeightModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? weight = freezed,
  }) {
    return _then(_value.copyWith(
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WeightModelImplCopyWith<$Res>
    implements $WeightModelCopyWith<$Res> {
  factory _$$WeightModelImplCopyWith(
          _$WeightModelImpl value, $Res Function(_$WeightModelImpl) then) =
      __$$WeightModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) DateTime? startTime,
      @HiveField(1) DateTime? endTime,
      @HiveField(2) double? weight});
}

/// @nodoc
class __$$WeightModelImplCopyWithImpl<$Res>
    extends _$WeightModelCopyWithImpl<$Res, _$WeightModelImpl>
    implements _$$WeightModelImplCopyWith<$Res> {
  __$$WeightModelImplCopyWithImpl(
      _$WeightModelImpl _value, $Res Function(_$WeightModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WeightModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? weight = freezed,
  }) {
    return _then(_$WeightModelImpl(
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      weight: freezed == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WeightModelImpl implements _WeightModel {
  _$WeightModelImpl(
      {@HiveField(0) required this.startTime,
      @HiveField(1) required this.endTime,
      @HiveField(2) required this.weight});

  factory _$WeightModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeightModelImplFromJson(json);

  @override
  @HiveField(0)
  final DateTime? startTime;
  @override
  @HiveField(1)
  final DateTime? endTime;
  @override
  @HiveField(2)
  final double? weight;

  @override
  String toString() {
    return 'WeightModel(startTime: $startTime, endTime: $endTime, weight: $weight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeightModelImpl &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.weight, weight) || other.weight == weight));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startTime, endTime, weight);

  /// Create a copy of WeightModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeightModelImplCopyWith<_$WeightModelImpl> get copyWith =>
      __$$WeightModelImplCopyWithImpl<_$WeightModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WeightModelImplToJson(
      this,
    );
  }
}

abstract class _WeightModel implements WeightModel {
  factory _WeightModel(
      {@HiveField(0) required final DateTime? startTime,
      @HiveField(1) required final DateTime? endTime,
      @HiveField(2) required final double? weight}) = _$WeightModelImpl;

  factory _WeightModel.fromJson(Map<String, dynamic> json) =
      _$WeightModelImpl.fromJson;

  @override
  @HiveField(0)
  DateTime? get startTime;
  @override
  @HiveField(1)
  DateTime? get endTime;
  @override
  @HiveField(2)
  double? get weight;

  /// Create a copy of WeightModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeightModelImplCopyWith<_$WeightModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

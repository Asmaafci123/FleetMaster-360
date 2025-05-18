// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weight_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WeightDataModel _$WeightDataModelFromJson(Map<String, dynamic> json) {
  return _WeightDataModel.fromJson(json);
}

/// @nodoc
mixin _$WeightDataModel {
  @HiveField(0)
  WeightModel? get emptyWeight => throw _privateConstructorUsedError;
  @HiveField(1)
  WeightModel? get grossWeight => throw _privateConstructorUsedError;

  /// Serializes this WeightDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WeightDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeightDataModelCopyWith<WeightDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeightDataModelCopyWith<$Res> {
  factory $WeightDataModelCopyWith(
          WeightDataModel value, $Res Function(WeightDataModel) then) =
      _$WeightDataModelCopyWithImpl<$Res, WeightDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) WeightModel? emptyWeight,
      @HiveField(1) WeightModel? grossWeight});

  $WeightModelCopyWith<$Res>? get emptyWeight;
  $WeightModelCopyWith<$Res>? get grossWeight;
}

/// @nodoc
class _$WeightDataModelCopyWithImpl<$Res, $Val extends WeightDataModel>
    implements $WeightDataModelCopyWith<$Res> {
  _$WeightDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeightDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? emptyWeight = freezed,
    Object? grossWeight = freezed,
  }) {
    return _then(_value.copyWith(
      emptyWeight: freezed == emptyWeight
          ? _value.emptyWeight
          : emptyWeight // ignore: cast_nullable_to_non_nullable
              as WeightModel?,
      grossWeight: freezed == grossWeight
          ? _value.grossWeight
          : grossWeight // ignore: cast_nullable_to_non_nullable
              as WeightModel?,
    ) as $Val);
  }

  /// Create a copy of WeightDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WeightModelCopyWith<$Res>? get emptyWeight {
    if (_value.emptyWeight == null) {
      return null;
    }

    return $WeightModelCopyWith<$Res>(_value.emptyWeight!, (value) {
      return _then(_value.copyWith(emptyWeight: value) as $Val);
    });
  }

  /// Create a copy of WeightDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WeightModelCopyWith<$Res>? get grossWeight {
    if (_value.grossWeight == null) {
      return null;
    }

    return $WeightModelCopyWith<$Res>(_value.grossWeight!, (value) {
      return _then(_value.copyWith(grossWeight: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WeightDataModelImplCopyWith<$Res>
    implements $WeightDataModelCopyWith<$Res> {
  factory _$$WeightDataModelImplCopyWith(_$WeightDataModelImpl value,
          $Res Function(_$WeightDataModelImpl) then) =
      __$$WeightDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) WeightModel? emptyWeight,
      @HiveField(1) WeightModel? grossWeight});

  @override
  $WeightModelCopyWith<$Res>? get emptyWeight;
  @override
  $WeightModelCopyWith<$Res>? get grossWeight;
}

/// @nodoc
class __$$WeightDataModelImplCopyWithImpl<$Res>
    extends _$WeightDataModelCopyWithImpl<$Res, _$WeightDataModelImpl>
    implements _$$WeightDataModelImplCopyWith<$Res> {
  __$$WeightDataModelImplCopyWithImpl(
      _$WeightDataModelImpl _value, $Res Function(_$WeightDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WeightDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? emptyWeight = freezed,
    Object? grossWeight = freezed,
  }) {
    return _then(_$WeightDataModelImpl(
      emptyWeight: freezed == emptyWeight
          ? _value.emptyWeight
          : emptyWeight // ignore: cast_nullable_to_non_nullable
              as WeightModel?,
      grossWeight: freezed == grossWeight
          ? _value.grossWeight
          : grossWeight // ignore: cast_nullable_to_non_nullable
              as WeightModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WeightDataModelImpl implements _WeightDataModel {
  _$WeightDataModelImpl(
      {@HiveField(0) required this.emptyWeight,
      @HiveField(1) required this.grossWeight});

  factory _$WeightDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeightDataModelImplFromJson(json);

  @override
  @HiveField(0)
  final WeightModel? emptyWeight;
  @override
  @HiveField(1)
  final WeightModel? grossWeight;

  @override
  String toString() {
    return 'WeightDataModel(emptyWeight: $emptyWeight, grossWeight: $grossWeight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeightDataModelImpl &&
            (identical(other.emptyWeight, emptyWeight) ||
                other.emptyWeight == emptyWeight) &&
            (identical(other.grossWeight, grossWeight) ||
                other.grossWeight == grossWeight));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, emptyWeight, grossWeight);

  /// Create a copy of WeightDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeightDataModelImplCopyWith<_$WeightDataModelImpl> get copyWith =>
      __$$WeightDataModelImplCopyWithImpl<_$WeightDataModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WeightDataModelImplToJson(
      this,
    );
  }
}

abstract class _WeightDataModel implements WeightDataModel {
  factory _WeightDataModel(
          {@HiveField(0) required final WeightModel? emptyWeight,
          @HiveField(1) required final WeightModel? grossWeight}) =
      _$WeightDataModelImpl;

  factory _WeightDataModel.fromJson(Map<String, dynamic> json) =
      _$WeightDataModelImpl.fromJson;

  @override
  @HiveField(0)
  WeightModel? get emptyWeight;
  @override
  @HiveField(1)
  WeightModel? get grossWeight;

  /// Create a copy of WeightDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeightDataModelImplCopyWith<_$WeightDataModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

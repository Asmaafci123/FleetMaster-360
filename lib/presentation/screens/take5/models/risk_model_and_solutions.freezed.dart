// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'risk_model_and_solutions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RiskAndSolutionsModel _$RiskAndSolutionsModelFromJson(
    Map<String, dynamic> json) {
  return _RiskAndSolutionsModel.fromJson(json);
}

/// @nodoc
mixin _$RiskAndSolutionsModel {
  @HiveField(0)
  String get riskType => throw _privateConstructorUsedError;
  @HiveField(1)
  String get riskName => throw _privateConstructorUsedError;
  @HiveField(2)
  List<String> get riskSolutions => throw _privateConstructorUsedError;

  /// Serializes this RiskAndSolutionsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiskAndSolutionsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiskAndSolutionsModelCopyWith<RiskAndSolutionsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiskAndSolutionsModelCopyWith<$Res> {
  factory $RiskAndSolutionsModelCopyWith(RiskAndSolutionsModel value,
          $Res Function(RiskAndSolutionsModel) then) =
      _$RiskAndSolutionsModelCopyWithImpl<$Res, RiskAndSolutionsModel>;
  @useResult
  $Res call(
      {@HiveField(0) String riskType,
      @HiveField(1) String riskName,
      @HiveField(2) List<String> riskSolutions});
}

/// @nodoc
class _$RiskAndSolutionsModelCopyWithImpl<$Res,
        $Val extends RiskAndSolutionsModel>
    implements $RiskAndSolutionsModelCopyWith<$Res> {
  _$RiskAndSolutionsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiskAndSolutionsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? riskType = null,
    Object? riskName = null,
    Object? riskSolutions = null,
  }) {
    return _then(_value.copyWith(
      riskType: null == riskType
          ? _value.riskType
          : riskType // ignore: cast_nullable_to_non_nullable
              as String,
      riskName: null == riskName
          ? _value.riskName
          : riskName // ignore: cast_nullable_to_non_nullable
              as String,
      riskSolutions: null == riskSolutions
          ? _value.riskSolutions
          : riskSolutions // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RiskAndSolutionsModelImplCopyWith<$Res>
    implements $RiskAndSolutionsModelCopyWith<$Res> {
  factory _$$RiskAndSolutionsModelImplCopyWith(
          _$RiskAndSolutionsModelImpl value,
          $Res Function(_$RiskAndSolutionsModelImpl) then) =
      __$$RiskAndSolutionsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String riskType,
      @HiveField(1) String riskName,
      @HiveField(2) List<String> riskSolutions});
}

/// @nodoc
class __$$RiskAndSolutionsModelImplCopyWithImpl<$Res>
    extends _$RiskAndSolutionsModelCopyWithImpl<$Res,
        _$RiskAndSolutionsModelImpl>
    implements _$$RiskAndSolutionsModelImplCopyWith<$Res> {
  __$$RiskAndSolutionsModelImplCopyWithImpl(_$RiskAndSolutionsModelImpl _value,
      $Res Function(_$RiskAndSolutionsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RiskAndSolutionsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? riskType = null,
    Object? riskName = null,
    Object? riskSolutions = null,
  }) {
    return _then(_$RiskAndSolutionsModelImpl(
      riskType: null == riskType
          ? _value.riskType
          : riskType // ignore: cast_nullable_to_non_nullable
              as String,
      riskName: null == riskName
          ? _value.riskName
          : riskName // ignore: cast_nullable_to_non_nullable
              as String,
      riskSolutions: null == riskSolutions
          ? _value._riskSolutions
          : riskSolutions // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RiskAndSolutionsModelImpl implements _RiskAndSolutionsModel {
  _$RiskAndSolutionsModelImpl(
      {@HiveField(0) required this.riskType,
      @HiveField(1) required this.riskName,
      @HiveField(2) required final List<String> riskSolutions})
      : _riskSolutions = riskSolutions;

  factory _$RiskAndSolutionsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiskAndSolutionsModelImplFromJson(json);

  @override
  @HiveField(0)
  final String riskType;
  @override
  @HiveField(1)
  final String riskName;
  final List<String> _riskSolutions;
  @override
  @HiveField(2)
  List<String> get riskSolutions {
    if (_riskSolutions is EqualUnmodifiableListView) return _riskSolutions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_riskSolutions);
  }

  @override
  String toString() {
    return 'RiskAndSolutionsModel(riskType: $riskType, riskName: $riskName, riskSolutions: $riskSolutions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiskAndSolutionsModelImpl &&
            (identical(other.riskType, riskType) ||
                other.riskType == riskType) &&
            (identical(other.riskName, riskName) ||
                other.riskName == riskName) &&
            const DeepCollectionEquality()
                .equals(other._riskSolutions, _riskSolutions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, riskType, riskName,
      const DeepCollectionEquality().hash(_riskSolutions));

  /// Create a copy of RiskAndSolutionsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiskAndSolutionsModelImplCopyWith<_$RiskAndSolutionsModelImpl>
      get copyWith => __$$RiskAndSolutionsModelImplCopyWithImpl<
          _$RiskAndSolutionsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiskAndSolutionsModelImplToJson(
      this,
    );
  }
}

abstract class _RiskAndSolutionsModel implements RiskAndSolutionsModel {
  factory _RiskAndSolutionsModel(
          {@HiveField(0) required final String riskType,
          @HiveField(1) required final String riskName,
          @HiveField(2) required final List<String> riskSolutions}) =
      _$RiskAndSolutionsModelImpl;

  factory _RiskAndSolutionsModel.fromJson(Map<String, dynamic> json) =
      _$RiskAndSolutionsModelImpl.fromJson;

  @override
  @HiveField(0)
  String get riskType;
  @override
  @HiveField(1)
  String get riskName;
  @override
  @HiveField(2)
  List<String> get riskSolutions;

  /// Create a copy of RiskAndSolutionsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiskAndSolutionsModelImplCopyWith<_$RiskAndSolutionsModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

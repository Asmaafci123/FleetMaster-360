// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'take5_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Take5DataModel _$Take5DataModelFromJson(Map<String, dynamic> json) {
  return _Take5DataModel.fromJson(json);
}

/// @nodoc
mixin _$Take5DataModel {
  @HiveField(0)
  List<QuestionModel>? get stepOne => throw _privateConstructorUsedError;
  @HiveField(1)
  List<OnSiteRiskModel>? get onSiteRisks => throw _privateConstructorUsedError;
  @HiveField(2)
  LocationQtyDataModel? get locationQtyData =>
      throw _privateConstructorUsedError;
  @HiveField(3)
  List<QuestionModel>? get stepTwo => throw _privateConstructorUsedError;
  @HiveField(4)
  bool? get isConverted => throw _privateConstructorUsedError;

  /// Serializes this Take5DataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Take5DataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $Take5DataModelCopyWith<Take5DataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $Take5DataModelCopyWith<$Res> {
  factory $Take5DataModelCopyWith(
          Take5DataModel value, $Res Function(Take5DataModel) then) =
      _$Take5DataModelCopyWithImpl<$Res, Take5DataModel>;
  @useResult
  $Res call(
      {@HiveField(0) List<QuestionModel>? stepOne,
      @HiveField(1) List<OnSiteRiskModel>? onSiteRisks,
      @HiveField(2) LocationQtyDataModel? locationQtyData,
      @HiveField(3) List<QuestionModel>? stepTwo,
      @HiveField(4) bool? isConverted});

  $LocationQtyDataModelCopyWith<$Res>? get locationQtyData;
}

/// @nodoc
class _$Take5DataModelCopyWithImpl<$Res, $Val extends Take5DataModel>
    implements $Take5DataModelCopyWith<$Res> {
  _$Take5DataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Take5DataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stepOne = freezed,
    Object? onSiteRisks = freezed,
    Object? locationQtyData = freezed,
    Object? stepTwo = freezed,
    Object? isConverted = freezed,
  }) {
    return _then(_value.copyWith(
      stepOne: freezed == stepOne
          ? _value.stepOne
          : stepOne // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>?,
      onSiteRisks: freezed == onSiteRisks
          ? _value.onSiteRisks
          : onSiteRisks // ignore: cast_nullable_to_non_nullable
              as List<OnSiteRiskModel>?,
      locationQtyData: freezed == locationQtyData
          ? _value.locationQtyData
          : locationQtyData // ignore: cast_nullable_to_non_nullable
              as LocationQtyDataModel?,
      stepTwo: freezed == stepTwo
          ? _value.stepTwo
          : stepTwo // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of Take5DataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationQtyDataModelCopyWith<$Res>? get locationQtyData {
    if (_value.locationQtyData == null) {
      return null;
    }

    return $LocationQtyDataModelCopyWith<$Res>(_value.locationQtyData!,
        (value) {
      return _then(_value.copyWith(locationQtyData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$Take5DataModelImplCopyWith<$Res>
    implements $Take5DataModelCopyWith<$Res> {
  factory _$$Take5DataModelImplCopyWith(_$Take5DataModelImpl value,
          $Res Function(_$Take5DataModelImpl) then) =
      __$$Take5DataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) List<QuestionModel>? stepOne,
      @HiveField(1) List<OnSiteRiskModel>? onSiteRisks,
      @HiveField(2) LocationQtyDataModel? locationQtyData,
      @HiveField(3) List<QuestionModel>? stepTwo,
      @HiveField(4) bool? isConverted});

  @override
  $LocationQtyDataModelCopyWith<$Res>? get locationQtyData;
}

/// @nodoc
class __$$Take5DataModelImplCopyWithImpl<$Res>
    extends _$Take5DataModelCopyWithImpl<$Res, _$Take5DataModelImpl>
    implements _$$Take5DataModelImplCopyWith<$Res> {
  __$$Take5DataModelImplCopyWithImpl(
      _$Take5DataModelImpl _value, $Res Function(_$Take5DataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of Take5DataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stepOne = freezed,
    Object? onSiteRisks = freezed,
    Object? locationQtyData = freezed,
    Object? stepTwo = freezed,
    Object? isConverted = freezed,
  }) {
    return _then(_$Take5DataModelImpl(
      stepOne: freezed == stepOne
          ? _value._stepOne
          : stepOne // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>?,
      onSiteRisks: freezed == onSiteRisks
          ? _value._onSiteRisks
          : onSiteRisks // ignore: cast_nullable_to_non_nullable
              as List<OnSiteRiskModel>?,
      locationQtyData: freezed == locationQtyData
          ? _value.locationQtyData
          : locationQtyData // ignore: cast_nullable_to_non_nullable
              as LocationQtyDataModel?,
      stepTwo: freezed == stepTwo
          ? _value._stepTwo
          : stepTwo // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$Take5DataModelImpl implements _Take5DataModel {
  _$Take5DataModelImpl(
      {@HiveField(0) final List<QuestionModel>? stepOne,
      @HiveField(1) final List<OnSiteRiskModel>? onSiteRisks,
      @HiveField(2) this.locationQtyData,
      @HiveField(3) final List<QuestionModel>? stepTwo,
      @HiveField(4) this.isConverted})
      : _stepOne = stepOne,
        _onSiteRisks = onSiteRisks,
        _stepTwo = stepTwo;

  factory _$Take5DataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$Take5DataModelImplFromJson(json);

  final List<QuestionModel>? _stepOne;
  @override
  @HiveField(0)
  List<QuestionModel>? get stepOne {
    final value = _stepOne;
    if (value == null) return null;
    if (_stepOne is EqualUnmodifiableListView) return _stepOne;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<OnSiteRiskModel>? _onSiteRisks;
  @override
  @HiveField(1)
  List<OnSiteRiskModel>? get onSiteRisks {
    final value = _onSiteRisks;
    if (value == null) return null;
    if (_onSiteRisks is EqualUnmodifiableListView) return _onSiteRisks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @HiveField(2)
  final LocationQtyDataModel? locationQtyData;
  final List<QuestionModel>? _stepTwo;
  @override
  @HiveField(3)
  List<QuestionModel>? get stepTwo {
    final value = _stepTwo;
    if (value == null) return null;
    if (_stepTwo is EqualUnmodifiableListView) return _stepTwo;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @HiveField(4)
  final bool? isConverted;

  @override
  String toString() {
    return 'Take5DataModel(stepOne: $stepOne, onSiteRisks: $onSiteRisks, locationQtyData: $locationQtyData, stepTwo: $stepTwo, isConverted: $isConverted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Take5DataModelImpl &&
            const DeepCollectionEquality().equals(other._stepOne, _stepOne) &&
            const DeepCollectionEquality()
                .equals(other._onSiteRisks, _onSiteRisks) &&
            (identical(other.locationQtyData, locationQtyData) ||
                other.locationQtyData == locationQtyData) &&
            const DeepCollectionEquality().equals(other._stepTwo, _stepTwo) &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_stepOne),
      const DeepCollectionEquality().hash(_onSiteRisks),
      locationQtyData,
      const DeepCollectionEquality().hash(_stepTwo),
      isConverted);

  /// Create a copy of Take5DataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$Take5DataModelImplCopyWith<_$Take5DataModelImpl> get copyWith =>
      __$$Take5DataModelImplCopyWithImpl<_$Take5DataModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$Take5DataModelImplToJson(
      this,
    );
  }
}

abstract class _Take5DataModel implements Take5DataModel {
  factory _Take5DataModel(
      {@HiveField(0) final List<QuestionModel>? stepOne,
      @HiveField(1) final List<OnSiteRiskModel>? onSiteRisks,
      @HiveField(2) final LocationQtyDataModel? locationQtyData,
      @HiveField(3) final List<QuestionModel>? stepTwo,
      @HiveField(4) final bool? isConverted}) = _$Take5DataModelImpl;

  factory _Take5DataModel.fromJson(Map<String, dynamic> json) =
      _$Take5DataModelImpl.fromJson;

  @override
  @HiveField(0)
  List<QuestionModel>? get stepOne;
  @override
  @HiveField(1)
  List<OnSiteRiskModel>? get onSiteRisks;
  @override
  @HiveField(2)
  LocationQtyDataModel? get locationQtyData;
  @override
  @HiveField(3)
  List<QuestionModel>? get stepTwo;
  @override
  @HiveField(4)
  bool? get isConverted;

  /// Create a copy of Take5DataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$Take5DataModelImplCopyWith<_$Take5DataModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maintenance_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MaintenanceDataModel _$MaintenanceDataModelFromJson(Map<String, dynamic> json) {
  return _MaintenanceDataModel.fromJson(json);
}

/// @nodoc
mixin _$MaintenanceDataModel {
  @HiveField(0)
  List<CauseOfTruckFailureModel> get causesOfTruckFailure =>
      throw _privateConstructorUsedError;
  @HiveField(1)
  List<WayToDealWithTruckBreakdownsModel> get waysToDealWithTruckBreakdowns =>
      throw _privateConstructorUsedError;
  @HiveField(2)
  List<String> get responsibleOptions => throw _privateConstructorUsedError;
  @HiveField(3)
  bool? get isConverted => throw _privateConstructorUsedError;

  /// Serializes this MaintenanceDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MaintenanceDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceDataModelCopyWith<MaintenanceDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceDataModelCopyWith<$Res> {
  factory $MaintenanceDataModelCopyWith(MaintenanceDataModel value,
          $Res Function(MaintenanceDataModel) then) =
      _$MaintenanceDataModelCopyWithImpl<$Res, MaintenanceDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) List<CauseOfTruckFailureModel> causesOfTruckFailure,
      @HiveField(1)
      List<WayToDealWithTruckBreakdownsModel> waysToDealWithTruckBreakdowns,
      @HiveField(2) List<String> responsibleOptions,
      @HiveField(3) bool? isConverted});
}

/// @nodoc
class _$MaintenanceDataModelCopyWithImpl<$Res,
        $Val extends MaintenanceDataModel>
    implements $MaintenanceDataModelCopyWith<$Res> {
  _$MaintenanceDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenanceDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? causesOfTruckFailure = null,
    Object? waysToDealWithTruckBreakdowns = null,
    Object? responsibleOptions = null,
    Object? isConverted = freezed,
  }) {
    return _then(_value.copyWith(
      causesOfTruckFailure: null == causesOfTruckFailure
          ? _value.causesOfTruckFailure
          : causesOfTruckFailure // ignore: cast_nullable_to_non_nullable
              as List<CauseOfTruckFailureModel>,
      waysToDealWithTruckBreakdowns: null == waysToDealWithTruckBreakdowns
          ? _value.waysToDealWithTruckBreakdowns
          : waysToDealWithTruckBreakdowns // ignore: cast_nullable_to_non_nullable
              as List<WayToDealWithTruckBreakdownsModel>,
      responsibleOptions: null == responsibleOptions
          ? _value.responsibleOptions
          : responsibleOptions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MaintenanceDataModelImplCopyWith<$Res>
    implements $MaintenanceDataModelCopyWith<$Res> {
  factory _$$MaintenanceDataModelImplCopyWith(_$MaintenanceDataModelImpl value,
          $Res Function(_$MaintenanceDataModelImpl) then) =
      __$$MaintenanceDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) List<CauseOfTruckFailureModel> causesOfTruckFailure,
      @HiveField(1)
      List<WayToDealWithTruckBreakdownsModel> waysToDealWithTruckBreakdowns,
      @HiveField(2) List<String> responsibleOptions,
      @HiveField(3) bool? isConverted});
}

/// @nodoc
class __$$MaintenanceDataModelImplCopyWithImpl<$Res>
    extends _$MaintenanceDataModelCopyWithImpl<$Res, _$MaintenanceDataModelImpl>
    implements _$$MaintenanceDataModelImplCopyWith<$Res> {
  __$$MaintenanceDataModelImplCopyWithImpl(_$MaintenanceDataModelImpl _value,
      $Res Function(_$MaintenanceDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MaintenanceDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? causesOfTruckFailure = null,
    Object? waysToDealWithTruckBreakdowns = null,
    Object? responsibleOptions = null,
    Object? isConverted = freezed,
  }) {
    return _then(_$MaintenanceDataModelImpl(
      causesOfTruckFailure: null == causesOfTruckFailure
          ? _value._causesOfTruckFailure
          : causesOfTruckFailure // ignore: cast_nullable_to_non_nullable
              as List<CauseOfTruckFailureModel>,
      waysToDealWithTruckBreakdowns: null == waysToDealWithTruckBreakdowns
          ? _value._waysToDealWithTruckBreakdowns
          : waysToDealWithTruckBreakdowns // ignore: cast_nullable_to_non_nullable
              as List<WayToDealWithTruckBreakdownsModel>,
      responsibleOptions: null == responsibleOptions
          ? _value._responsibleOptions
          : responsibleOptions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MaintenanceDataModelImpl implements _MaintenanceDataModel {
  _$MaintenanceDataModelImpl(
      {@HiveField(0)
      required final List<CauseOfTruckFailureModel> causesOfTruckFailure,
      @HiveField(1)
      required final List<WayToDealWithTruckBreakdownsModel>
          waysToDealWithTruckBreakdowns,
      @HiveField(2) required final List<String> responsibleOptions,
      @HiveField(3) required this.isConverted})
      : _causesOfTruckFailure = causesOfTruckFailure,
        _waysToDealWithTruckBreakdowns = waysToDealWithTruckBreakdowns,
        _responsibleOptions = responsibleOptions;

  factory _$MaintenanceDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaintenanceDataModelImplFromJson(json);

  final List<CauseOfTruckFailureModel> _causesOfTruckFailure;
  @override
  @HiveField(0)
  List<CauseOfTruckFailureModel> get causesOfTruckFailure {
    if (_causesOfTruckFailure is EqualUnmodifiableListView)
      return _causesOfTruckFailure;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_causesOfTruckFailure);
  }

  final List<WayToDealWithTruckBreakdownsModel> _waysToDealWithTruckBreakdowns;
  @override
  @HiveField(1)
  List<WayToDealWithTruckBreakdownsModel> get waysToDealWithTruckBreakdowns {
    if (_waysToDealWithTruckBreakdowns is EqualUnmodifiableListView)
      return _waysToDealWithTruckBreakdowns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_waysToDealWithTruckBreakdowns);
  }

  final List<String> _responsibleOptions;
  @override
  @HiveField(2)
  List<String> get responsibleOptions {
    if (_responsibleOptions is EqualUnmodifiableListView)
      return _responsibleOptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_responsibleOptions);
  }

  @override
  @HiveField(3)
  final bool? isConverted;

  @override
  String toString() {
    return 'MaintenanceDataModel(causesOfTruckFailure: $causesOfTruckFailure, waysToDealWithTruckBreakdowns: $waysToDealWithTruckBreakdowns, responsibleOptions: $responsibleOptions, isConverted: $isConverted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceDataModelImpl &&
            const DeepCollectionEquality()
                .equals(other._causesOfTruckFailure, _causesOfTruckFailure) &&
            const DeepCollectionEquality().equals(
                other._waysToDealWithTruckBreakdowns,
                _waysToDealWithTruckBreakdowns) &&
            const DeepCollectionEquality()
                .equals(other._responsibleOptions, _responsibleOptions) &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_causesOfTruckFailure),
      const DeepCollectionEquality().hash(_waysToDealWithTruckBreakdowns),
      const DeepCollectionEquality().hash(_responsibleOptions),
      isConverted);

  /// Create a copy of MaintenanceDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceDataModelImplCopyWith<_$MaintenanceDataModelImpl>
      get copyWith =>
          __$$MaintenanceDataModelImplCopyWithImpl<_$MaintenanceDataModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MaintenanceDataModelImplToJson(
      this,
    );
  }
}

abstract class _MaintenanceDataModel implements MaintenanceDataModel {
  factory _MaintenanceDataModel(
          {@HiveField(0)
          required final List<CauseOfTruckFailureModel> causesOfTruckFailure,
          @HiveField(1)
          required final List<WayToDealWithTruckBreakdownsModel>
              waysToDealWithTruckBreakdowns,
          @HiveField(2) required final List<String> responsibleOptions,
          @HiveField(3) required final bool? isConverted}) =
      _$MaintenanceDataModelImpl;

  factory _MaintenanceDataModel.fromJson(Map<String, dynamic> json) =
      _$MaintenanceDataModelImpl.fromJson;

  @override
  @HiveField(0)
  List<CauseOfTruckFailureModel> get causesOfTruckFailure;
  @override
  @HiveField(1)
  List<WayToDealWithTruckBreakdownsModel> get waysToDealWithTruckBreakdowns;
  @override
  @HiveField(2)
  List<String> get responsibleOptions;
  @override
  @HiveField(3)
  bool? get isConverted;

  /// Create a copy of MaintenanceDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceDataModelImplCopyWith<_$MaintenanceDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

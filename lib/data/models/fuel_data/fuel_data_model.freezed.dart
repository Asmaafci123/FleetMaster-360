// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fuel_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FuelDataModel _$FuelDataModelFromJson(Map<String, dynamic> json) {
  return _FuelDataModel.fromJson(json);
}

/// @nodoc
mixin _$FuelDataModel {
  @HiveField(0)
  List<GasStationModel> get gasStations => throw _privateConstructorUsedError;
  @HiveField(1)
  List<CashPaymentMethodModel> get cashPaymentMethodModel =>
      throw _privateConstructorUsedError;
  @HiveField(2)
  bool get isConverted => throw _privateConstructorUsedError;

  /// Serializes this FuelDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FuelDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FuelDataModelCopyWith<FuelDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FuelDataModelCopyWith<$Res> {
  factory $FuelDataModelCopyWith(
          FuelDataModel value, $Res Function(FuelDataModel) then) =
      _$FuelDataModelCopyWithImpl<$Res, FuelDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) List<GasStationModel> gasStations,
      @HiveField(1) List<CashPaymentMethodModel> cashPaymentMethodModel,
      @HiveField(2) bool isConverted});
}

/// @nodoc
class _$FuelDataModelCopyWithImpl<$Res, $Val extends FuelDataModel>
    implements $FuelDataModelCopyWith<$Res> {
  _$FuelDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FuelDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? gasStations = null,
    Object? cashPaymentMethodModel = null,
    Object? isConverted = null,
  }) {
    return _then(_value.copyWith(
      gasStations: null == gasStations
          ? _value.gasStations
          : gasStations // ignore: cast_nullable_to_non_nullable
              as List<GasStationModel>,
      cashPaymentMethodModel: null == cashPaymentMethodModel
          ? _value.cashPaymentMethodModel
          : cashPaymentMethodModel // ignore: cast_nullable_to_non_nullable
              as List<CashPaymentMethodModel>,
      isConverted: null == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FuelDataModelImplCopyWith<$Res>
    implements $FuelDataModelCopyWith<$Res> {
  factory _$$FuelDataModelImplCopyWith(
          _$FuelDataModelImpl value, $Res Function(_$FuelDataModelImpl) then) =
      __$$FuelDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) List<GasStationModel> gasStations,
      @HiveField(1) List<CashPaymentMethodModel> cashPaymentMethodModel,
      @HiveField(2) bool isConverted});
}

/// @nodoc
class __$$FuelDataModelImplCopyWithImpl<$Res>
    extends _$FuelDataModelCopyWithImpl<$Res, _$FuelDataModelImpl>
    implements _$$FuelDataModelImplCopyWith<$Res> {
  __$$FuelDataModelImplCopyWithImpl(
      _$FuelDataModelImpl _value, $Res Function(_$FuelDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of FuelDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? gasStations = null,
    Object? cashPaymentMethodModel = null,
    Object? isConverted = null,
  }) {
    return _then(_$FuelDataModelImpl(
      gasStations: null == gasStations
          ? _value._gasStations
          : gasStations // ignore: cast_nullable_to_non_nullable
              as List<GasStationModel>,
      cashPaymentMethodModel: null == cashPaymentMethodModel
          ? _value._cashPaymentMethodModel
          : cashPaymentMethodModel // ignore: cast_nullable_to_non_nullable
              as List<CashPaymentMethodModel>,
      isConverted: null == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FuelDataModelImpl implements _FuelDataModel {
  _$FuelDataModelImpl(
      {@HiveField(0) required final List<GasStationModel> gasStations,
      @HiveField(1)
      required final List<CashPaymentMethodModel> cashPaymentMethodModel,
      @HiveField(2) required this.isConverted})
      : _gasStations = gasStations,
        _cashPaymentMethodModel = cashPaymentMethodModel;

  factory _$FuelDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FuelDataModelImplFromJson(json);

  final List<GasStationModel> _gasStations;
  @override
  @HiveField(0)
  List<GasStationModel> get gasStations {
    if (_gasStations is EqualUnmodifiableListView) return _gasStations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_gasStations);
  }

  final List<CashPaymentMethodModel> _cashPaymentMethodModel;
  @override
  @HiveField(1)
  List<CashPaymentMethodModel> get cashPaymentMethodModel {
    if (_cashPaymentMethodModel is EqualUnmodifiableListView)
      return _cashPaymentMethodModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cashPaymentMethodModel);
  }

  @override
  @HiveField(2)
  final bool isConverted;

  @override
  String toString() {
    return 'FuelDataModel(gasStations: $gasStations, cashPaymentMethodModel: $cashPaymentMethodModel, isConverted: $isConverted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FuelDataModelImpl &&
            const DeepCollectionEquality()
                .equals(other._gasStations, _gasStations) &&
            const DeepCollectionEquality().equals(
                other._cashPaymentMethodModel, _cashPaymentMethodModel) &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_gasStations),
      const DeepCollectionEquality().hash(_cashPaymentMethodModel),
      isConverted);

  /// Create a copy of FuelDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FuelDataModelImplCopyWith<_$FuelDataModelImpl> get copyWith =>
      __$$FuelDataModelImplCopyWithImpl<_$FuelDataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FuelDataModelImplToJson(
      this,
    );
  }
}

abstract class _FuelDataModel implements FuelDataModel {
  factory _FuelDataModel(
      {@HiveField(0) required final List<GasStationModel> gasStations,
      @HiveField(1)
      required final List<CashPaymentMethodModel> cashPaymentMethodModel,
      @HiveField(2) required final bool isConverted}) = _$FuelDataModelImpl;

  factory _FuelDataModel.fromJson(Map<String, dynamic> json) =
      _$FuelDataModelImpl.fromJson;

  @override
  @HiveField(0)
  List<GasStationModel> get gasStations;
  @override
  @HiveField(1)
  List<CashPaymentMethodModel> get cashPaymentMethodModel;
  @override
  @HiveField(2)
  bool get isConverted;

  /// Create a copy of FuelDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FuelDataModelImplCopyWith<_$FuelDataModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

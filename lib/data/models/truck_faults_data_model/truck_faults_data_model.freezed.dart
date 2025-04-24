// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'truck_faults_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TruckFaultsDataModel _$TruckFaultsDataModelFromJson(Map<String, dynamic> json) {
  return _TruckFaultsDataModel.fromJson(json);
}

/// @nodoc
mixin _$TruckFaultsDataModel {
  @HiveField(0)
  DateTime? get startTime => throw _privateConstructorUsedError;
  @HiveField(1)
  List<TruckFaultsModel> get truckFaults => throw _privateConstructorUsedError;

  /// Serializes this TruckFaultsDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TruckFaultsDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TruckFaultsDataModelCopyWith<TruckFaultsDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TruckFaultsDataModelCopyWith<$Res> {
  factory $TruckFaultsDataModelCopyWith(TruckFaultsDataModel value,
          $Res Function(TruckFaultsDataModel) then) =
      _$TruckFaultsDataModelCopyWithImpl<$Res, TruckFaultsDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) DateTime? startTime,
      @HiveField(1) List<TruckFaultsModel> truckFaults});
}

/// @nodoc
class _$TruckFaultsDataModelCopyWithImpl<$Res,
        $Val extends TruckFaultsDataModel>
    implements $TruckFaultsDataModelCopyWith<$Res> {
  _$TruckFaultsDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TruckFaultsDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startTime = freezed,
    Object? truckFaults = null,
  }) {
    return _then(_value.copyWith(
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      truckFaults: null == truckFaults
          ? _value.truckFaults
          : truckFaults // ignore: cast_nullable_to_non_nullable
              as List<TruckFaultsModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TruckFaultsDataModelImplCopyWith<$Res>
    implements $TruckFaultsDataModelCopyWith<$Res> {
  factory _$$TruckFaultsDataModelImplCopyWith(_$TruckFaultsDataModelImpl value,
          $Res Function(_$TruckFaultsDataModelImpl) then) =
      __$$TruckFaultsDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) DateTime? startTime,
      @HiveField(1) List<TruckFaultsModel> truckFaults});
}

/// @nodoc
class __$$TruckFaultsDataModelImplCopyWithImpl<$Res>
    extends _$TruckFaultsDataModelCopyWithImpl<$Res, _$TruckFaultsDataModelImpl>
    implements _$$TruckFaultsDataModelImplCopyWith<$Res> {
  __$$TruckFaultsDataModelImplCopyWithImpl(_$TruckFaultsDataModelImpl _value,
      $Res Function(_$TruckFaultsDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TruckFaultsDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startTime = freezed,
    Object? truckFaults = null,
  }) {
    return _then(_$TruckFaultsDataModelImpl(
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      truckFaults: null == truckFaults
          ? _value._truckFaults
          : truckFaults // ignore: cast_nullable_to_non_nullable
              as List<TruckFaultsModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TruckFaultsDataModelImpl implements _TruckFaultsDataModel {
  _$TruckFaultsDataModelImpl(
      {@HiveField(0) required this.startTime,
      @HiveField(1) required final List<TruckFaultsModel> truckFaults})
      : _truckFaults = truckFaults;

  factory _$TruckFaultsDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TruckFaultsDataModelImplFromJson(json);

  @override
  @HiveField(0)
  final DateTime? startTime;
  final List<TruckFaultsModel> _truckFaults;
  @override
  @HiveField(1)
  List<TruckFaultsModel> get truckFaults {
    if (_truckFaults is EqualUnmodifiableListView) return _truckFaults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_truckFaults);
  }

  @override
  String toString() {
    return 'TruckFaultsDataModel(startTime: $startTime, truckFaults: $truckFaults)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TruckFaultsDataModelImpl &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            const DeepCollectionEquality()
                .equals(other._truckFaults, _truckFaults));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startTime,
      const DeepCollectionEquality().hash(_truckFaults));

  /// Create a copy of TruckFaultsDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TruckFaultsDataModelImplCopyWith<_$TruckFaultsDataModelImpl>
      get copyWith =>
          __$$TruckFaultsDataModelImplCopyWithImpl<_$TruckFaultsDataModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TruckFaultsDataModelImplToJson(
      this,
    );
  }
}

abstract class _TruckFaultsDataModel implements TruckFaultsDataModel {
  factory _TruckFaultsDataModel(
          {@HiveField(0) required final DateTime? startTime,
          @HiveField(1) required final List<TruckFaultsModel> truckFaults}) =
      _$TruckFaultsDataModelImpl;

  factory _TruckFaultsDataModel.fromJson(Map<String, dynamic> json) =
      _$TruckFaultsDataModelImpl.fromJson;

  @override
  @HiveField(0)
  DateTime? get startTime;
  @override
  @HiveField(1)
  List<TruckFaultsModel> get truckFaults;

  /// Create a copy of TruckFaultsDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TruckFaultsDataModelImplCopyWith<_$TruckFaultsDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

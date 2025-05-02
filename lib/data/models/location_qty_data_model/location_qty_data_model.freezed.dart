// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_qty_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LocationQtyDataModel _$LocationQtyDataModelFromJson(Map<String, dynamic> json) {
  return _LocationQtyDataModel.fromJson(json);
}

/// @nodoc
mixin _$LocationQtyDataModel {
  @HiveField(0)
  double? get totalQty => throw _privateConstructorUsedError;
  @HiveField(1)
  double? get remainingQty => throw _privateConstructorUsedError;
  @HiveField(2)
  List<ReceivedQuantityModel>? get receivedQuantities =>
      throw _privateConstructorUsedError;

  /// Serializes this LocationQtyDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationQtyDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationQtyDataModelCopyWith<LocationQtyDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationQtyDataModelCopyWith<$Res> {
  factory $LocationQtyDataModelCopyWith(LocationQtyDataModel value,
          $Res Function(LocationQtyDataModel) then) =
      _$LocationQtyDataModelCopyWithImpl<$Res, LocationQtyDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) double? totalQty,
      @HiveField(1) double? remainingQty,
      @HiveField(2) List<ReceivedQuantityModel>? receivedQuantities});
}

/// @nodoc
class _$LocationQtyDataModelCopyWithImpl<$Res,
        $Val extends LocationQtyDataModel>
    implements $LocationQtyDataModelCopyWith<$Res> {
  _$LocationQtyDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationQtyDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalQty = freezed,
    Object? remainingQty = freezed,
    Object? receivedQuantities = freezed,
  }) {
    return _then(_value.copyWith(
      totalQty: freezed == totalQty
          ? _value.totalQty
          : totalQty // ignore: cast_nullable_to_non_nullable
              as double?,
      remainingQty: freezed == remainingQty
          ? _value.remainingQty
          : remainingQty // ignore: cast_nullable_to_non_nullable
              as double?,
      receivedQuantities: freezed == receivedQuantities
          ? _value.receivedQuantities
          : receivedQuantities // ignore: cast_nullable_to_non_nullable
              as List<ReceivedQuantityModel>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocationQtyDataModelImplCopyWith<$Res>
    implements $LocationQtyDataModelCopyWith<$Res> {
  factory _$$LocationQtyDataModelImplCopyWith(_$LocationQtyDataModelImpl value,
          $Res Function(_$LocationQtyDataModelImpl) then) =
      __$$LocationQtyDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) double? totalQty,
      @HiveField(1) double? remainingQty,
      @HiveField(2) List<ReceivedQuantityModel>? receivedQuantities});
}

/// @nodoc
class __$$LocationQtyDataModelImplCopyWithImpl<$Res>
    extends _$LocationQtyDataModelCopyWithImpl<$Res, _$LocationQtyDataModelImpl>
    implements _$$LocationQtyDataModelImplCopyWith<$Res> {
  __$$LocationQtyDataModelImplCopyWithImpl(_$LocationQtyDataModelImpl _value,
      $Res Function(_$LocationQtyDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationQtyDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalQty = freezed,
    Object? remainingQty = freezed,
    Object? receivedQuantities = freezed,
  }) {
    return _then(_$LocationQtyDataModelImpl(
      totalQty: freezed == totalQty
          ? _value.totalQty
          : totalQty // ignore: cast_nullable_to_non_nullable
              as double?,
      remainingQty: freezed == remainingQty
          ? _value.remainingQty
          : remainingQty // ignore: cast_nullable_to_non_nullable
              as double?,
      receivedQuantities: freezed == receivedQuantities
          ? _value._receivedQuantities
          : receivedQuantities // ignore: cast_nullable_to_non_nullable
              as List<ReceivedQuantityModel>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationQtyDataModelImpl implements _LocationQtyDataModel {
  _$LocationQtyDataModelImpl(
      {@HiveField(0) required this.totalQty,
      @HiveField(1) required this.remainingQty,
      @HiveField(2)
      required final List<ReceivedQuantityModel>? receivedQuantities})
      : _receivedQuantities = receivedQuantities;

  factory _$LocationQtyDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationQtyDataModelImplFromJson(json);

  @override
  @HiveField(0)
  final double? totalQty;
  @override
  @HiveField(1)
  final double? remainingQty;
  final List<ReceivedQuantityModel>? _receivedQuantities;
  @override
  @HiveField(2)
  List<ReceivedQuantityModel>? get receivedQuantities {
    final value = _receivedQuantities;
    if (value == null) return null;
    if (_receivedQuantities is EqualUnmodifiableListView)
      return _receivedQuantities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'LocationQtyDataModel(totalQty: $totalQty, remainingQty: $remainingQty, receivedQuantities: $receivedQuantities)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationQtyDataModelImpl &&
            (identical(other.totalQty, totalQty) ||
                other.totalQty == totalQty) &&
            (identical(other.remainingQty, remainingQty) ||
                other.remainingQty == remainingQty) &&
            const DeepCollectionEquality()
                .equals(other._receivedQuantities, _receivedQuantities));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalQty, remainingQty,
      const DeepCollectionEquality().hash(_receivedQuantities));

  /// Create a copy of LocationQtyDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationQtyDataModelImplCopyWith<_$LocationQtyDataModelImpl>
      get copyWith =>
          __$$LocationQtyDataModelImplCopyWithImpl<_$LocationQtyDataModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationQtyDataModelImplToJson(
      this,
    );
  }
}

abstract class _LocationQtyDataModel implements LocationQtyDataModel {
  factory _LocationQtyDataModel(
          {@HiveField(0) required final double? totalQty,
          @HiveField(1) required final double? remainingQty,
          @HiveField(2)
          required final List<ReceivedQuantityModel>? receivedQuantities}) =
      _$LocationQtyDataModelImpl;

  factory _LocationQtyDataModel.fromJson(Map<String, dynamic> json) =
      _$LocationQtyDataModelImpl.fromJson;

  @override
  @HiveField(0)
  double? get totalQty;
  @override
  @HiveField(1)
  double? get remainingQty;
  @override
  @HiveField(2)
  List<ReceivedQuantityModel>? get receivedQuantities;

  /// Create a copy of LocationQtyDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationQtyDataModelImplCopyWith<_$LocationQtyDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_updates_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TripUpdates _$TripUpdatesFromJson(Map<String, dynamic> json) {
  return _TripUpdates.fromJson(json);
}

/// @nodoc
mixin _$TripUpdates {
  @HiveField(0)
  bool? get parentFlag => throw _privateConstructorUsedError;
  @HiveField(1)
  bool? get subTripFlag => throw _privateConstructorUsedError;
  @HiveField(2)
  LocationModel? get plant => throw _privateConstructorUsedError;
  @HiveField(3)
  bool? get isConverted => throw _privateConstructorUsedError;

  /// Serializes this TripUpdates to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TripUpdates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TripUpdatesCopyWith<TripUpdates> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TripUpdatesCopyWith<$Res> {
  factory $TripUpdatesCopyWith(
          TripUpdates value, $Res Function(TripUpdates) then) =
      _$TripUpdatesCopyWithImpl<$Res, TripUpdates>;
  @useResult
  $Res call(
      {@HiveField(0) bool? parentFlag,
      @HiveField(1) bool? subTripFlag,
      @HiveField(2) LocationModel? plant,
      @HiveField(3) bool? isConverted});

  $LocationModelCopyWith<$Res>? get plant;
}

/// @nodoc
class _$TripUpdatesCopyWithImpl<$Res, $Val extends TripUpdates>
    implements $TripUpdatesCopyWith<$Res> {
  _$TripUpdatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TripUpdates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentFlag = freezed,
    Object? subTripFlag = freezed,
    Object? plant = freezed,
    Object? isConverted = freezed,
  }) {
    return _then(_value.copyWith(
      parentFlag: freezed == parentFlag
          ? _value.parentFlag
          : parentFlag // ignore: cast_nullable_to_non_nullable
              as bool?,
      subTripFlag: freezed == subTripFlag
          ? _value.subTripFlag
          : subTripFlag // ignore: cast_nullable_to_non_nullable
              as bool?,
      plant: freezed == plant
          ? _value.plant
          : plant // ignore: cast_nullable_to_non_nullable
              as LocationModel?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of TripUpdates
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res>? get plant {
    if (_value.plant == null) {
      return null;
    }

    return $LocationModelCopyWith<$Res>(_value.plant!, (value) {
      return _then(_value.copyWith(plant: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TripUpdatesImplCopyWith<$Res>
    implements $TripUpdatesCopyWith<$Res> {
  factory _$$TripUpdatesImplCopyWith(
          _$TripUpdatesImpl value, $Res Function(_$TripUpdatesImpl) then) =
      __$$TripUpdatesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool? parentFlag,
      @HiveField(1) bool? subTripFlag,
      @HiveField(2) LocationModel? plant,
      @HiveField(3) bool? isConverted});

  @override
  $LocationModelCopyWith<$Res>? get plant;
}

/// @nodoc
class __$$TripUpdatesImplCopyWithImpl<$Res>
    extends _$TripUpdatesCopyWithImpl<$Res, _$TripUpdatesImpl>
    implements _$$TripUpdatesImplCopyWith<$Res> {
  __$$TripUpdatesImplCopyWithImpl(
      _$TripUpdatesImpl _value, $Res Function(_$TripUpdatesImpl) _then)
      : super(_value, _then);

  /// Create a copy of TripUpdates
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? parentFlag = freezed,
    Object? subTripFlag = freezed,
    Object? plant = freezed,
    Object? isConverted = freezed,
  }) {
    return _then(_$TripUpdatesImpl(
      parentFlag: freezed == parentFlag
          ? _value.parentFlag
          : parentFlag // ignore: cast_nullable_to_non_nullable
              as bool?,
      subTripFlag: freezed == subTripFlag
          ? _value.subTripFlag
          : subTripFlag // ignore: cast_nullable_to_non_nullable
              as bool?,
      plant: freezed == plant
          ? _value.plant
          : plant // ignore: cast_nullable_to_non_nullable
              as LocationModel?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TripUpdatesImpl implements _TripUpdates {
  _$TripUpdatesImpl(
      {@HiveField(0) required this.parentFlag,
      @HiveField(1) required this.subTripFlag,
      @HiveField(2) required this.plant,
      @HiveField(3) required this.isConverted});

  factory _$TripUpdatesImpl.fromJson(Map<String, dynamic> json) =>
      _$$TripUpdatesImplFromJson(json);

  @override
  @HiveField(0)
  final bool? parentFlag;
  @override
  @HiveField(1)
  final bool? subTripFlag;
  @override
  @HiveField(2)
  final LocationModel? plant;
  @override
  @HiveField(3)
  final bool? isConverted;

  @override
  String toString() {
    return 'TripUpdates(parentFlag: $parentFlag, subTripFlag: $subTripFlag, plant: $plant, isConverted: $isConverted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TripUpdatesImpl &&
            (identical(other.parentFlag, parentFlag) ||
                other.parentFlag == parentFlag) &&
            (identical(other.subTripFlag, subTripFlag) ||
                other.subTripFlag == subTripFlag) &&
            (identical(other.plant, plant) || other.plant == plant) &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, parentFlag, subTripFlag, plant, isConverted);

  /// Create a copy of TripUpdates
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TripUpdatesImplCopyWith<_$TripUpdatesImpl> get copyWith =>
      __$$TripUpdatesImplCopyWithImpl<_$TripUpdatesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TripUpdatesImplToJson(
      this,
    );
  }
}

abstract class _TripUpdates implements TripUpdates {
  factory _TripUpdates(
      {@HiveField(0) required final bool? parentFlag,
      @HiveField(1) required final bool? subTripFlag,
      @HiveField(2) required final LocationModel? plant,
      @HiveField(3) required final bool? isConverted}) = _$TripUpdatesImpl;

  factory _TripUpdates.fromJson(Map<String, dynamic> json) =
      _$TripUpdatesImpl.fromJson;

  @override
  @HiveField(0)
  bool? get parentFlag;
  @override
  @HiveField(1)
  bool? get subTripFlag;
  @override
  @HiveField(2)
  LocationModel? get plant;
  @override
  @HiveField(3)
  bool? get isConverted;

  /// Create a copy of TripUpdates
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TripUpdatesImplCopyWith<_$TripUpdatesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

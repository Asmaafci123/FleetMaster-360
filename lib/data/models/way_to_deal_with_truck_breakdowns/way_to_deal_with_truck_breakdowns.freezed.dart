// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'way_to_deal_with_truck_breakdowns.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WayToDealWithTruckBreakdownsModel _$WayToDealWithTruckBreakdownsModelFromJson(
    Map<String, dynamic> json) {
  return _WayToDealWithTruckBreakdownsModel.fromJson(json);
}

/// @nodoc
mixin _$WayToDealWithTruckBreakdownsModel {
  @HiveField(0)
  String? get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get name => throw _privateConstructorUsedError;

  /// Serializes this WayToDealWithTruckBreakdownsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WayToDealWithTruckBreakdownsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WayToDealWithTruckBreakdownsModelCopyWith<WayToDealWithTruckBreakdownsModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WayToDealWithTruckBreakdownsModelCopyWith<$Res> {
  factory $WayToDealWithTruckBreakdownsModelCopyWith(
          WayToDealWithTruckBreakdownsModel value,
          $Res Function(WayToDealWithTruckBreakdownsModel) then) =
      _$WayToDealWithTruckBreakdownsModelCopyWithImpl<$Res,
          WayToDealWithTruckBreakdownsModel>;
  @useResult
  $Res call({@HiveField(0) String? id, @HiveField(1) String? name});
}

/// @nodoc
class _$WayToDealWithTruckBreakdownsModelCopyWithImpl<$Res,
        $Val extends WayToDealWithTruckBreakdownsModel>
    implements $WayToDealWithTruckBreakdownsModelCopyWith<$Res> {
  _$WayToDealWithTruckBreakdownsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WayToDealWithTruckBreakdownsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WayToDealWithTruckBreakdownsModelImplCopyWith<$Res>
    implements $WayToDealWithTruckBreakdownsModelCopyWith<$Res> {
  factory _$$WayToDealWithTruckBreakdownsModelImplCopyWith(
          _$WayToDealWithTruckBreakdownsModelImpl value,
          $Res Function(_$WayToDealWithTruckBreakdownsModelImpl) then) =
      __$$WayToDealWithTruckBreakdownsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) String? id, @HiveField(1) String? name});
}

/// @nodoc
class __$$WayToDealWithTruckBreakdownsModelImplCopyWithImpl<$Res>
    extends _$WayToDealWithTruckBreakdownsModelCopyWithImpl<$Res,
        _$WayToDealWithTruckBreakdownsModelImpl>
    implements _$$WayToDealWithTruckBreakdownsModelImplCopyWith<$Res> {
  __$$WayToDealWithTruckBreakdownsModelImplCopyWithImpl(
      _$WayToDealWithTruckBreakdownsModelImpl _value,
      $Res Function(_$WayToDealWithTruckBreakdownsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WayToDealWithTruckBreakdownsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
  }) {
    return _then(_$WayToDealWithTruckBreakdownsModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WayToDealWithTruckBreakdownsModelImpl
    implements _WayToDealWithTruckBreakdownsModel {
  _$WayToDealWithTruckBreakdownsModelImpl(
      {@HiveField(0) required this.id, @HiveField(1) required this.name});

  factory _$WayToDealWithTruckBreakdownsModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$WayToDealWithTruckBreakdownsModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? id;
  @override
  @HiveField(1)
  final String? name;

  @override
  String toString() {
    return 'WayToDealWithTruckBreakdownsModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WayToDealWithTruckBreakdownsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of WayToDealWithTruckBreakdownsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WayToDealWithTruckBreakdownsModelImplCopyWith<
          _$WayToDealWithTruckBreakdownsModelImpl>
      get copyWith => __$$WayToDealWithTruckBreakdownsModelImplCopyWithImpl<
          _$WayToDealWithTruckBreakdownsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WayToDealWithTruckBreakdownsModelImplToJson(
      this,
    );
  }
}

abstract class _WayToDealWithTruckBreakdownsModel
    implements WayToDealWithTruckBreakdownsModel {
  factory _WayToDealWithTruckBreakdownsModel(
          {@HiveField(0) required final String? id,
          @HiveField(1) required final String? name}) =
      _$WayToDealWithTruckBreakdownsModelImpl;

  factory _WayToDealWithTruckBreakdownsModel.fromJson(
          Map<String, dynamic> json) =
      _$WayToDealWithTruckBreakdownsModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get id;
  @override
  @HiveField(1)
  String? get name;

  /// Create a copy of WayToDealWithTruckBreakdownsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WayToDealWithTruckBreakdownsModelImplCopyWith<
          _$WayToDealWithTruckBreakdownsModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

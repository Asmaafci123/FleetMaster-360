// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cause_of_truck_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CauseOfTruckFailureModel _$CauseOfTruckFailureModelFromJson(
    Map<String, dynamic> json) {
  return _CauseOfTruckFailureModel.fromJson(json);
}

/// @nodoc
mixin _$CauseOfTruckFailureModel {
  @HiveField(0)
  String? get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get name => throw _privateConstructorUsedError;

  /// Serializes this CauseOfTruckFailureModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CauseOfTruckFailureModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CauseOfTruckFailureModelCopyWith<CauseOfTruckFailureModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CauseOfTruckFailureModelCopyWith<$Res> {
  factory $CauseOfTruckFailureModelCopyWith(CauseOfTruckFailureModel value,
          $Res Function(CauseOfTruckFailureModel) then) =
      _$CauseOfTruckFailureModelCopyWithImpl<$Res, CauseOfTruckFailureModel>;
  @useResult
  $Res call({@HiveField(0) String? id, @HiveField(1) String? name});
}

/// @nodoc
class _$CauseOfTruckFailureModelCopyWithImpl<$Res,
        $Val extends CauseOfTruckFailureModel>
    implements $CauseOfTruckFailureModelCopyWith<$Res> {
  _$CauseOfTruckFailureModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CauseOfTruckFailureModel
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
abstract class _$$CauseOfTruckFailureModelImplCopyWith<$Res>
    implements $CauseOfTruckFailureModelCopyWith<$Res> {
  factory _$$CauseOfTruckFailureModelImplCopyWith(
          _$CauseOfTruckFailureModelImpl value,
          $Res Function(_$CauseOfTruckFailureModelImpl) then) =
      __$$CauseOfTruckFailureModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) String? id, @HiveField(1) String? name});
}

/// @nodoc
class __$$CauseOfTruckFailureModelImplCopyWithImpl<$Res>
    extends _$CauseOfTruckFailureModelCopyWithImpl<$Res,
        _$CauseOfTruckFailureModelImpl>
    implements _$$CauseOfTruckFailureModelImplCopyWith<$Res> {
  __$$CauseOfTruckFailureModelImplCopyWithImpl(
      _$CauseOfTruckFailureModelImpl _value,
      $Res Function(_$CauseOfTruckFailureModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CauseOfTruckFailureModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
  }) {
    return _then(_$CauseOfTruckFailureModelImpl(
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
class _$CauseOfTruckFailureModelImpl implements _CauseOfTruckFailureModel {
  _$CauseOfTruckFailureModelImpl(
      {@HiveField(0) required this.id, @HiveField(1) required this.name});

  factory _$CauseOfTruckFailureModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CauseOfTruckFailureModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? id;
  @override
  @HiveField(1)
  final String? name;

  @override
  String toString() {
    return 'CauseOfTruckFailureModel(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CauseOfTruckFailureModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of CauseOfTruckFailureModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CauseOfTruckFailureModelImplCopyWith<_$CauseOfTruckFailureModelImpl>
      get copyWith => __$$CauseOfTruckFailureModelImplCopyWithImpl<
          _$CauseOfTruckFailureModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CauseOfTruckFailureModelImplToJson(
      this,
    );
  }
}

abstract class _CauseOfTruckFailureModel implements CauseOfTruckFailureModel {
  factory _CauseOfTruckFailureModel(
          {@HiveField(0) required final String? id,
          @HiveField(1) required final String? name}) =
      _$CauseOfTruckFailureModelImpl;

  factory _CauseOfTruckFailureModel.fromJson(Map<String, dynamic> json) =
      _$CauseOfTruckFailureModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get id;
  @override
  @HiveField(1)
  String? get name;

  /// Create a copy of CauseOfTruckFailureModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CauseOfTruckFailureModelImplCopyWith<_$CauseOfTruckFailureModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

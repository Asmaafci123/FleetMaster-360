// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'truck_faults_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TruckFaultsModel _$TruckFaultsModelFromJson(Map<String, dynamic> json) {
  return _TruckFaultsModel.fromJson(json);
}

/// @nodoc
mixin _$TruckFaultsModel {
  @HiveField(0)
  String? get shortDescription => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get longDescription => throw _privateConstructorUsedError;
  @HiveField(2)
  int? get severityLevel => throw _privateConstructorUsedError;

  /// Serializes this TruckFaultsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TruckFaultsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TruckFaultsModelCopyWith<TruckFaultsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TruckFaultsModelCopyWith<$Res> {
  factory $TruckFaultsModelCopyWith(
          TruckFaultsModel value, $Res Function(TruckFaultsModel) then) =
      _$TruckFaultsModelCopyWithImpl<$Res, TruckFaultsModel>;
  @useResult
  $Res call(
      {@HiveField(0) String? shortDescription,
      @HiveField(1) String? longDescription,
      @HiveField(2) int? severityLevel});
}

/// @nodoc
class _$TruckFaultsModelCopyWithImpl<$Res, $Val extends TruckFaultsModel>
    implements $TruckFaultsModelCopyWith<$Res> {
  _$TruckFaultsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TruckFaultsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shortDescription = freezed,
    Object? longDescription = freezed,
    Object? severityLevel = freezed,
  }) {
    return _then(_value.copyWith(
      shortDescription: freezed == shortDescription
          ? _value.shortDescription
          : shortDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      longDescription: freezed == longDescription
          ? _value.longDescription
          : longDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      severityLevel: freezed == severityLevel
          ? _value.severityLevel
          : severityLevel // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TruckFaultsModelImplCopyWith<$Res>
    implements $TruckFaultsModelCopyWith<$Res> {
  factory _$$TruckFaultsModelImplCopyWith(_$TruckFaultsModelImpl value,
          $Res Function(_$TruckFaultsModelImpl) then) =
      __$$TruckFaultsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String? shortDescription,
      @HiveField(1) String? longDescription,
      @HiveField(2) int? severityLevel});
}

/// @nodoc
class __$$TruckFaultsModelImplCopyWithImpl<$Res>
    extends _$TruckFaultsModelCopyWithImpl<$Res, _$TruckFaultsModelImpl>
    implements _$$TruckFaultsModelImplCopyWith<$Res> {
  __$$TruckFaultsModelImplCopyWithImpl(_$TruckFaultsModelImpl _value,
      $Res Function(_$TruckFaultsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TruckFaultsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shortDescription = freezed,
    Object? longDescription = freezed,
    Object? severityLevel = freezed,
  }) {
    return _then(_$TruckFaultsModelImpl(
      shortDescription: freezed == shortDescription
          ? _value.shortDescription
          : shortDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      longDescription: freezed == longDescription
          ? _value.longDescription
          : longDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      severityLevel: freezed == severityLevel
          ? _value.severityLevel
          : severityLevel // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TruckFaultsModelImpl implements _TruckFaultsModel {
  _$TruckFaultsModelImpl(
      {@HiveField(0) required this.shortDescription,
      @HiveField(1) required this.longDescription,
      @HiveField(2) required this.severityLevel});

  factory _$TruckFaultsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TruckFaultsModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? shortDescription;
  @override
  @HiveField(1)
  final String? longDescription;
  @override
  @HiveField(2)
  final int? severityLevel;

  @override
  String toString() {
    return 'TruckFaultsModel(shortDescription: $shortDescription, longDescription: $longDescription, severityLevel: $severityLevel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TruckFaultsModelImpl &&
            (identical(other.shortDescription, shortDescription) ||
                other.shortDescription == shortDescription) &&
            (identical(other.longDescription, longDescription) ||
                other.longDescription == longDescription) &&
            (identical(other.severityLevel, severityLevel) ||
                other.severityLevel == severityLevel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, shortDescription, longDescription, severityLevel);

  /// Create a copy of TruckFaultsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TruckFaultsModelImplCopyWith<_$TruckFaultsModelImpl> get copyWith =>
      __$$TruckFaultsModelImplCopyWithImpl<_$TruckFaultsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TruckFaultsModelImplToJson(
      this,
    );
  }
}

abstract class _TruckFaultsModel implements TruckFaultsModel {
  factory _TruckFaultsModel(
          {@HiveField(0) required final String? shortDescription,
          @HiveField(1) required final String? longDescription,
          @HiveField(2) required final int? severityLevel}) =
      _$TruckFaultsModelImpl;

  factory _TruckFaultsModel.fromJson(Map<String, dynamic> json) =
      _$TruckFaultsModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get shortDescription;
  @override
  @HiveField(1)
  String? get longDescription;
  @override
  @HiveField(2)
  int? get severityLevel;

  /// Create a copy of TruckFaultsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TruckFaultsModelImplCopyWith<_$TruckFaultsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

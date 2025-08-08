// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_fuel_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SendFuelDataModel _$SendFuelDataModelFromJson(Map<String, dynamic> json) {
  return _SendFuelDataModel.fromJson(json);
}

/// @nodoc
mixin _$SendFuelDataModel {
  @HiveField(0)
  bool? get isConverted => throw _privateConstructorUsedError;

  /// Serializes this SendFuelDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendFuelDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendFuelDataModelCopyWith<SendFuelDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendFuelDataModelCopyWith<$Res> {
  factory $SendFuelDataModelCopyWith(
          SendFuelDataModel value, $Res Function(SendFuelDataModel) then) =
      _$SendFuelDataModelCopyWithImpl<$Res, SendFuelDataModel>;
  @useResult
  $Res call({@HiveField(0) bool? isConverted});
}

/// @nodoc
class _$SendFuelDataModelCopyWithImpl<$Res, $Val extends SendFuelDataModel>
    implements $SendFuelDataModelCopyWith<$Res> {
  _$SendFuelDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendFuelDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConverted = freezed,
  }) {
    return _then(_value.copyWith(
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SendFuelDataModelImplCopyWith<$Res>
    implements $SendFuelDataModelCopyWith<$Res> {
  factory _$$SendFuelDataModelImplCopyWith(_$SendFuelDataModelImpl value,
          $Res Function(_$SendFuelDataModelImpl) then) =
      __$$SendFuelDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) bool? isConverted});
}

/// @nodoc
class __$$SendFuelDataModelImplCopyWithImpl<$Res>
    extends _$SendFuelDataModelCopyWithImpl<$Res, _$SendFuelDataModelImpl>
    implements _$$SendFuelDataModelImplCopyWith<$Res> {
  __$$SendFuelDataModelImplCopyWithImpl(_$SendFuelDataModelImpl _value,
      $Res Function(_$SendFuelDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendFuelDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConverted = freezed,
  }) {
    return _then(_$SendFuelDataModelImpl(
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendFuelDataModelImpl implements _SendFuelDataModel {
  _$SendFuelDataModelImpl({@HiveField(0) required this.isConverted});

  factory _$SendFuelDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendFuelDataModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool? isConverted;

  @override
  String toString() {
    return 'SendFuelDataModel(isConverted: $isConverted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendFuelDataModelImpl &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isConverted);

  /// Create a copy of SendFuelDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendFuelDataModelImplCopyWith<_$SendFuelDataModelImpl> get copyWith =>
      __$$SendFuelDataModelImplCopyWithImpl<_$SendFuelDataModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendFuelDataModelImplToJson(
      this,
    );
  }
}

abstract class _SendFuelDataModel implements SendFuelDataModel {
  factory _SendFuelDataModel({@HiveField(0) required final bool? isConverted}) =
      _$SendFuelDataModelImpl;

  factory _SendFuelDataModel.fromJson(Map<String, dynamic> json) =
      _$SendFuelDataModelImpl.fromJson;

  @override
  @HiveField(0)
  bool? get isConverted;

  /// Create a copy of SendFuelDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendFuelDataModelImplCopyWith<_$SendFuelDataModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

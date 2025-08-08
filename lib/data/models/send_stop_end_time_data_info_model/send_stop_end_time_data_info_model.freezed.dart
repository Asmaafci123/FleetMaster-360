// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_stop_end_time_data_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SendStopEndTimeDataInfoModel _$SendStopEndTimeDataInfoModelFromJson(
    Map<String, dynamic> json) {
  return _SendStopEndTimeDataInfoModel.fromJson(json);
}

/// @nodoc
mixin _$SendStopEndTimeDataInfoModel {
  @HiveField(0)
  bool? get isConverted => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get maintenanceFeedback => throw _privateConstructorUsedError;

  /// Serializes this SendStopEndTimeDataInfoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendStopEndTimeDataInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendStopEndTimeDataInfoModelCopyWith<SendStopEndTimeDataInfoModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendStopEndTimeDataInfoModelCopyWith<$Res> {
  factory $SendStopEndTimeDataInfoModelCopyWith(
          SendStopEndTimeDataInfoModel value,
          $Res Function(SendStopEndTimeDataInfoModel) then) =
      _$SendStopEndTimeDataInfoModelCopyWithImpl<$Res,
          SendStopEndTimeDataInfoModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool? isConverted,
      @HiveField(1) String? maintenanceFeedback});
}

/// @nodoc
class _$SendStopEndTimeDataInfoModelCopyWithImpl<$Res,
        $Val extends SendStopEndTimeDataInfoModel>
    implements $SendStopEndTimeDataInfoModelCopyWith<$Res> {
  _$SendStopEndTimeDataInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendStopEndTimeDataInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConverted = freezed,
    Object? maintenanceFeedback = freezed,
  }) {
    return _then(_value.copyWith(
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
      maintenanceFeedback: freezed == maintenanceFeedback
          ? _value.maintenanceFeedback
          : maintenanceFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SendStopEndTimeDataInfoModelImplCopyWith<$Res>
    implements $SendStopEndTimeDataInfoModelCopyWith<$Res> {
  factory _$$SendStopEndTimeDataInfoModelImplCopyWith(
          _$SendStopEndTimeDataInfoModelImpl value,
          $Res Function(_$SendStopEndTimeDataInfoModelImpl) then) =
      __$$SendStopEndTimeDataInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool? isConverted,
      @HiveField(1) String? maintenanceFeedback});
}

/// @nodoc
class __$$SendStopEndTimeDataInfoModelImplCopyWithImpl<$Res>
    extends _$SendStopEndTimeDataInfoModelCopyWithImpl<$Res,
        _$SendStopEndTimeDataInfoModelImpl>
    implements _$$SendStopEndTimeDataInfoModelImplCopyWith<$Res> {
  __$$SendStopEndTimeDataInfoModelImplCopyWithImpl(
      _$SendStopEndTimeDataInfoModelImpl _value,
      $Res Function(_$SendStopEndTimeDataInfoModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendStopEndTimeDataInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConverted = freezed,
    Object? maintenanceFeedback = freezed,
  }) {
    return _then(_$SendStopEndTimeDataInfoModelImpl(
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
      maintenanceFeedback: freezed == maintenanceFeedback
          ? _value.maintenanceFeedback
          : maintenanceFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendStopEndTimeDataInfoModelImpl
    implements _SendStopEndTimeDataInfoModel {
  _$SendStopEndTimeDataInfoModelImpl(
      {@HiveField(0) required this.isConverted,
      @HiveField(1) required this.maintenanceFeedback});

  factory _$SendStopEndTimeDataInfoModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SendStopEndTimeDataInfoModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool? isConverted;
  @override
  @HiveField(1)
  final String? maintenanceFeedback;

  @override
  String toString() {
    return 'SendStopEndTimeDataInfoModel(isConverted: $isConverted, maintenanceFeedback: $maintenanceFeedback)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendStopEndTimeDataInfoModelImpl &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted) &&
            (identical(other.maintenanceFeedback, maintenanceFeedback) ||
                other.maintenanceFeedback == maintenanceFeedback));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isConverted, maintenanceFeedback);

  /// Create a copy of SendStopEndTimeDataInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendStopEndTimeDataInfoModelImplCopyWith<
          _$SendStopEndTimeDataInfoModelImpl>
      get copyWith => __$$SendStopEndTimeDataInfoModelImplCopyWithImpl<
          _$SendStopEndTimeDataInfoModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendStopEndTimeDataInfoModelImplToJson(
      this,
    );
  }
}

abstract class _SendStopEndTimeDataInfoModel
    implements SendStopEndTimeDataInfoModel {
  factory _SendStopEndTimeDataInfoModel(
          {@HiveField(0) required final bool? isConverted,
          @HiveField(1) required final String? maintenanceFeedback}) =
      _$SendStopEndTimeDataInfoModelImpl;

  factory _SendStopEndTimeDataInfoModel.fromJson(Map<String, dynamic> json) =
      _$SendStopEndTimeDataInfoModelImpl.fromJson;

  @override
  @HiveField(0)
  bool? get isConverted;
  @override
  @HiveField(1)
  String? get maintenanceFeedback;

  /// Create a copy of SendStopEndTimeDataInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendStopEndTimeDataInfoModelImplCopyWith<
          _$SendStopEndTimeDataInfoModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

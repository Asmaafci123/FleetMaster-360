// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stop_options_info_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StopOptionsInfoDataModel _$StopOptionsInfoDataModelFromJson(
    Map<String, dynamic> json) {
  return _StopOptionsInfoDataModel.fromJson(json);
}

/// @nodoc
mixin _$StopOptionsInfoDataModel {
  @HiveField(0)
  bool get isConverted => throw _privateConstructorUsedError;
  @HiveField(1)
  List<StopOptionModel>? get stopOptions => throw _privateConstructorUsedError;

  /// Serializes this StopOptionsInfoDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StopOptionsInfoDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StopOptionsInfoDataModelCopyWith<StopOptionsInfoDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StopOptionsInfoDataModelCopyWith<$Res> {
  factory $StopOptionsInfoDataModelCopyWith(StopOptionsInfoDataModel value,
          $Res Function(StopOptionsInfoDataModel) then) =
      _$StopOptionsInfoDataModelCopyWithImpl<$Res, StopOptionsInfoDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool isConverted,
      @HiveField(1) List<StopOptionModel>? stopOptions});
}

/// @nodoc
class _$StopOptionsInfoDataModelCopyWithImpl<$Res,
        $Val extends StopOptionsInfoDataModel>
    implements $StopOptionsInfoDataModelCopyWith<$Res> {
  _$StopOptionsInfoDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StopOptionsInfoDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConverted = null,
    Object? stopOptions = freezed,
  }) {
    return _then(_value.copyWith(
      isConverted: null == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool,
      stopOptions: freezed == stopOptions
          ? _value.stopOptions
          : stopOptions // ignore: cast_nullable_to_non_nullable
              as List<StopOptionModel>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StopOptionsInfoDataModelImplCopyWith<$Res>
    implements $StopOptionsInfoDataModelCopyWith<$Res> {
  factory _$$StopOptionsInfoDataModelImplCopyWith(
          _$StopOptionsInfoDataModelImpl value,
          $Res Function(_$StopOptionsInfoDataModelImpl) then) =
      __$$StopOptionsInfoDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool isConverted,
      @HiveField(1) List<StopOptionModel>? stopOptions});
}

/// @nodoc
class __$$StopOptionsInfoDataModelImplCopyWithImpl<$Res>
    extends _$StopOptionsInfoDataModelCopyWithImpl<$Res,
        _$StopOptionsInfoDataModelImpl>
    implements _$$StopOptionsInfoDataModelImplCopyWith<$Res> {
  __$$StopOptionsInfoDataModelImplCopyWithImpl(
      _$StopOptionsInfoDataModelImpl _value,
      $Res Function(_$StopOptionsInfoDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of StopOptionsInfoDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConverted = null,
    Object? stopOptions = freezed,
  }) {
    return _then(_$StopOptionsInfoDataModelImpl(
      isConverted: null == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool,
      stopOptions: freezed == stopOptions
          ? _value._stopOptions
          : stopOptions // ignore: cast_nullable_to_non_nullable
              as List<StopOptionModel>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StopOptionsInfoDataModelImpl implements _StopOptionsInfoDataModel {
  _$StopOptionsInfoDataModelImpl(
      {@HiveField(0) required this.isConverted,
      @HiveField(1) required final List<StopOptionModel>? stopOptions})
      : _stopOptions = stopOptions;

  factory _$StopOptionsInfoDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StopOptionsInfoDataModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool isConverted;
  final List<StopOptionModel>? _stopOptions;
  @override
  @HiveField(1)
  List<StopOptionModel>? get stopOptions {
    final value = _stopOptions;
    if (value == null) return null;
    if (_stopOptions is EqualUnmodifiableListView) return _stopOptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'StopOptionsInfoDataModel(isConverted: $isConverted, stopOptions: $stopOptions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StopOptionsInfoDataModelImpl &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted) &&
            const DeepCollectionEquality()
                .equals(other._stopOptions, _stopOptions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isConverted,
      const DeepCollectionEquality().hash(_stopOptions));

  /// Create a copy of StopOptionsInfoDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StopOptionsInfoDataModelImplCopyWith<_$StopOptionsInfoDataModelImpl>
      get copyWith => __$$StopOptionsInfoDataModelImplCopyWithImpl<
          _$StopOptionsInfoDataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StopOptionsInfoDataModelImplToJson(
      this,
    );
  }
}

abstract class _StopOptionsInfoDataModel implements StopOptionsInfoDataModel {
  factory _StopOptionsInfoDataModel(
          {@HiveField(0) required final bool isConverted,
          @HiveField(1) required final List<StopOptionModel>? stopOptions}) =
      _$StopOptionsInfoDataModelImpl;

  factory _StopOptionsInfoDataModel.fromJson(Map<String, dynamic> json) =
      _$StopOptionsInfoDataModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get isConverted;
  @override
  @HiveField(1)
  List<StopOptionModel>? get stopOptions;

  /// Create a copy of StopOptionsInfoDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StopOptionsInfoDataModelImplCopyWith<_$StopOptionsInfoDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

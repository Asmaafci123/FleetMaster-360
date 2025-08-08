// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stop_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StopModel _$StopModelFromJson(Map<String, dynamic> json) {
  return _StopModel.fromJson(json);
}

/// @nodoc
mixin _$StopModel {
  @HiveField(0)
  String? get causeOfFailure => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get wayOfDeal => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get driverComment => throw _privateConstructorUsedError;
  @HiveField(3)
  double? get lat => throw _privateConstructorUsedError;
  @HiveField(4)
  double? get lng => throw _privateConstructorUsedError;
  @HiveField(5)
  DateTime? get startTime => throw _privateConstructorUsedError;
  @HiveField(6)
  String? get type => throw _privateConstructorUsedError;
  @HiveField(7)
  String? get responsibleOption => throw _privateConstructorUsedError;
  @HiveField(8)
  bool? get isConverted => throw _privateConstructorUsedError;

  /// Serializes this StopModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StopModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StopModelCopyWith<StopModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StopModelCopyWith<$Res> {
  factory $StopModelCopyWith(StopModel value, $Res Function(StopModel) then) =
      _$StopModelCopyWithImpl<$Res, StopModel>;
  @useResult
  $Res call(
      {@HiveField(0) String? causeOfFailure,
      @HiveField(1) String? wayOfDeal,
      @HiveField(2) String? driverComment,
      @HiveField(3) double? lat,
      @HiveField(4) double? lng,
      @HiveField(5) DateTime? startTime,
      @HiveField(6) String? type,
      @HiveField(7) String? responsibleOption,
      @HiveField(8) bool? isConverted});
}

/// @nodoc
class _$StopModelCopyWithImpl<$Res, $Val extends StopModel>
    implements $StopModelCopyWith<$Res> {
  _$StopModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StopModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? causeOfFailure = freezed,
    Object? wayOfDeal = freezed,
    Object? driverComment = freezed,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? startTime = freezed,
    Object? type = freezed,
    Object? responsibleOption = freezed,
    Object? isConverted = freezed,
  }) {
    return _then(_value.copyWith(
      causeOfFailure: freezed == causeOfFailure
          ? _value.causeOfFailure
          : causeOfFailure // ignore: cast_nullable_to_non_nullable
              as String?,
      wayOfDeal: freezed == wayOfDeal
          ? _value.wayOfDeal
          : wayOfDeal // ignore: cast_nullable_to_non_nullable
              as String?,
      driverComment: freezed == driverComment
          ? _value.driverComment
          : driverComment // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double?,
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      responsibleOption: freezed == responsibleOption
          ? _value.responsibleOption
          : responsibleOption // ignore: cast_nullable_to_non_nullable
              as String?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StopModelImplCopyWith<$Res>
    implements $StopModelCopyWith<$Res> {
  factory _$$StopModelImplCopyWith(
          _$StopModelImpl value, $Res Function(_$StopModelImpl) then) =
      __$$StopModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String? causeOfFailure,
      @HiveField(1) String? wayOfDeal,
      @HiveField(2) String? driverComment,
      @HiveField(3) double? lat,
      @HiveField(4) double? lng,
      @HiveField(5) DateTime? startTime,
      @HiveField(6) String? type,
      @HiveField(7) String? responsibleOption,
      @HiveField(8) bool? isConverted});
}

/// @nodoc
class __$$StopModelImplCopyWithImpl<$Res>
    extends _$StopModelCopyWithImpl<$Res, _$StopModelImpl>
    implements _$$StopModelImplCopyWith<$Res> {
  __$$StopModelImplCopyWithImpl(
      _$StopModelImpl _value, $Res Function(_$StopModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of StopModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? causeOfFailure = freezed,
    Object? wayOfDeal = freezed,
    Object? driverComment = freezed,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? startTime = freezed,
    Object? type = freezed,
    Object? responsibleOption = freezed,
    Object? isConverted = freezed,
  }) {
    return _then(_$StopModelImpl(
      causeOfFailure: freezed == causeOfFailure
          ? _value.causeOfFailure
          : causeOfFailure // ignore: cast_nullable_to_non_nullable
              as String?,
      wayOfDeal: freezed == wayOfDeal
          ? _value.wayOfDeal
          : wayOfDeal // ignore: cast_nullable_to_non_nullable
              as String?,
      driverComment: freezed == driverComment
          ? _value.driverComment
          : driverComment // ignore: cast_nullable_to_non_nullable
              as String?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double?,
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      responsibleOption: freezed == responsibleOption
          ? _value.responsibleOption
          : responsibleOption // ignore: cast_nullable_to_non_nullable
              as String?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StopModelImpl implements _StopModel {
  _$StopModelImpl(
      {@HiveField(0) required this.causeOfFailure,
      @HiveField(1) required this.wayOfDeal,
      @HiveField(2) required this.driverComment,
      @HiveField(3) required this.lat,
      @HiveField(4) required this.lng,
      @HiveField(5) required this.startTime,
      @HiveField(6) required this.type,
      @HiveField(7) required this.responsibleOption,
      @HiveField(8) required this.isConverted});

  factory _$StopModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StopModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? causeOfFailure;
  @override
  @HiveField(1)
  final String? wayOfDeal;
  @override
  @HiveField(2)
  final String? driverComment;
  @override
  @HiveField(3)
  final double? lat;
  @override
  @HiveField(4)
  final double? lng;
  @override
  @HiveField(5)
  final DateTime? startTime;
  @override
  @HiveField(6)
  final String? type;
  @override
  @HiveField(7)
  final String? responsibleOption;
  @override
  @HiveField(8)
  final bool? isConverted;

  @override
  String toString() {
    return 'StopModel(causeOfFailure: $causeOfFailure, wayOfDeal: $wayOfDeal, driverComment: $driverComment, lat: $lat, lng: $lng, startTime: $startTime, type: $type, responsibleOption: $responsibleOption, isConverted: $isConverted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StopModelImpl &&
            (identical(other.causeOfFailure, causeOfFailure) ||
                other.causeOfFailure == causeOfFailure) &&
            (identical(other.wayOfDeal, wayOfDeal) ||
                other.wayOfDeal == wayOfDeal) &&
            (identical(other.driverComment, driverComment) ||
                other.driverComment == driverComment) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.responsibleOption, responsibleOption) ||
                other.responsibleOption == responsibleOption) &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, causeOfFailure, wayOfDeal,
      driverComment, lat, lng, startTime, type, responsibleOption, isConverted);

  /// Create a copy of StopModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StopModelImplCopyWith<_$StopModelImpl> get copyWith =>
      __$$StopModelImplCopyWithImpl<_$StopModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StopModelImplToJson(
      this,
    );
  }
}

abstract class _StopModel implements StopModel {
  factory _StopModel(
      {@HiveField(0) required final String? causeOfFailure,
      @HiveField(1) required final String? wayOfDeal,
      @HiveField(2) required final String? driverComment,
      @HiveField(3) required final double? lat,
      @HiveField(4) required final double? lng,
      @HiveField(5) required final DateTime? startTime,
      @HiveField(6) required final String? type,
      @HiveField(7) required final String? responsibleOption,
      @HiveField(8) required final bool? isConverted}) = _$StopModelImpl;

  factory _StopModel.fromJson(Map<String, dynamic> json) =
      _$StopModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get causeOfFailure;
  @override
  @HiveField(1)
  String? get wayOfDeal;
  @override
  @HiveField(2)
  String? get driverComment;
  @override
  @HiveField(3)
  double? get lat;
  @override
  @HiveField(4)
  double? get lng;
  @override
  @HiveField(5)
  DateTime? get startTime;
  @override
  @HiveField(6)
  String? get type;
  @override
  @HiveField(7)
  String? get responsibleOption;
  @override
  @HiveField(8)
  bool? get isConverted;

  /// Create a copy of StopModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StopModelImplCopyWith<_$StopModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

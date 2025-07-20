// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sub_trip_start_data-model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubTripStartDataModel _$SubTripStartDataModelFromJson(
    Map<String, dynamic> json) {
  return _SubTripStartDataModel.fromJson(json);
}

/// @nodoc
mixin _$SubTripStartDataModel {
  @HiveField(0)
  bool? get medicalStatus => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get screen => throw _privateConstructorUsedError;
  @HiveField(2)
  bool? get isConverted => throw _privateConstructorUsedError;
  @HiveField(3)
  List<QuestionModel>? get preCheckQuestions =>
      throw _privateConstructorUsedError;

  /// Serializes this SubTripStartDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubTripStartDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubTripStartDataModelCopyWith<SubTripStartDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubTripStartDataModelCopyWith<$Res> {
  factory $SubTripStartDataModelCopyWith(SubTripStartDataModel value,
          $Res Function(SubTripStartDataModel) then) =
      _$SubTripStartDataModelCopyWithImpl<$Res, SubTripStartDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool? medicalStatus,
      @HiveField(1) String? screen,
      @HiveField(2) bool? isConverted,
      @HiveField(3) List<QuestionModel>? preCheckQuestions});
}

/// @nodoc
class _$SubTripStartDataModelCopyWithImpl<$Res,
        $Val extends SubTripStartDataModel>
    implements $SubTripStartDataModelCopyWith<$Res> {
  _$SubTripStartDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubTripStartDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? medicalStatus = freezed,
    Object? screen = freezed,
    Object? isConverted = freezed,
    Object? preCheckQuestions = freezed,
  }) {
    return _then(_value.copyWith(
      medicalStatus: freezed == medicalStatus
          ? _value.medicalStatus
          : medicalStatus // ignore: cast_nullable_to_non_nullable
              as bool?,
      screen: freezed == screen
          ? _value.screen
          : screen // ignore: cast_nullable_to_non_nullable
              as String?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
      preCheckQuestions: freezed == preCheckQuestions
          ? _value.preCheckQuestions
          : preCheckQuestions // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubTripStartDataModelImplCopyWith<$Res>
    implements $SubTripStartDataModelCopyWith<$Res> {
  factory _$$SubTripStartDataModelImplCopyWith(
          _$SubTripStartDataModelImpl value,
          $Res Function(_$SubTripStartDataModelImpl) then) =
      __$$SubTripStartDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool? medicalStatus,
      @HiveField(1) String? screen,
      @HiveField(2) bool? isConverted,
      @HiveField(3) List<QuestionModel>? preCheckQuestions});
}

/// @nodoc
class __$$SubTripStartDataModelImplCopyWithImpl<$Res>
    extends _$SubTripStartDataModelCopyWithImpl<$Res,
        _$SubTripStartDataModelImpl>
    implements _$$SubTripStartDataModelImplCopyWith<$Res> {
  __$$SubTripStartDataModelImplCopyWithImpl(_$SubTripStartDataModelImpl _value,
      $Res Function(_$SubTripStartDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubTripStartDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? medicalStatus = freezed,
    Object? screen = freezed,
    Object? isConverted = freezed,
    Object? preCheckQuestions = freezed,
  }) {
    return _then(_$SubTripStartDataModelImpl(
      medicalStatus: freezed == medicalStatus
          ? _value.medicalStatus
          : medicalStatus // ignore: cast_nullable_to_non_nullable
              as bool?,
      screen: freezed == screen
          ? _value.screen
          : screen // ignore: cast_nullable_to_non_nullable
              as String?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
      preCheckQuestions: freezed == preCheckQuestions
          ? _value._preCheckQuestions
          : preCheckQuestions // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubTripStartDataModelImpl implements _SubTripStartDataModel {
  _$SubTripStartDataModelImpl(
      {@HiveField(0) required this.medicalStatus,
      @HiveField(1) required this.screen,
      @HiveField(2) required this.isConverted,
      @HiveField(3) required final List<QuestionModel>? preCheckQuestions})
      : _preCheckQuestions = preCheckQuestions;

  factory _$SubTripStartDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubTripStartDataModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool? medicalStatus;
  @override
  @HiveField(1)
  final String? screen;
  @override
  @HiveField(2)
  final bool? isConverted;
  final List<QuestionModel>? _preCheckQuestions;
  @override
  @HiveField(3)
  List<QuestionModel>? get preCheckQuestions {
    final value = _preCheckQuestions;
    if (value == null) return null;
    if (_preCheckQuestions is EqualUnmodifiableListView)
      return _preCheckQuestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'SubTripStartDataModel(medicalStatus: $medicalStatus, screen: $screen, isConverted: $isConverted, preCheckQuestions: $preCheckQuestions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubTripStartDataModelImpl &&
            (identical(other.medicalStatus, medicalStatus) ||
                other.medicalStatus == medicalStatus) &&
            (identical(other.screen, screen) || other.screen == screen) &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted) &&
            const DeepCollectionEquality()
                .equals(other._preCheckQuestions, _preCheckQuestions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, medicalStatus, screen,
      isConverted, const DeepCollectionEquality().hash(_preCheckQuestions));

  /// Create a copy of SubTripStartDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubTripStartDataModelImplCopyWith<_$SubTripStartDataModelImpl>
      get copyWith => __$$SubTripStartDataModelImplCopyWithImpl<
          _$SubTripStartDataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubTripStartDataModelImplToJson(
      this,
    );
  }
}

abstract class _SubTripStartDataModel implements SubTripStartDataModel {
  factory _SubTripStartDataModel(
          {@HiveField(0) required final bool? medicalStatus,
          @HiveField(1) required final String? screen,
          @HiveField(2) required final bool? isConverted,
          @HiveField(3)
          required final List<QuestionModel>? preCheckQuestions}) =
      _$SubTripStartDataModelImpl;

  factory _SubTripStartDataModel.fromJson(Map<String, dynamic> json) =
      _$SubTripStartDataModelImpl.fromJson;

  @override
  @HiveField(0)
  bool? get medicalStatus;
  @override
  @HiveField(1)
  String? get screen;
  @override
  @HiveField(2)
  bool? get isConverted;
  @override
  @HiveField(3)
  List<QuestionModel>? get preCheckQuestions;

  /// Create a copy of SubTripStartDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubTripStartDataModelImplCopyWith<_$SubTripStartDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

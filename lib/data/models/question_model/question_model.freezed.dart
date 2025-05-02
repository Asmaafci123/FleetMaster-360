// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuestionModel _$QuestionModelFromJson(Map<String, dynamic> json) {
  return _QuestionModel.fromJson(json);
}

/// @nodoc
mixin _$QuestionModel {
  @HiveField(0)
  int? get questionId => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get questionName => throw _privateConstructorUsedError;
  @HiveField(2)
  List<AnswerModel>? get questionNAnswers => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get questionCategory => throw _privateConstructorUsedError;

  /// Serializes this QuestionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionModelCopyWith<QuestionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionModelCopyWith<$Res> {
  factory $QuestionModelCopyWith(
          QuestionModel value, $Res Function(QuestionModel) then) =
      _$QuestionModelCopyWithImpl<$Res, QuestionModel>;
  @useResult
  $Res call(
      {@HiveField(0) int? questionId,
      @HiveField(1) String? questionName,
      @HiveField(2) List<AnswerModel>? questionNAnswers,
      @HiveField(3) String? questionCategory});
}

/// @nodoc
class _$QuestionModelCopyWithImpl<$Res, $Val extends QuestionModel>
    implements $QuestionModelCopyWith<$Res> {
  _$QuestionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionId = freezed,
    Object? questionName = freezed,
    Object? questionNAnswers = freezed,
    Object? questionCategory = freezed,
  }) {
    return _then(_value.copyWith(
      questionId: freezed == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int?,
      questionName: freezed == questionName
          ? _value.questionName
          : questionName // ignore: cast_nullable_to_non_nullable
              as String?,
      questionNAnswers: freezed == questionNAnswers
          ? _value.questionNAnswers
          : questionNAnswers // ignore: cast_nullable_to_non_nullable
              as List<AnswerModel>?,
      questionCategory: freezed == questionCategory
          ? _value.questionCategory
          : questionCategory // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuestionModelImplCopyWith<$Res>
    implements $QuestionModelCopyWith<$Res> {
  factory _$$QuestionModelImplCopyWith(
          _$QuestionModelImpl value, $Res Function(_$QuestionModelImpl) then) =
      __$$QuestionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int? questionId,
      @HiveField(1) String? questionName,
      @HiveField(2) List<AnswerModel>? questionNAnswers,
      @HiveField(3) String? questionCategory});
}

/// @nodoc
class __$$QuestionModelImplCopyWithImpl<$Res>
    extends _$QuestionModelCopyWithImpl<$Res, _$QuestionModelImpl>
    implements _$$QuestionModelImplCopyWith<$Res> {
  __$$QuestionModelImplCopyWithImpl(
      _$QuestionModelImpl _value, $Res Function(_$QuestionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionId = freezed,
    Object? questionName = freezed,
    Object? questionNAnswers = freezed,
    Object? questionCategory = freezed,
  }) {
    return _then(_$QuestionModelImpl(
      questionId: freezed == questionId
          ? _value.questionId
          : questionId // ignore: cast_nullable_to_non_nullable
              as int?,
      questionName: freezed == questionName
          ? _value.questionName
          : questionName // ignore: cast_nullable_to_non_nullable
              as String?,
      questionNAnswers: freezed == questionNAnswers
          ? _value._questionNAnswers
          : questionNAnswers // ignore: cast_nullable_to_non_nullable
              as List<AnswerModel>?,
      questionCategory: freezed == questionCategory
          ? _value.questionCategory
          : questionCategory // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuestionModelImpl implements _QuestionModel {
  _$QuestionModelImpl(
      {@HiveField(0) required this.questionId,
      @HiveField(1) required this.questionName,
      @HiveField(2) required final List<AnswerModel>? questionNAnswers,
      @HiveField(3) required this.questionCategory})
      : _questionNAnswers = questionNAnswers;

  factory _$QuestionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionModelImplFromJson(json);

  @override
  @HiveField(0)
  final int? questionId;
  @override
  @HiveField(1)
  final String? questionName;
  final List<AnswerModel>? _questionNAnswers;
  @override
  @HiveField(2)
  List<AnswerModel>? get questionNAnswers {
    final value = _questionNAnswers;
    if (value == null) return null;
    if (_questionNAnswers is EqualUnmodifiableListView)
      return _questionNAnswers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @HiveField(3)
  final String? questionCategory;

  @override
  String toString() {
    return 'QuestionModel(questionId: $questionId, questionName: $questionName, questionNAnswers: $questionNAnswers, questionCategory: $questionCategory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionModelImpl &&
            (identical(other.questionId, questionId) ||
                other.questionId == questionId) &&
            (identical(other.questionName, questionName) ||
                other.questionName == questionName) &&
            const DeepCollectionEquality()
                .equals(other._questionNAnswers, _questionNAnswers) &&
            (identical(other.questionCategory, questionCategory) ||
                other.questionCategory == questionCategory));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, questionId, questionName,
      const DeepCollectionEquality().hash(_questionNAnswers), questionCategory);

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionModelImplCopyWith<_$QuestionModelImpl> get copyWith =>
      __$$QuestionModelImplCopyWithImpl<_$QuestionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionModelImplToJson(
      this,
    );
  }
}

abstract class _QuestionModel implements QuestionModel {
  factory _QuestionModel(
          {@HiveField(0) required final int? questionId,
          @HiveField(1) required final String? questionName,
          @HiveField(2) required final List<AnswerModel>? questionNAnswers,
          @HiveField(3) required final String? questionCategory}) =
      _$QuestionModelImpl;

  factory _QuestionModel.fromJson(Map<String, dynamic> json) =
      _$QuestionModelImpl.fromJson;

  @override
  @HiveField(0)
  int? get questionId;
  @override
  @HiveField(1)
  String? get questionName;
  @override
  @HiveField(2)
  List<AnswerModel>? get questionNAnswers;
  @override
  @HiveField(3)
  String? get questionCategory;

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionModelImplCopyWith<_$QuestionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

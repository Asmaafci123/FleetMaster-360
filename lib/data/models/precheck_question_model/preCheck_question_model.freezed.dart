// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'preCheck_question_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PreCheckQuestionModel _$PreCheckQuestionModelFromJson(
    Map<String, dynamic> json) {
  return _PreCheckQuestionModel.fromJson(json);
}

/// @nodoc
mixin _$PreCheckQuestionModel {
  @HiveField(0)
  int? get questionId => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get questionName => throw _privateConstructorUsedError;
  @HiveField(2)
  List<AnswerModel>? get questionNAnswers => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get questionCategory => throw _privateConstructorUsedError;

  /// Serializes this PreCheckQuestionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PreCheckQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PreCheckQuestionModelCopyWith<PreCheckQuestionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PreCheckQuestionModelCopyWith<$Res> {
  factory $PreCheckQuestionModelCopyWith(PreCheckQuestionModel value,
          $Res Function(PreCheckQuestionModel) then) =
      _$PreCheckQuestionModelCopyWithImpl<$Res, PreCheckQuestionModel>;
  @useResult
  $Res call(
      {@HiveField(0) int? questionId,
      @HiveField(1) String? questionName,
      @HiveField(2) List<AnswerModel>? questionNAnswers,
      @HiveField(3) String? questionCategory});
}

/// @nodoc
class _$PreCheckQuestionModelCopyWithImpl<$Res,
        $Val extends PreCheckQuestionModel>
    implements $PreCheckQuestionModelCopyWith<$Res> {
  _$PreCheckQuestionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PreCheckQuestionModel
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
abstract class _$$PreCheckQuestionModelImplCopyWith<$Res>
    implements $PreCheckQuestionModelCopyWith<$Res> {
  factory _$$PreCheckQuestionModelImplCopyWith(
          _$PreCheckQuestionModelImpl value,
          $Res Function(_$PreCheckQuestionModelImpl) then) =
      __$$PreCheckQuestionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int? questionId,
      @HiveField(1) String? questionName,
      @HiveField(2) List<AnswerModel>? questionNAnswers,
      @HiveField(3) String? questionCategory});
}

/// @nodoc
class __$$PreCheckQuestionModelImplCopyWithImpl<$Res>
    extends _$PreCheckQuestionModelCopyWithImpl<$Res,
        _$PreCheckQuestionModelImpl>
    implements _$$PreCheckQuestionModelImplCopyWith<$Res> {
  __$$PreCheckQuestionModelImplCopyWithImpl(_$PreCheckQuestionModelImpl _value,
      $Res Function(_$PreCheckQuestionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of PreCheckQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionId = freezed,
    Object? questionName = freezed,
    Object? questionNAnswers = freezed,
    Object? questionCategory = freezed,
  }) {
    return _then(_$PreCheckQuestionModelImpl(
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
class _$PreCheckQuestionModelImpl implements _PreCheckQuestionModel {
  _$PreCheckQuestionModelImpl(
      {@HiveField(0) required this.questionId,
      @HiveField(1) required this.questionName,
      @HiveField(2) required final List<AnswerModel>? questionNAnswers,
      @HiveField(3) required this.questionCategory})
      : _questionNAnswers = questionNAnswers;

  factory _$PreCheckQuestionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PreCheckQuestionModelImplFromJson(json);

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
    return 'PreCheckQuestionModel(questionId: $questionId, questionName: $questionName, questionNAnswers: $questionNAnswers, questionCategory: $questionCategory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PreCheckQuestionModelImpl &&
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

  /// Create a copy of PreCheckQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PreCheckQuestionModelImplCopyWith<_$PreCheckQuestionModelImpl>
      get copyWith => __$$PreCheckQuestionModelImplCopyWithImpl<
          _$PreCheckQuestionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PreCheckQuestionModelImplToJson(
      this,
    );
  }
}

abstract class _PreCheckQuestionModel implements PreCheckQuestionModel {
  factory _PreCheckQuestionModel(
          {@HiveField(0) required final int? questionId,
          @HiveField(1) required final String? questionName,
          @HiveField(2) required final List<AnswerModel>? questionNAnswers,
          @HiveField(3) required final String? questionCategory}) =
      _$PreCheckQuestionModelImpl;

  factory _PreCheckQuestionModel.fromJson(Map<String, dynamic> json) =
      _$PreCheckQuestionModelImpl.fromJson;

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

  /// Create a copy of PreCheckQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PreCheckQuestionModelImplCopyWith<_$PreCheckQuestionModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

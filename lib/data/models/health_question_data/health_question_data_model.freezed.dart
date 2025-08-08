// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_question_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

QuestionDataModel _$QuestionDataModelFromJson(Map<String, dynamic> json) {
  return _QuestionDataModel.fromJson(json);
}

/// @nodoc
mixin _$QuestionDataModel {
  @HiveField(0)
  List<QuestionModel> get preCheckQuestions =>
      throw _privateConstructorUsedError;
  @HiveField(1)
  bool get isConverted => throw _privateConstructorUsedError;

  /// Serializes this QuestionDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionDataModelCopyWith<QuestionDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionDataModelCopyWith<$Res> {
  factory $QuestionDataModelCopyWith(
          QuestionDataModel value, $Res Function(QuestionDataModel) then) =
      _$QuestionDataModelCopyWithImpl<$Res, QuestionDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) List<QuestionModel> preCheckQuestions,
      @HiveField(1) bool isConverted});
}

/// @nodoc
class _$QuestionDataModelCopyWithImpl<$Res, $Val extends QuestionDataModel>
    implements $QuestionDataModelCopyWith<$Res> {
  _$QuestionDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? preCheckQuestions = null,
    Object? isConverted = null,
  }) {
    return _then(_value.copyWith(
      preCheckQuestions: null == preCheckQuestions
          ? _value.preCheckQuestions
          : preCheckQuestions // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>,
      isConverted: null == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuestionDataModelImplCopyWith<$Res>
    implements $QuestionDataModelCopyWith<$Res> {
  factory _$$QuestionDataModelImplCopyWith(_$QuestionDataModelImpl value,
          $Res Function(_$QuestionDataModelImpl) then) =
      __$$QuestionDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) List<QuestionModel> preCheckQuestions,
      @HiveField(1) bool isConverted});
}

/// @nodoc
class __$$QuestionDataModelImplCopyWithImpl<$Res>
    extends _$QuestionDataModelCopyWithImpl<$Res, _$QuestionDataModelImpl>
    implements _$$QuestionDataModelImplCopyWith<$Res> {
  __$$QuestionDataModelImplCopyWithImpl(_$QuestionDataModelImpl _value,
      $Res Function(_$QuestionDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of QuestionDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? preCheckQuestions = null,
    Object? isConverted = null,
  }) {
    return _then(_$QuestionDataModelImpl(
      preCheckQuestions: null == preCheckQuestions
          ? _value._preCheckQuestions
          : preCheckQuestions // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>,
      isConverted: null == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuestionDataModelImpl implements _QuestionDataModel {
  _$QuestionDataModelImpl(
      {@HiveField(0) required final List<QuestionModel> preCheckQuestions,
      @HiveField(1) required this.isConverted})
      : _preCheckQuestions = preCheckQuestions;

  factory _$QuestionDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuestionDataModelImplFromJson(json);

  final List<QuestionModel> _preCheckQuestions;
  @override
  @HiveField(0)
  List<QuestionModel> get preCheckQuestions {
    if (_preCheckQuestions is EqualUnmodifiableListView)
      return _preCheckQuestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_preCheckQuestions);
  }

  @override
  @HiveField(1)
  final bool isConverted;

  @override
  String toString() {
    return 'QuestionDataModel(preCheckQuestions: $preCheckQuestions, isConverted: $isConverted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuestionDataModelImpl &&
            const DeepCollectionEquality()
                .equals(other._preCheckQuestions, _preCheckQuestions) &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_preCheckQuestions), isConverted);

  /// Create a copy of QuestionDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuestionDataModelImplCopyWith<_$QuestionDataModelImpl> get copyWith =>
      __$$QuestionDataModelImplCopyWithImpl<_$QuestionDataModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuestionDataModelImplToJson(
      this,
    );
  }
}

abstract class _QuestionDataModel implements QuestionDataModel {
  factory _QuestionDataModel(
      {@HiveField(0) required final List<QuestionModel> preCheckQuestions,
      @HiveField(1) required final bool isConverted}) = _$QuestionDataModelImpl;

  factory _QuestionDataModel.fromJson(Map<String, dynamic> json) =
      _$QuestionDataModelImpl.fromJson;

  @override
  @HiveField(0)
  List<QuestionModel> get preCheckQuestions;
  @override
  @HiveField(1)
  bool get isConverted;

  /// Create a copy of QuestionDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuestionDataModelImplCopyWith<_$QuestionDataModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

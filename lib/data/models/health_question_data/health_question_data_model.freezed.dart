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

HealthQuestionDataModel _$HealthQuestionDataModelFromJson(
    Map<String, dynamic> json) {
  return _HealthQuestionDataModel.fromJson(json);
}

/// @nodoc
mixin _$HealthQuestionDataModel {
  @HiveField(0)
  String? get screen => throw _privateConstructorUsedError;
  @HiveField(1)
  List<PreCheckQuestionModel> get preCheckQuestions =>
      throw _privateConstructorUsedError;

  /// Serializes this HealthQuestionDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HealthQuestionDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HealthQuestionDataModelCopyWith<HealthQuestionDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HealthQuestionDataModelCopyWith<$Res> {
  factory $HealthQuestionDataModelCopyWith(HealthQuestionDataModel value,
          $Res Function(HealthQuestionDataModel) then) =
      _$HealthQuestionDataModelCopyWithImpl<$Res, HealthQuestionDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) String? screen,
      @HiveField(1) List<PreCheckQuestionModel> preCheckQuestions});
}

/// @nodoc
class _$HealthQuestionDataModelCopyWithImpl<$Res,
        $Val extends HealthQuestionDataModel>
    implements $HealthQuestionDataModelCopyWith<$Res> {
  _$HealthQuestionDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HealthQuestionDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? screen = freezed,
    Object? preCheckQuestions = null,
  }) {
    return _then(_value.copyWith(
      screen: freezed == screen
          ? _value.screen
          : screen // ignore: cast_nullable_to_non_nullable
              as String?,
      preCheckQuestions: null == preCheckQuestions
          ? _value.preCheckQuestions
          : preCheckQuestions // ignore: cast_nullable_to_non_nullable
              as List<PreCheckQuestionModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HealthQuestionDataModelImplCopyWith<$Res>
    implements $HealthQuestionDataModelCopyWith<$Res> {
  factory _$$HealthQuestionDataModelImplCopyWith(
          _$HealthQuestionDataModelImpl value,
          $Res Function(_$HealthQuestionDataModelImpl) then) =
      __$$HealthQuestionDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String? screen,
      @HiveField(1) List<PreCheckQuestionModel> preCheckQuestions});
}

/// @nodoc
class __$$HealthQuestionDataModelImplCopyWithImpl<$Res>
    extends _$HealthQuestionDataModelCopyWithImpl<$Res,
        _$HealthQuestionDataModelImpl>
    implements _$$HealthQuestionDataModelImplCopyWith<$Res> {
  __$$HealthQuestionDataModelImplCopyWithImpl(
      _$HealthQuestionDataModelImpl _value,
      $Res Function(_$HealthQuestionDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of HealthQuestionDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? screen = freezed,
    Object? preCheckQuestions = null,
  }) {
    return _then(_$HealthQuestionDataModelImpl(
      screen: freezed == screen
          ? _value.screen
          : screen // ignore: cast_nullable_to_non_nullable
              as String?,
      preCheckQuestions: null == preCheckQuestions
          ? _value._preCheckQuestions
          : preCheckQuestions // ignore: cast_nullable_to_non_nullable
              as List<PreCheckQuestionModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HealthQuestionDataModelImpl implements _HealthQuestionDataModel {
  _$HealthQuestionDataModelImpl(
      {@HiveField(0) required this.screen,
      @HiveField(1)
      required final List<PreCheckQuestionModel> preCheckQuestions})
      : _preCheckQuestions = preCheckQuestions;

  factory _$HealthQuestionDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HealthQuestionDataModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? screen;
  final List<PreCheckQuestionModel> _preCheckQuestions;
  @override
  @HiveField(1)
  List<PreCheckQuestionModel> get preCheckQuestions {
    if (_preCheckQuestions is EqualUnmodifiableListView)
      return _preCheckQuestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_preCheckQuestions);
  }

  @override
  String toString() {
    return 'HealthQuestionDataModel(screen: $screen, preCheckQuestions: $preCheckQuestions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HealthQuestionDataModelImpl &&
            (identical(other.screen, screen) || other.screen == screen) &&
            const DeepCollectionEquality()
                .equals(other._preCheckQuestions, _preCheckQuestions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, screen,
      const DeepCollectionEquality().hash(_preCheckQuestions));

  /// Create a copy of HealthQuestionDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HealthQuestionDataModelImplCopyWith<_$HealthQuestionDataModelImpl>
      get copyWith => __$$HealthQuestionDataModelImplCopyWithImpl<
          _$HealthQuestionDataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HealthQuestionDataModelImplToJson(
      this,
    );
  }
}

abstract class _HealthQuestionDataModel implements HealthQuestionDataModel {
  factory _HealthQuestionDataModel(
          {@HiveField(0) required final String? screen,
          @HiveField(1)
          required final List<PreCheckQuestionModel> preCheckQuestions}) =
      _$HealthQuestionDataModelImpl;

  factory _HealthQuestionDataModel.fromJson(Map<String, dynamic> json) =
      _$HealthQuestionDataModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get screen;
  @override
  @HiveField(1)
  List<PreCheckQuestionModel> get preCheckQuestions;

  /// Create a copy of HealthQuestionDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HealthQuestionDataModelImplCopyWith<_$HealthQuestionDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

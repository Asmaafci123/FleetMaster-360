// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'take5_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Take5Model _$Take5ModelFromJson(Map<String, dynamic> json) {
  return _Take5Model.fromJson(json);
}

/// @nodoc
mixin _$Take5Model {
  @HiveField(0)
  List<QuestionModel> get step1 => throw _privateConstructorUsedError;
  @HiveField(1)
  List<OnSiteRiskModel> get onSiteRisks => throw _privateConstructorUsedError;
  @HiveField(2)
  List<QuestionModel> get step2 => throw _privateConstructorUsedError;

  /// Serializes this Take5Model to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Take5Model
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $Take5ModelCopyWith<Take5Model> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $Take5ModelCopyWith<$Res> {
  factory $Take5ModelCopyWith(
          Take5Model value, $Res Function(Take5Model) then) =
      _$Take5ModelCopyWithImpl<$Res, Take5Model>;
  @useResult
  $Res call(
      {@HiveField(0) List<QuestionModel> step1,
      @HiveField(1) List<OnSiteRiskModel> onSiteRisks,
      @HiveField(2) List<QuestionModel> step2});
}

/// @nodoc
class _$Take5ModelCopyWithImpl<$Res, $Val extends Take5Model>
    implements $Take5ModelCopyWith<$Res> {
  _$Take5ModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Take5Model
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? step1 = null,
    Object? onSiteRisks = null,
    Object? step2 = null,
  }) {
    return _then(_value.copyWith(
      step1: null == step1
          ? _value.step1
          : step1 // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>,
      onSiteRisks: null == onSiteRisks
          ? _value.onSiteRisks
          : onSiteRisks // ignore: cast_nullable_to_non_nullable
              as List<OnSiteRiskModel>,
      step2: null == step2
          ? _value.step2
          : step2 // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$Take5ModelImplCopyWith<$Res>
    implements $Take5ModelCopyWith<$Res> {
  factory _$$Take5ModelImplCopyWith(
          _$Take5ModelImpl value, $Res Function(_$Take5ModelImpl) then) =
      __$$Take5ModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) List<QuestionModel> step1,
      @HiveField(1) List<OnSiteRiskModel> onSiteRisks,
      @HiveField(2) List<QuestionModel> step2});
}

/// @nodoc
class __$$Take5ModelImplCopyWithImpl<$Res>
    extends _$Take5ModelCopyWithImpl<$Res, _$Take5ModelImpl>
    implements _$$Take5ModelImplCopyWith<$Res> {
  __$$Take5ModelImplCopyWithImpl(
      _$Take5ModelImpl _value, $Res Function(_$Take5ModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of Take5Model
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? step1 = null,
    Object? onSiteRisks = null,
    Object? step2 = null,
  }) {
    return _then(_$Take5ModelImpl(
      step1: null == step1
          ? _value._step1
          : step1 // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>,
      onSiteRisks: null == onSiteRisks
          ? _value._onSiteRisks
          : onSiteRisks // ignore: cast_nullable_to_non_nullable
              as List<OnSiteRiskModel>,
      step2: null == step2
          ? _value._step2
          : step2 // ignore: cast_nullable_to_non_nullable
              as List<QuestionModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$Take5ModelImpl implements _Take5Model {
  _$Take5ModelImpl(
      {@HiveField(0) required final List<QuestionModel> step1,
      @HiveField(1) required final List<OnSiteRiskModel> onSiteRisks,
      @HiveField(2) required final List<QuestionModel> step2})
      : _step1 = step1,
        _onSiteRisks = onSiteRisks,
        _step2 = step2;

  factory _$Take5ModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$Take5ModelImplFromJson(json);

  final List<QuestionModel> _step1;
  @override
  @HiveField(0)
  List<QuestionModel> get step1 {
    if (_step1 is EqualUnmodifiableListView) return _step1;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_step1);
  }

  final List<OnSiteRiskModel> _onSiteRisks;
  @override
  @HiveField(1)
  List<OnSiteRiskModel> get onSiteRisks {
    if (_onSiteRisks is EqualUnmodifiableListView) return _onSiteRisks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_onSiteRisks);
  }

  final List<QuestionModel> _step2;
  @override
  @HiveField(2)
  List<QuestionModel> get step2 {
    if (_step2 is EqualUnmodifiableListView) return _step2;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_step2);
  }

  @override
  String toString() {
    return 'Take5Model(step1: $step1, onSiteRisks: $onSiteRisks, step2: $step2)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Take5ModelImpl &&
            const DeepCollectionEquality().equals(other._step1, _step1) &&
            const DeepCollectionEquality()
                .equals(other._onSiteRisks, _onSiteRisks) &&
            const DeepCollectionEquality().equals(other._step2, _step2));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_step1),
      const DeepCollectionEquality().hash(_onSiteRisks),
      const DeepCollectionEquality().hash(_step2));

  /// Create a copy of Take5Model
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$Take5ModelImplCopyWith<_$Take5ModelImpl> get copyWith =>
      __$$Take5ModelImplCopyWithImpl<_$Take5ModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$Take5ModelImplToJson(
      this,
    );
  }
}

abstract class _Take5Model implements Take5Model {
  factory _Take5Model(
          {@HiveField(0) required final List<QuestionModel> step1,
          @HiveField(1) required final List<OnSiteRiskModel> onSiteRisks,
          @HiveField(2) required final List<QuestionModel> step2}) =
      _$Take5ModelImpl;

  factory _Take5Model.fromJson(Map<String, dynamic> json) =
      _$Take5ModelImpl.fromJson;

  @override
  @HiveField(0)
  List<QuestionModel> get step1;
  @override
  @HiveField(1)
  List<OnSiteRiskModel> get onSiteRisks;
  @override
  @HiveField(2)
  List<QuestionModel> get step2;

  /// Create a copy of Take5Model
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$Take5ModelImplCopyWith<_$Take5ModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

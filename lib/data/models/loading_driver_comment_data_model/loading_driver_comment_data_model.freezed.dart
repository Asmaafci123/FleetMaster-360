// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loading_driver_comment_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoadingDriverCommentDataModel _$LoadingDriverCommentDataModelFromJson(
    Map<String, dynamic> json) {
  return _LoadingDriverCommentDataModel.fromJson(json);
}

/// @nodoc
mixin _$LoadingDriverCommentDataModel {
  @HiveField(0)
  String? get screen => throw _privateConstructorUsedError;
  @HiveField(1)
  bool? get isConverted => throw _privateConstructorUsedError;

  /// Serializes this LoadingDriverCommentDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoadingDriverCommentDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoadingDriverCommentDataModelCopyWith<LoadingDriverCommentDataModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoadingDriverCommentDataModelCopyWith<$Res> {
  factory $LoadingDriverCommentDataModelCopyWith(
          LoadingDriverCommentDataModel value,
          $Res Function(LoadingDriverCommentDataModel) then) =
      _$LoadingDriverCommentDataModelCopyWithImpl<$Res,
          LoadingDriverCommentDataModel>;
  @useResult
  $Res call({@HiveField(0) String? screen, @HiveField(1) bool? isConverted});
}

/// @nodoc
class _$LoadingDriverCommentDataModelCopyWithImpl<$Res,
        $Val extends LoadingDriverCommentDataModel>
    implements $LoadingDriverCommentDataModelCopyWith<$Res> {
  _$LoadingDriverCommentDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoadingDriverCommentDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? screen = freezed,
    Object? isConverted = freezed,
  }) {
    return _then(_value.copyWith(
      screen: freezed == screen
          ? _value.screen
          : screen // ignore: cast_nullable_to_non_nullable
              as String?,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoadingDriverCommentDataModelImplCopyWith<$Res>
    implements $LoadingDriverCommentDataModelCopyWith<$Res> {
  factory _$$LoadingDriverCommentDataModelImplCopyWith(
          _$LoadingDriverCommentDataModelImpl value,
          $Res Function(_$LoadingDriverCommentDataModelImpl) then) =
      __$$LoadingDriverCommentDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) String? screen, @HiveField(1) bool? isConverted});
}

/// @nodoc
class __$$LoadingDriverCommentDataModelImplCopyWithImpl<$Res>
    extends _$LoadingDriverCommentDataModelCopyWithImpl<$Res,
        _$LoadingDriverCommentDataModelImpl>
    implements _$$LoadingDriverCommentDataModelImplCopyWith<$Res> {
  __$$LoadingDriverCommentDataModelImplCopyWithImpl(
      _$LoadingDriverCommentDataModelImpl _value,
      $Res Function(_$LoadingDriverCommentDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoadingDriverCommentDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? screen = freezed,
    Object? isConverted = freezed,
  }) {
    return _then(_$LoadingDriverCommentDataModelImpl(
      screen: freezed == screen
          ? _value.screen
          : screen // ignore: cast_nullable_to_non_nullable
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
class _$LoadingDriverCommentDataModelImpl
    implements _LoadingDriverCommentDataModel {
  _$LoadingDriverCommentDataModelImpl(
      {@HiveField(0) required this.screen,
      @HiveField(1) required this.isConverted});

  factory _$LoadingDriverCommentDataModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$LoadingDriverCommentDataModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? screen;
  @override
  @HiveField(1)
  final bool? isConverted;

  @override
  String toString() {
    return 'LoadingDriverCommentDataModel(screen: $screen, isConverted: $isConverted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadingDriverCommentDataModelImpl &&
            (identical(other.screen, screen) || other.screen == screen) &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, screen, isConverted);

  /// Create a copy of LoadingDriverCommentDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadingDriverCommentDataModelImplCopyWith<
          _$LoadingDriverCommentDataModelImpl>
      get copyWith => __$$LoadingDriverCommentDataModelImplCopyWithImpl<
          _$LoadingDriverCommentDataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoadingDriverCommentDataModelImplToJson(
      this,
    );
  }
}

abstract class _LoadingDriverCommentDataModel
    implements LoadingDriverCommentDataModel {
  factory _LoadingDriverCommentDataModel(
          {@HiveField(0) required final String? screen,
          @HiveField(1) required final bool? isConverted}) =
      _$LoadingDriverCommentDataModelImpl;

  factory _LoadingDriverCommentDataModel.fromJson(Map<String, dynamic> json) =
      _$LoadingDriverCommentDataModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get screen;
  @override
  @HiveField(1)
  bool? get isConverted;

  /// Create a copy of LoadingDriverCommentDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoadingDriverCommentDataModelImplCopyWith<
          _$LoadingDriverCommentDataModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

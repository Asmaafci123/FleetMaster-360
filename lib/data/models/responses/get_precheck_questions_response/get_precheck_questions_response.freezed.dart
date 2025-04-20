// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_precheck_questions_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetPreCheckQuestionsResponseModel _$GetPreCheckQuestionsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetPreCheckQuestionsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetPreCheckQuestionsResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  QuestionDataModel get data => throw _privateConstructorUsedError;

  /// Serializes this GetPreCheckQuestionsResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetPreCheckQuestionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetPreCheckQuestionsResponseModelCopyWith<GetPreCheckQuestionsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetPreCheckQuestionsResponseModelCopyWith<$Res> {
  factory $GetPreCheckQuestionsResponseModelCopyWith(
          GetPreCheckQuestionsResponseModel value,
          $Res Function(GetPreCheckQuestionsResponseModel) then) =
      _$GetPreCheckQuestionsResponseModelCopyWithImpl<$Res,
          GetPreCheckQuestionsResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) QuestionDataModel data});

  $QuestionDataModelCopyWith<$Res> get data;
}

/// @nodoc
class _$GetPreCheckQuestionsResponseModelCopyWithImpl<$Res,
        $Val extends GetPreCheckQuestionsResponseModel>
    implements $GetPreCheckQuestionsResponseModelCopyWith<$Res> {
  _$GetPreCheckQuestionsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetPreCheckQuestionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as QuestionDataModel,
    ) as $Val);
  }

  /// Create a copy of GetPreCheckQuestionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $QuestionDataModelCopyWith<$Res> get data {
    return $QuestionDataModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetPreCheckQuestionsResponseModelImplCopyWith<$Res>
    implements $GetPreCheckQuestionsResponseModelCopyWith<$Res> {
  factory _$$GetPreCheckQuestionsResponseModelImplCopyWith(
          _$GetPreCheckQuestionsResponseModelImpl value,
          $Res Function(_$GetPreCheckQuestionsResponseModelImpl) then) =
      __$$GetPreCheckQuestionsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) QuestionDataModel data});

  @override
  $QuestionDataModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$GetPreCheckQuestionsResponseModelImplCopyWithImpl<$Res>
    extends _$GetPreCheckQuestionsResponseModelCopyWithImpl<$Res,
        _$GetPreCheckQuestionsResponseModelImpl>
    implements _$$GetPreCheckQuestionsResponseModelImplCopyWith<$Res> {
  __$$GetPreCheckQuestionsResponseModelImplCopyWithImpl(
      _$GetPreCheckQuestionsResponseModelImpl _value,
      $Res Function(_$GetPreCheckQuestionsResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetPreCheckQuestionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetPreCheckQuestionsResponseModelImpl(
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as QuestionDataModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetPreCheckQuestionsResponseModelImpl
    implements _GetPreCheckQuestionsResponseModel {
  _$GetPreCheckQuestionsResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetPreCheckQuestionsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetPreCheckQuestionsResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final QuestionDataModel data;

  @override
  String toString() {
    return 'GetPreCheckQuestionsResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetPreCheckQuestionsResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetPreCheckQuestionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetPreCheckQuestionsResponseModelImplCopyWith<
          _$GetPreCheckQuestionsResponseModelImpl>
      get copyWith => __$$GetPreCheckQuestionsResponseModelImplCopyWithImpl<
          _$GetPreCheckQuestionsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetPreCheckQuestionsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetPreCheckQuestionsResponseModel
    implements GetPreCheckQuestionsResponseModel {
  factory _GetPreCheckQuestionsResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final QuestionDataModel data}) =
      _$GetPreCheckQuestionsResponseModelImpl;

  factory _GetPreCheckQuestionsResponseModel.fromJson(
          Map<String, dynamic> json) =
      _$GetPreCheckQuestionsResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  QuestionDataModel get data;

  /// Create a copy of GetPreCheckQuestionsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetPreCheckQuestionsResponseModelImplCopyWith<
          _$GetPreCheckQuestionsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

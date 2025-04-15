// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_health_question_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetHealthQuestionResponseModel _$GetHealthQuestionResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetHealthQuestionResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetHealthQuestionResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  HealthQuestionDataModel get data => throw _privateConstructorUsedError;

  /// Serializes this GetHealthQuestionResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetHealthQuestionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetHealthQuestionResponseModelCopyWith<GetHealthQuestionResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetHealthQuestionResponseModelCopyWith<$Res> {
  factory $GetHealthQuestionResponseModelCopyWith(
          GetHealthQuestionResponseModel value,
          $Res Function(GetHealthQuestionResponseModel) then) =
      _$GetHealthQuestionResponseModelCopyWithImpl<$Res,
          GetHealthQuestionResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) HealthQuestionDataModel data});

  $HealthQuestionDataModelCopyWith<$Res> get data;
}

/// @nodoc
class _$GetHealthQuestionResponseModelCopyWithImpl<$Res,
        $Val extends GetHealthQuestionResponseModel>
    implements $GetHealthQuestionResponseModelCopyWith<$Res> {
  _$GetHealthQuestionResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetHealthQuestionResponseModel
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
              as HealthQuestionDataModel,
    ) as $Val);
  }

  /// Create a copy of GetHealthQuestionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HealthQuestionDataModelCopyWith<$Res> get data {
    return $HealthQuestionDataModelCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetHealthQuestionResponseModelImplCopyWith<$Res>
    implements $GetHealthQuestionResponseModelCopyWith<$Res> {
  factory _$$GetHealthQuestionResponseModelImplCopyWith(
          _$GetHealthQuestionResponseModelImpl value,
          $Res Function(_$GetHealthQuestionResponseModelImpl) then) =
      __$$GetHealthQuestionResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) HealthQuestionDataModel data});

  @override
  $HealthQuestionDataModelCopyWith<$Res> get data;
}

/// @nodoc
class __$$GetHealthQuestionResponseModelImplCopyWithImpl<$Res>
    extends _$GetHealthQuestionResponseModelCopyWithImpl<$Res,
        _$GetHealthQuestionResponseModelImpl>
    implements _$$GetHealthQuestionResponseModelImplCopyWith<$Res> {
  __$$GetHealthQuestionResponseModelImplCopyWithImpl(
      _$GetHealthQuestionResponseModelImpl _value,
      $Res Function(_$GetHealthQuestionResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetHealthQuestionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetHealthQuestionResponseModelImpl(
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
              as HealthQuestionDataModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetHealthQuestionResponseModelImpl
    implements _GetHealthQuestionResponseModel {
  _$GetHealthQuestionResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetHealthQuestionResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetHealthQuestionResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final HealthQuestionDataModel data;

  @override
  String toString() {
    return 'GetHealthQuestionResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetHealthQuestionResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetHealthQuestionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetHealthQuestionResponseModelImplCopyWith<
          _$GetHealthQuestionResponseModelImpl>
      get copyWith => __$$GetHealthQuestionResponseModelImplCopyWithImpl<
          _$GetHealthQuestionResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetHealthQuestionResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetHealthQuestionResponseModel
    implements GetHealthQuestionResponseModel {
  factory _GetHealthQuestionResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final HealthQuestionDataModel data}) =
      _$GetHealthQuestionResponseModelImpl;

  factory _GetHealthQuestionResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetHealthQuestionResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  HealthQuestionDataModel get data;

  /// Create a copy of GetHealthQuestionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetHealthQuestionResponseModelImplCopyWith<
          _$GetHealthQuestionResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

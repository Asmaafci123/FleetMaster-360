// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_tools_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetToolsResponseModel _$GetToolsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetToolsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetToolsResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  QuestionDataModel get data => throw _privateConstructorUsedError;

  /// Serializes this GetToolsResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetToolsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetToolsResponseModelCopyWith<GetToolsResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetToolsResponseModelCopyWith<$Res> {
  factory $GetToolsResponseModelCopyWith(GetToolsResponseModel value,
          $Res Function(GetToolsResponseModel) then) =
      _$GetToolsResponseModelCopyWithImpl<$Res, GetToolsResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) QuestionDataModel data});

  $QuestionDataModelCopyWith<$Res> get data;
}

/// @nodoc
class _$GetToolsResponseModelCopyWithImpl<$Res,
        $Val extends GetToolsResponseModel>
    implements $GetToolsResponseModelCopyWith<$Res> {
  _$GetToolsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetToolsResponseModel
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

  /// Create a copy of GetToolsResponseModel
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
abstract class _$$GetToolsResponseModelImplCopyWith<$Res>
    implements $GetToolsResponseModelCopyWith<$Res> {
  factory _$$GetToolsResponseModelImplCopyWith(
          _$GetToolsResponseModelImpl value,
          $Res Function(_$GetToolsResponseModelImpl) then) =
      __$$GetToolsResponseModelImplCopyWithImpl<$Res>;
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
class __$$GetToolsResponseModelImplCopyWithImpl<$Res>
    extends _$GetToolsResponseModelCopyWithImpl<$Res,
        _$GetToolsResponseModelImpl>
    implements _$$GetToolsResponseModelImplCopyWith<$Res> {
  __$$GetToolsResponseModelImplCopyWithImpl(_$GetToolsResponseModelImpl _value,
      $Res Function(_$GetToolsResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetToolsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetToolsResponseModelImpl(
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
class _$GetToolsResponseModelImpl implements _GetToolsResponseModel {
  _$GetToolsResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetToolsResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetToolsResponseModelImplFromJson(json);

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
    return 'GetToolsResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetToolsResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetToolsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetToolsResponseModelImplCopyWith<_$GetToolsResponseModelImpl>
      get copyWith => __$$GetToolsResponseModelImplCopyWithImpl<
          _$GetToolsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetToolsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetToolsResponseModel implements GetToolsResponseModel {
  factory _GetToolsResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final QuestionDataModel data}) =
      _$GetToolsResponseModelImpl;

  factory _GetToolsResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetToolsResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  QuestionDataModel get data;

  /// Create a copy of GetToolsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetToolsResponseModelImplCopyWith<_$GetToolsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

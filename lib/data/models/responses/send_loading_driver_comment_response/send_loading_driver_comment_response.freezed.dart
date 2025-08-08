// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_loading_driver_comment_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SendLoadingDriverCommentResponse _$SendLoadingDriverCommentResponseFromJson(
    Map<String, dynamic> json) {
  return _SendLoadingDriverCommentResponse.fromJson(json);
}

/// @nodoc
mixin _$SendLoadingDriverCommentResponse {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  LoadingDriverCommentDataModel? get data => throw _privateConstructorUsedError;

  /// Serializes this SendLoadingDriverCommentResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendLoadingDriverCommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendLoadingDriverCommentResponseCopyWith<SendLoadingDriverCommentResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendLoadingDriverCommentResponseCopyWith<$Res> {
  factory $SendLoadingDriverCommentResponseCopyWith(
          SendLoadingDriverCommentResponse value,
          $Res Function(SendLoadingDriverCommentResponse) then) =
      _$SendLoadingDriverCommentResponseCopyWithImpl<$Res,
          SendLoadingDriverCommentResponse>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) LoadingDriverCommentDataModel? data});

  $LoadingDriverCommentDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$SendLoadingDriverCommentResponseCopyWithImpl<$Res,
        $Val extends SendLoadingDriverCommentResponse>
    implements $SendLoadingDriverCommentResponseCopyWith<$Res> {
  _$SendLoadingDriverCommentResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendLoadingDriverCommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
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
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as LoadingDriverCommentDataModel?,
    ) as $Val);
  }

  /// Create a copy of SendLoadingDriverCommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LoadingDriverCommentDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $LoadingDriverCommentDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SendLoadingDriverCommentResponseImplCopyWith<$Res>
    implements $SendLoadingDriverCommentResponseCopyWith<$Res> {
  factory _$$SendLoadingDriverCommentResponseImplCopyWith(
          _$SendLoadingDriverCommentResponseImpl value,
          $Res Function(_$SendLoadingDriverCommentResponseImpl) then) =
      __$$SendLoadingDriverCommentResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) LoadingDriverCommentDataModel? data});

  @override
  $LoadingDriverCommentDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$SendLoadingDriverCommentResponseImplCopyWithImpl<$Res>
    extends _$SendLoadingDriverCommentResponseCopyWithImpl<$Res,
        _$SendLoadingDriverCommentResponseImpl>
    implements _$$SendLoadingDriverCommentResponseImplCopyWith<$Res> {
  __$$SendLoadingDriverCommentResponseImplCopyWithImpl(
      _$SendLoadingDriverCommentResponseImpl _value,
      $Res Function(_$SendLoadingDriverCommentResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendLoadingDriverCommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$SendLoadingDriverCommentResponseImpl(
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as LoadingDriverCommentDataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendLoadingDriverCommentResponseImpl
    implements _SendLoadingDriverCommentResponse {
  _$SendLoadingDriverCommentResponseImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$SendLoadingDriverCommentResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$SendLoadingDriverCommentResponseImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final LoadingDriverCommentDataModel? data;

  @override
  String toString() {
    return 'SendLoadingDriverCommentResponse(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendLoadingDriverCommentResponseImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of SendLoadingDriverCommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendLoadingDriverCommentResponseImplCopyWith<
          _$SendLoadingDriverCommentResponseImpl>
      get copyWith => __$$SendLoadingDriverCommentResponseImplCopyWithImpl<
          _$SendLoadingDriverCommentResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendLoadingDriverCommentResponseImplToJson(
      this,
    );
  }
}

abstract class _SendLoadingDriverCommentResponse
    implements SendLoadingDriverCommentResponse {
  factory _SendLoadingDriverCommentResponse(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final LoadingDriverCommentDataModel? data}) =
      _$SendLoadingDriverCommentResponseImpl;

  factory _SendLoadingDriverCommentResponse.fromJson(
          Map<String, dynamic> json) =
      _$SendLoadingDriverCommentResponseImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  LoadingDriverCommentDataModel? get data;

  /// Create a copy of SendLoadingDriverCommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendLoadingDriverCommentResponseImplCopyWith<
          _$SendLoadingDriverCommentResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

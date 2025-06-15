// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_notification_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetNotificationResponseModel _$GetNotificationResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetNotificationResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetNotificationResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  List<NotificationModel> get data => throw _privateConstructorUsedError;

  /// Serializes this GetNotificationResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetNotificationResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetNotificationResponseModelCopyWith<GetNotificationResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetNotificationResponseModelCopyWith<$Res> {
  factory $GetNotificationResponseModelCopyWith(
          GetNotificationResponseModel value,
          $Res Function(GetNotificationResponseModel) then) =
      _$GetNotificationResponseModelCopyWithImpl<$Res,
          GetNotificationResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) List<NotificationModel> data});
}

/// @nodoc
class _$GetNotificationResponseModelCopyWithImpl<$Res,
        $Val extends GetNotificationResponseModel>
    implements $GetNotificationResponseModelCopyWith<$Res> {
  _$GetNotificationResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetNotificationResponseModel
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
              as List<NotificationModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetNotificationResponseModelImplCopyWith<$Res>
    implements $GetNotificationResponseModelCopyWith<$Res> {
  factory _$$GetNotificationResponseModelImplCopyWith(
          _$GetNotificationResponseModelImpl value,
          $Res Function(_$GetNotificationResponseModelImpl) then) =
      __$$GetNotificationResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) List<NotificationModel> data});
}

/// @nodoc
class __$$GetNotificationResponseModelImplCopyWithImpl<$Res>
    extends _$GetNotificationResponseModelCopyWithImpl<$Res,
        _$GetNotificationResponseModelImpl>
    implements _$$GetNotificationResponseModelImplCopyWith<$Res> {
  __$$GetNotificationResponseModelImplCopyWithImpl(
      _$GetNotificationResponseModelImpl _value,
      $Res Function(_$GetNotificationResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetNotificationResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetNotificationResponseModelImpl(
      flag: null == flag
          ? _value.flag
          : flag // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<NotificationModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetNotificationResponseModelImpl
    implements _GetNotificationResponseModel {
  _$GetNotificationResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required final List<NotificationModel> data})
      : _data = data;

  factory _$GetNotificationResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetNotificationResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  final List<NotificationModel> _data;
  @override
  @HiveField(2)
  List<NotificationModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'GetNotificationResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetNotificationResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, flag, message, const DeepCollectionEquality().hash(_data));

  /// Create a copy of GetNotificationResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetNotificationResponseModelImplCopyWith<
          _$GetNotificationResponseModelImpl>
      get copyWith => __$$GetNotificationResponseModelImplCopyWithImpl<
          _$GetNotificationResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetNotificationResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetNotificationResponseModel
    implements GetNotificationResponseModel {
  factory _GetNotificationResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final List<NotificationModel> data}) =
      _$GetNotificationResponseModelImpl;

  factory _GetNotificationResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetNotificationResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  List<NotificationModel> get data;

  /// Create a copy of GetNotificationResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetNotificationResponseModelImplCopyWith<
          _$GetNotificationResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

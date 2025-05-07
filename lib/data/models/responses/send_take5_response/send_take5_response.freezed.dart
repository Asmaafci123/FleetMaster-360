// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_take5_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SendTake5ResponseModel _$SendTake5ResponseModelFromJson(
    Map<String, dynamic> json) {
  return _SendTake5ResponseModel.fromJson(json);
}

/// @nodoc
mixin _$SendTake5ResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  TripUpdates? get data => throw _privateConstructorUsedError;

  /// Serializes this SendTake5ResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SendTake5ResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SendTake5ResponseModelCopyWith<SendTake5ResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SendTake5ResponseModelCopyWith<$Res> {
  factory $SendTake5ResponseModelCopyWith(SendTake5ResponseModel value,
          $Res Function(SendTake5ResponseModel) then) =
      _$SendTake5ResponseModelCopyWithImpl<$Res, SendTake5ResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) TripUpdates? data});

  $TripUpdatesCopyWith<$Res>? get data;
}

/// @nodoc
class _$SendTake5ResponseModelCopyWithImpl<$Res,
        $Val extends SendTake5ResponseModel>
    implements $SendTake5ResponseModelCopyWith<$Res> {
  _$SendTake5ResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SendTake5ResponseModel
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
              as TripUpdates?,
    ) as $Val);
  }

  /// Create a copy of SendTake5ResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TripUpdatesCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $TripUpdatesCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SendTake5ResponseModelImplCopyWith<$Res>
    implements $SendTake5ResponseModelCopyWith<$Res> {
  factory _$$SendTake5ResponseModelImplCopyWith(
          _$SendTake5ResponseModelImpl value,
          $Res Function(_$SendTake5ResponseModelImpl) then) =
      __$$SendTake5ResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) TripUpdates? data});

  @override
  $TripUpdatesCopyWith<$Res>? get data;
}

/// @nodoc
class __$$SendTake5ResponseModelImplCopyWithImpl<$Res>
    extends _$SendTake5ResponseModelCopyWithImpl<$Res,
        _$SendTake5ResponseModelImpl>
    implements _$$SendTake5ResponseModelImplCopyWith<$Res> {
  __$$SendTake5ResponseModelImplCopyWithImpl(
      _$SendTake5ResponseModelImpl _value,
      $Res Function(_$SendTake5ResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SendTake5ResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$SendTake5ResponseModelImpl(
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
              as TripUpdates?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SendTake5ResponseModelImpl implements _SendTake5ResponseModel {
  _$SendTake5ResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$SendTake5ResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SendTake5ResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final TripUpdates? data;

  @override
  String toString() {
    return 'SendTake5ResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SendTake5ResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of SendTake5ResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SendTake5ResponseModelImplCopyWith<_$SendTake5ResponseModelImpl>
      get copyWith => __$$SendTake5ResponseModelImplCopyWithImpl<
          _$SendTake5ResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SendTake5ResponseModelImplToJson(
      this,
    );
  }
}

abstract class _SendTake5ResponseModel implements SendTake5ResponseModel {
  factory _SendTake5ResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final TripUpdates? data}) =
      _$SendTake5ResponseModelImpl;

  factory _SendTake5ResponseModel.fromJson(Map<String, dynamic> json) =
      _$SendTake5ResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  TripUpdates? get data;

  /// Create a copy of SendTake5ResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SendTake5ResponseModelImplCopyWith<_$SendTake5ResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

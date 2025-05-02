// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_take5_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetTake5ResponseModel _$GetTake5ResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetTake5ResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetTake5ResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  Take5DataModel? get data => throw _privateConstructorUsedError;

  /// Serializes this GetTake5ResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetTake5ResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetTake5ResponseModelCopyWith<GetTake5ResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetTake5ResponseModelCopyWith<$Res> {
  factory $GetTake5ResponseModelCopyWith(GetTake5ResponseModel value,
          $Res Function(GetTake5ResponseModel) then) =
      _$GetTake5ResponseModelCopyWithImpl<$Res, GetTake5ResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) Take5DataModel? data});

  $Take5DataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$GetTake5ResponseModelCopyWithImpl<$Res,
        $Val extends GetTake5ResponseModel>
    implements $GetTake5ResponseModelCopyWith<$Res> {
  _$GetTake5ResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetTake5ResponseModel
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
              as Take5DataModel?,
    ) as $Val);
  }

  /// Create a copy of GetTake5ResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Take5DataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $Take5DataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetTake5ResponseModelImplCopyWith<$Res>
    implements $GetTake5ResponseModelCopyWith<$Res> {
  factory _$$GetTake5ResponseModelImplCopyWith(
          _$GetTake5ResponseModelImpl value,
          $Res Function(_$GetTake5ResponseModelImpl) then) =
      __$$GetTake5ResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) Take5DataModel? data});

  @override
  $Take5DataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$GetTake5ResponseModelImplCopyWithImpl<$Res>
    extends _$GetTake5ResponseModelCopyWithImpl<$Res,
        _$GetTake5ResponseModelImpl>
    implements _$$GetTake5ResponseModelImplCopyWith<$Res> {
  __$$GetTake5ResponseModelImplCopyWithImpl(_$GetTake5ResponseModelImpl _value,
      $Res Function(_$GetTake5ResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetTake5ResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$GetTake5ResponseModelImpl(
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
              as Take5DataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetTake5ResponseModelImpl implements _GetTake5ResponseModel {
  _$GetTake5ResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetTake5ResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetTake5ResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final Take5DataModel? data;

  @override
  String toString() {
    return 'GetTake5ResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetTake5ResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetTake5ResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetTake5ResponseModelImplCopyWith<_$GetTake5ResponseModelImpl>
      get copyWith => __$$GetTake5ResponseModelImplCopyWithImpl<
          _$GetTake5ResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetTake5ResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetTake5ResponseModel implements GetTake5ResponseModel {
  factory _GetTake5ResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final Take5DataModel? data}) =
      _$GetTake5ResponseModelImpl;

  factory _GetTake5ResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetTake5ResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  Take5DataModel? get data;

  /// Create a copy of GetTake5ResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetTake5ResponseModelImplCopyWith<_$GetTake5ResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

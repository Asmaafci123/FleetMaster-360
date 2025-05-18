// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_weight_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetWeightResponseModel _$GetWeightResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetWeightResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetWeightResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  WeightDataModel? get data => throw _privateConstructorUsedError;

  /// Serializes this GetWeightResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetWeightResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetWeightResponseModelCopyWith<GetWeightResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetWeightResponseModelCopyWith<$Res> {
  factory $GetWeightResponseModelCopyWith(GetWeightResponseModel value,
          $Res Function(GetWeightResponseModel) then) =
      _$GetWeightResponseModelCopyWithImpl<$Res, GetWeightResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) WeightDataModel? data});

  $WeightDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$GetWeightResponseModelCopyWithImpl<$Res,
        $Val extends GetWeightResponseModel>
    implements $GetWeightResponseModelCopyWith<$Res> {
  _$GetWeightResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetWeightResponseModel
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
              as WeightDataModel?,
    ) as $Val);
  }

  /// Create a copy of GetWeightResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WeightDataModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $WeightDataModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetWeightResponseModelImplCopyWith<$Res>
    implements $GetWeightResponseModelCopyWith<$Res> {
  factory _$$GetWeightResponseModelImplCopyWith(
          _$GetWeightResponseModelImpl value,
          $Res Function(_$GetWeightResponseModelImpl) then) =
      __$$GetWeightResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) WeightDataModel? data});

  @override
  $WeightDataModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$GetWeightResponseModelImplCopyWithImpl<$Res>
    extends _$GetWeightResponseModelCopyWithImpl<$Res,
        _$GetWeightResponseModelImpl>
    implements _$$GetWeightResponseModelImplCopyWith<$Res> {
  __$$GetWeightResponseModelImplCopyWithImpl(
      _$GetWeightResponseModelImpl _value,
      $Res Function(_$GetWeightResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetWeightResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$GetWeightResponseModelImpl(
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
              as WeightDataModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetWeightResponseModelImpl implements _GetWeightResponseModel {
  _$GetWeightResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetWeightResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetWeightResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final WeightDataModel? data;

  @override
  String toString() {
    return 'GetWeightResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetWeightResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetWeightResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetWeightResponseModelImplCopyWith<_$GetWeightResponseModelImpl>
      get copyWith => __$$GetWeightResponseModelImplCopyWithImpl<
          _$GetWeightResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetWeightResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetWeightResponseModel implements GetWeightResponseModel {
  factory _GetWeightResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final WeightDataModel? data}) =
      _$GetWeightResponseModelImpl;

  factory _GetWeightResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetWeightResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  WeightDataModel? get data;

  /// Create a copy of GetWeightResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetWeightResponseModelImplCopyWith<_$GetWeightResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

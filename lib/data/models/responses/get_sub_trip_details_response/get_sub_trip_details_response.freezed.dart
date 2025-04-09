// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_sub_trip_details_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetSubTripDetailsResponseModel _$GetSubTripDetailsResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetSubTripDetailsResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetSubTripDetailsResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  SubTripModel? get data => throw _privateConstructorUsedError;

  /// Serializes this GetSubTripDetailsResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetSubTripDetailsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetSubTripDetailsResponseModelCopyWith<GetSubTripDetailsResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetSubTripDetailsResponseModelCopyWith<$Res> {
  factory $GetSubTripDetailsResponseModelCopyWith(
          GetSubTripDetailsResponseModel value,
          $Res Function(GetSubTripDetailsResponseModel) then) =
      _$GetSubTripDetailsResponseModelCopyWithImpl<$Res,
          GetSubTripDetailsResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) SubTripModel? data});

  $SubTripModelCopyWith<$Res>? get data;
}

/// @nodoc
class _$GetSubTripDetailsResponseModelCopyWithImpl<$Res,
        $Val extends GetSubTripDetailsResponseModel>
    implements $GetSubTripDetailsResponseModelCopyWith<$Res> {
  _$GetSubTripDetailsResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetSubTripDetailsResponseModel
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
              as SubTripModel?,
    ) as $Val);
  }

  /// Create a copy of GetSubTripDetailsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubTripModelCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $SubTripModelCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetSubTripDetailsResponseModelImplCopyWith<$Res>
    implements $GetSubTripDetailsResponseModelCopyWith<$Res> {
  factory _$$GetSubTripDetailsResponseModelImplCopyWith(
          _$GetSubTripDetailsResponseModelImpl value,
          $Res Function(_$GetSubTripDetailsResponseModelImpl) then) =
      __$$GetSubTripDetailsResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) SubTripModel? data});

  @override
  $SubTripModelCopyWith<$Res>? get data;
}

/// @nodoc
class __$$GetSubTripDetailsResponseModelImplCopyWithImpl<$Res>
    extends _$GetSubTripDetailsResponseModelCopyWithImpl<$Res,
        _$GetSubTripDetailsResponseModelImpl>
    implements _$$GetSubTripDetailsResponseModelImplCopyWith<$Res> {
  __$$GetSubTripDetailsResponseModelImplCopyWithImpl(
      _$GetSubTripDetailsResponseModelImpl _value,
      $Res Function(_$GetSubTripDetailsResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetSubTripDetailsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = freezed,
  }) {
    return _then(_$GetSubTripDetailsResponseModelImpl(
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
              as SubTripModel?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetSubTripDetailsResponseModelImpl
    implements _GetSubTripDetailsResponseModel {
  _$GetSubTripDetailsResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required this.data});

  factory _$GetSubTripDetailsResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetSubTripDetailsResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  @override
  @HiveField(2)
  final SubTripModel? data;

  @override
  String toString() {
    return 'GetSubTripDetailsResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetSubTripDetailsResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flag, message, data);

  /// Create a copy of GetSubTripDetailsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetSubTripDetailsResponseModelImplCopyWith<
          _$GetSubTripDetailsResponseModelImpl>
      get copyWith => __$$GetSubTripDetailsResponseModelImplCopyWithImpl<
          _$GetSubTripDetailsResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetSubTripDetailsResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetSubTripDetailsResponseModel
    implements GetSubTripDetailsResponseModel {
  factory _GetSubTripDetailsResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final SubTripModel? data}) =
      _$GetSubTripDetailsResponseModelImpl;

  factory _GetSubTripDetailsResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetSubTripDetailsResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  SubTripModel? get data;

  /// Create a copy of GetSubTripDetailsResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetSubTripDetailsResponseModelImplCopyWith<
          _$GetSubTripDetailsResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

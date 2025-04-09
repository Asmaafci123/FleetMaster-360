// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_truck_collection_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetTucksCollectionResponseModel _$GetTucksCollectionResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetTucksCollectionResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetTucksCollectionResponseModel {
  @HiveField(0)
  bool get flag => throw _privateConstructorUsedError;
  @HiveField(1)
  String get message => throw _privateConstructorUsedError;
  @HiveField(2)
  List<TruckModel> get data => throw _privateConstructorUsedError;

  /// Serializes this GetTucksCollectionResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetTucksCollectionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetTucksCollectionResponseModelCopyWith<GetTucksCollectionResponseModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetTucksCollectionResponseModelCopyWith<$Res> {
  factory $GetTucksCollectionResponseModelCopyWith(
          GetTucksCollectionResponseModel value,
          $Res Function(GetTucksCollectionResponseModel) then) =
      _$GetTucksCollectionResponseModelCopyWithImpl<$Res,
          GetTucksCollectionResponseModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) List<TruckModel> data});
}

/// @nodoc
class _$GetTucksCollectionResponseModelCopyWithImpl<$Res,
        $Val extends GetTucksCollectionResponseModel>
    implements $GetTucksCollectionResponseModelCopyWith<$Res> {
  _$GetTucksCollectionResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetTucksCollectionResponseModel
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
              as List<TruckModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetTucksCollectionResponseModelImplCopyWith<$Res>
    implements $GetTucksCollectionResponseModelCopyWith<$Res> {
  factory _$$GetTucksCollectionResponseModelImplCopyWith(
          _$GetTucksCollectionResponseModelImpl value,
          $Res Function(_$GetTucksCollectionResponseModelImpl) then) =
      __$$GetTucksCollectionResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool flag,
      @HiveField(1) String message,
      @HiveField(2) List<TruckModel> data});
}

/// @nodoc
class __$$GetTucksCollectionResponseModelImplCopyWithImpl<$Res>
    extends _$GetTucksCollectionResponseModelCopyWithImpl<$Res,
        _$GetTucksCollectionResponseModelImpl>
    implements _$$GetTucksCollectionResponseModelImplCopyWith<$Res> {
  __$$GetTucksCollectionResponseModelImplCopyWithImpl(
      _$GetTucksCollectionResponseModelImpl _value,
      $Res Function(_$GetTucksCollectionResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetTucksCollectionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flag = null,
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetTucksCollectionResponseModelImpl(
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
              as List<TruckModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetTucksCollectionResponseModelImpl
    implements _GetTucksCollectionResponseModel {
  _$GetTucksCollectionResponseModelImpl(
      {@HiveField(0) required this.flag,
      @HiveField(1) required this.message,
      @HiveField(2) required final List<TruckModel> data})
      : _data = data;

  factory _$GetTucksCollectionResponseModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetTucksCollectionResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool flag;
  @override
  @HiveField(1)
  final String message;
  final List<TruckModel> _data;
  @override
  @HiveField(2)
  List<TruckModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'GetTucksCollectionResponseModel(flag: $flag, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetTucksCollectionResponseModelImpl &&
            (identical(other.flag, flag) || other.flag == flag) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, flag, message, const DeepCollectionEquality().hash(_data));

  /// Create a copy of GetTucksCollectionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetTucksCollectionResponseModelImplCopyWith<
          _$GetTucksCollectionResponseModelImpl>
      get copyWith => __$$GetTucksCollectionResponseModelImplCopyWithImpl<
          _$GetTucksCollectionResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetTucksCollectionResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetTucksCollectionResponseModel
    implements GetTucksCollectionResponseModel {
  factory _GetTucksCollectionResponseModel(
          {@HiveField(0) required final bool flag,
          @HiveField(1) required final String message,
          @HiveField(2) required final List<TruckModel> data}) =
      _$GetTucksCollectionResponseModelImpl;

  factory _GetTucksCollectionResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetTucksCollectionResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  bool get flag;
  @override
  @HiveField(1)
  String get message;
  @override
  @HiveField(2)
  List<TruckModel> get data;

  /// Create a copy of GetTucksCollectionResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetTucksCollectionResponseModelImplCopyWith<
          _$GetTucksCollectionResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

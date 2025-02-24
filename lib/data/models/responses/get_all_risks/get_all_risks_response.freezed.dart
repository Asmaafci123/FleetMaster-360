// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_all_risks_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetAllRisksResponseModel _$GetAllRisksResponseModelFromJson(
    Map<String, dynamic> json) {
  return _GetAllRisksResponseModel.fromJson(json);
}

/// @nodoc
mixin _$GetAllRisksResponseModel {
  @HiveField(0)
  String get message => throw _privateConstructorUsedError;
  @HiveField(1)
  List<RiskModel> get data => throw _privateConstructorUsedError;

  /// Serializes this GetAllRisksResponseModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GetAllRisksResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GetAllRisksResponseModelCopyWith<GetAllRisksResponseModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetAllRisksResponseModelCopyWith<$Res> {
  factory $GetAllRisksResponseModelCopyWith(GetAllRisksResponseModel value,
          $Res Function(GetAllRisksResponseModel) then) =
      _$GetAllRisksResponseModelCopyWithImpl<$Res, GetAllRisksResponseModel>;
  @useResult
  $Res call({@HiveField(0) String message, @HiveField(1) List<RiskModel> data});
}

/// @nodoc
class _$GetAllRisksResponseModelCopyWithImpl<$Res,
        $Val extends GetAllRisksResponseModel>
    implements $GetAllRisksResponseModelCopyWith<$Res> {
  _$GetAllRisksResponseModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GetAllRisksResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<RiskModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetAllRisksResponseModelImplCopyWith<$Res>
    implements $GetAllRisksResponseModelCopyWith<$Res> {
  factory _$$GetAllRisksResponseModelImplCopyWith(
          _$GetAllRisksResponseModelImpl value,
          $Res Function(_$GetAllRisksResponseModelImpl) then) =
      __$$GetAllRisksResponseModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) String message, @HiveField(1) List<RiskModel> data});
}

/// @nodoc
class __$$GetAllRisksResponseModelImplCopyWithImpl<$Res>
    extends _$GetAllRisksResponseModelCopyWithImpl<$Res,
        _$GetAllRisksResponseModelImpl>
    implements _$$GetAllRisksResponseModelImplCopyWith<$Res> {
  __$$GetAllRisksResponseModelImplCopyWithImpl(
      _$GetAllRisksResponseModelImpl _value,
      $Res Function(_$GetAllRisksResponseModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of GetAllRisksResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? data = null,
  }) {
    return _then(_$GetAllRisksResponseModelImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<RiskModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetAllRisksResponseModelImpl implements _GetAllRisksResponseModel {
  _$GetAllRisksResponseModelImpl(
      {@HiveField(0) required this.message,
      @HiveField(1) required final List<RiskModel> data})
      : _data = data;

  factory _$GetAllRisksResponseModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GetAllRisksResponseModelImplFromJson(json);

  @override
  @HiveField(0)
  final String message;
  final List<RiskModel> _data;
  @override
  @HiveField(1)
  List<RiskModel> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'GetAllRisksResponseModel(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetAllRisksResponseModelImpl &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, message, const DeepCollectionEquality().hash(_data));

  /// Create a copy of GetAllRisksResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetAllRisksResponseModelImplCopyWith<_$GetAllRisksResponseModelImpl>
      get copyWith => __$$GetAllRisksResponseModelImplCopyWithImpl<
          _$GetAllRisksResponseModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GetAllRisksResponseModelImplToJson(
      this,
    );
  }
}

abstract class _GetAllRisksResponseModel implements GetAllRisksResponseModel {
  factory _GetAllRisksResponseModel(
          {@HiveField(0) required final String message,
          @HiveField(1) required final List<RiskModel> data}) =
      _$GetAllRisksResponseModelImpl;

  factory _GetAllRisksResponseModel.fromJson(Map<String, dynamic> json) =
      _$GetAllRisksResponseModelImpl.fromJson;

  @override
  @HiveField(0)
  String get message;
  @override
  @HiveField(1)
  List<RiskModel> get data;

  /// Create a copy of GetAllRisksResponseModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetAllRisksResponseModelImplCopyWith<_$GetAllRisksResponseModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

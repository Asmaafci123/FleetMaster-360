// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'data_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DataInfoModel _$DataInfoModelFromJson(Map<String, dynamic> json) {
  return _DataInfoModel.fromJson(json);
}

/// @nodoc
mixin _$DataInfoModel {
  @HiveField(0)
  String get route => throw _privateConstructorUsedError;
  @HiveField(1)
  bool? get isConverted => throw _privateConstructorUsedError;

  /// Serializes this DataInfoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DataInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DataInfoModelCopyWith<DataInfoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataInfoModelCopyWith<$Res> {
  factory $DataInfoModelCopyWith(
          DataInfoModel value, $Res Function(DataInfoModel) then) =
      _$DataInfoModelCopyWithImpl<$Res, DataInfoModel>;
  @useResult
  $Res call({@HiveField(0) String route, @HiveField(1) bool? isConverted});
}

/// @nodoc
class _$DataInfoModelCopyWithImpl<$Res, $Val extends DataInfoModel>
    implements $DataInfoModelCopyWith<$Res> {
  _$DataInfoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DataInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? route = null,
    Object? isConverted = freezed,
  }) {
    return _then(_value.copyWith(
      route: null == route
          ? _value.route
          : route // ignore: cast_nullable_to_non_nullable
              as String,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DataInfoModelImplCopyWith<$Res>
    implements $DataInfoModelCopyWith<$Res> {
  factory _$$DataInfoModelImplCopyWith(
          _$DataInfoModelImpl value, $Res Function(_$DataInfoModelImpl) then) =
      __$$DataInfoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@HiveField(0) String route, @HiveField(1) bool? isConverted});
}

/// @nodoc
class __$$DataInfoModelImplCopyWithImpl<$Res>
    extends _$DataInfoModelCopyWithImpl<$Res, _$DataInfoModelImpl>
    implements _$$DataInfoModelImplCopyWith<$Res> {
  __$$DataInfoModelImplCopyWithImpl(
      _$DataInfoModelImpl _value, $Res Function(_$DataInfoModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DataInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? route = null,
    Object? isConverted = freezed,
  }) {
    return _then(_$DataInfoModelImpl(
      route: null == route
          ? _value.route
          : route // ignore: cast_nullable_to_non_nullable
              as String,
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DataInfoModelImpl implements _DataInfoModel {
  _$DataInfoModelImpl(
      {@HiveField(0) required this.route,
      @HiveField(1) required this.isConverted});

  factory _$DataInfoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DataInfoModelImplFromJson(json);

  @override
  @HiveField(0)
  final String route;
  @override
  @HiveField(1)
  final bool? isConverted;

  @override
  String toString() {
    return 'DataInfoModel(route: $route, isConverted: $isConverted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataInfoModelImpl &&
            (identical(other.route, route) || other.route == route) &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, route, isConverted);

  /// Create a copy of DataInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataInfoModelImplCopyWith<_$DataInfoModelImpl> get copyWith =>
      __$$DataInfoModelImplCopyWithImpl<_$DataInfoModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DataInfoModelImplToJson(
      this,
    );
  }
}

abstract class _DataInfoModel implements DataInfoModel {
  factory _DataInfoModel(
      {@HiveField(0) required final String route,
      @HiveField(1) required final bool? isConverted}) = _$DataInfoModelImpl;

  factory _DataInfoModel.fromJson(Map<String, dynamic> json) =
      _$DataInfoModelImpl.fromJson;

  @override
  @HiveField(0)
  String get route;
  @override
  @HiveField(1)
  bool? get isConverted;

  /// Create a copy of DataInfoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataInfoModelImplCopyWith<_$DataInfoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

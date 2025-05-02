// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'received_quantity_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReceivedQuantityModel _$ReceivedQuantityModelFromJson(
    Map<String, dynamic> json) {
  return _ReceivedQuantityModel.fromJson(json);
}

/// @nodoc
mixin _$ReceivedQuantityModel {
  @HiveField(0)
  double? get qty => throw _privateConstructorUsedError;
  @HiveField(1)
  DateTime? get receivedDateTime => throw _privateConstructorUsedError;

  /// Serializes this ReceivedQuantityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReceivedQuantityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReceivedQuantityModelCopyWith<ReceivedQuantityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReceivedQuantityModelCopyWith<$Res> {
  factory $ReceivedQuantityModelCopyWith(ReceivedQuantityModel value,
          $Res Function(ReceivedQuantityModel) then) =
      _$ReceivedQuantityModelCopyWithImpl<$Res, ReceivedQuantityModel>;
  @useResult
  $Res call(
      {@HiveField(0) double? qty, @HiveField(1) DateTime? receivedDateTime});
}

/// @nodoc
class _$ReceivedQuantityModelCopyWithImpl<$Res,
        $Val extends ReceivedQuantityModel>
    implements $ReceivedQuantityModelCopyWith<$Res> {
  _$ReceivedQuantityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReceivedQuantityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qty = freezed,
    Object? receivedDateTime = freezed,
  }) {
    return _then(_value.copyWith(
      qty: freezed == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as double?,
      receivedDateTime: freezed == receivedDateTime
          ? _value.receivedDateTime
          : receivedDateTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReceivedQuantityModelImplCopyWith<$Res>
    implements $ReceivedQuantityModelCopyWith<$Res> {
  factory _$$ReceivedQuantityModelImplCopyWith(
          _$ReceivedQuantityModelImpl value,
          $Res Function(_$ReceivedQuantityModelImpl) then) =
      __$$ReceivedQuantityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) double? qty, @HiveField(1) DateTime? receivedDateTime});
}

/// @nodoc
class __$$ReceivedQuantityModelImplCopyWithImpl<$Res>
    extends _$ReceivedQuantityModelCopyWithImpl<$Res,
        _$ReceivedQuantityModelImpl>
    implements _$$ReceivedQuantityModelImplCopyWith<$Res> {
  __$$ReceivedQuantityModelImplCopyWithImpl(_$ReceivedQuantityModelImpl _value,
      $Res Function(_$ReceivedQuantityModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReceivedQuantityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qty = freezed,
    Object? receivedDateTime = freezed,
  }) {
    return _then(_$ReceivedQuantityModelImpl(
      qty: freezed == qty
          ? _value.qty
          : qty // ignore: cast_nullable_to_non_nullable
              as double?,
      receivedDateTime: freezed == receivedDateTime
          ? _value.receivedDateTime
          : receivedDateTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReceivedQuantityModelImpl implements _ReceivedQuantityModel {
  _$ReceivedQuantityModelImpl(
      {@HiveField(0) required this.qty,
      @HiveField(1) required this.receivedDateTime});

  factory _$ReceivedQuantityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReceivedQuantityModelImplFromJson(json);

  @override
  @HiveField(0)
  final double? qty;
  @override
  @HiveField(1)
  final DateTime? receivedDateTime;

  @override
  String toString() {
    return 'ReceivedQuantityModel(qty: $qty, receivedDateTime: $receivedDateTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceivedQuantityModelImpl &&
            (identical(other.qty, qty) || other.qty == qty) &&
            (identical(other.receivedDateTime, receivedDateTime) ||
                other.receivedDateTime == receivedDateTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, qty, receivedDateTime);

  /// Create a copy of ReceivedQuantityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceivedQuantityModelImplCopyWith<_$ReceivedQuantityModelImpl>
      get copyWith => __$$ReceivedQuantityModelImplCopyWithImpl<
          _$ReceivedQuantityModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReceivedQuantityModelImplToJson(
      this,
    );
  }
}

abstract class _ReceivedQuantityModel implements ReceivedQuantityModel {
  factory _ReceivedQuantityModel(
          {@HiveField(0) required final double? qty,
          @HiveField(1) required final DateTime? receivedDateTime}) =
      _$ReceivedQuantityModelImpl;

  factory _ReceivedQuantityModel.fromJson(Map<String, dynamic> json) =
      _$ReceivedQuantityModelImpl.fromJson;

  @override
  @HiveField(0)
  double? get qty;
  @override
  @HiveField(1)
  DateTime? get receivedDateTime;

  /// Create a copy of ReceivedQuantityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReceivedQuantityModelImplCopyWith<_$ReceivedQuantityModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

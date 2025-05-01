// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_payment_method_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CashPaymentMethodModel _$CashPaymentMethodModelFromJson(
    Map<String, dynamic> json) {
  return _CashPaymentMethodModel.fromJson(json);
}

/// @nodoc
mixin _$CashPaymentMethodModel {
  @HiveField(0)
  String? get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get name => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get icon => throw _privateConstructorUsedError;

  /// Serializes this CashPaymentMethodModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CashPaymentMethodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CashPaymentMethodModelCopyWith<CashPaymentMethodModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CashPaymentMethodModelCopyWith<$Res> {
  factory $CashPaymentMethodModelCopyWith(CashPaymentMethodModel value,
          $Res Function(CashPaymentMethodModel) then) =
      _$CashPaymentMethodModelCopyWithImpl<$Res, CashPaymentMethodModel>;
  @useResult
  $Res call(
      {@HiveField(0) String? id,
      @HiveField(1) String? name,
      @HiveField(2) String? icon});
}

/// @nodoc
class _$CashPaymentMethodModelCopyWithImpl<$Res,
        $Val extends CashPaymentMethodModel>
    implements $CashPaymentMethodModelCopyWith<$Res> {
  _$CashPaymentMethodModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CashPaymentMethodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? icon = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CashPaymentMethodModelImplCopyWith<$Res>
    implements $CashPaymentMethodModelCopyWith<$Res> {
  factory _$$CashPaymentMethodModelImplCopyWith(
          _$CashPaymentMethodModelImpl value,
          $Res Function(_$CashPaymentMethodModelImpl) then) =
      __$$CashPaymentMethodModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String? id,
      @HiveField(1) String? name,
      @HiveField(2) String? icon});
}

/// @nodoc
class __$$CashPaymentMethodModelImplCopyWithImpl<$Res>
    extends _$CashPaymentMethodModelCopyWithImpl<$Res,
        _$CashPaymentMethodModelImpl>
    implements _$$CashPaymentMethodModelImplCopyWith<$Res> {
  __$$CashPaymentMethodModelImplCopyWithImpl(
      _$CashPaymentMethodModelImpl _value,
      $Res Function(_$CashPaymentMethodModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CashPaymentMethodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? icon = freezed,
  }) {
    return _then(_$CashPaymentMethodModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CashPaymentMethodModelImpl implements _CashPaymentMethodModel {
  _$CashPaymentMethodModelImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) required this.name,
      @HiveField(2) required this.icon});

  factory _$CashPaymentMethodModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CashPaymentMethodModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? id;
  @override
  @HiveField(1)
  final String? name;
  @override
  @HiveField(2)
  final String? icon;

  @override
  String toString() {
    return 'CashPaymentMethodModel(id: $id, name: $name, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashPaymentMethodModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, icon);

  /// Create a copy of CashPaymentMethodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CashPaymentMethodModelImplCopyWith<_$CashPaymentMethodModelImpl>
      get copyWith => __$$CashPaymentMethodModelImplCopyWithImpl<
          _$CashPaymentMethodModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CashPaymentMethodModelImplToJson(
      this,
    );
  }
}

abstract class _CashPaymentMethodModel implements CashPaymentMethodModel {
  factory _CashPaymentMethodModel(
          {@HiveField(0) required final String? id,
          @HiveField(1) required final String? name,
          @HiveField(2) required final String? icon}) =
      _$CashPaymentMethodModelImpl;

  factory _CashPaymentMethodModel.fromJson(Map<String, dynamic> json) =
      _$CashPaymentMethodModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get id;
  @override
  @HiveField(1)
  String? get name;
  @override
  @HiveField(2)
  String? get icon;

  /// Create a copy of CashPaymentMethodModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CashPaymentMethodModelImplCopyWith<_$CashPaymentMethodModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

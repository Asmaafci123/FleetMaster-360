// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_login_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdminLoginDataModel _$AdminLoginDataModelFromJson(Map<String, dynamic> json) {
  return _AdminLoginDataModel.fromJson(json);
}

/// @nodoc
mixin _$AdminLoginDataModel {
  @HiveField(0)
  TokenModel get tokenModel => throw _privateConstructorUsedError;
  @HiveField(1)
  int? get userNumber => throw _privateConstructorUsedError;
  @HiveField(2)
  bool? get termsAndConditionsAccept => throw _privateConstructorUsedError;

  /// Serializes this AdminLoginDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdminLoginDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdminLoginDataModelCopyWith<AdminLoginDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminLoginDataModelCopyWith<$Res> {
  factory $AdminLoginDataModelCopyWith(
          AdminLoginDataModel value, $Res Function(AdminLoginDataModel) then) =
      _$AdminLoginDataModelCopyWithImpl<$Res, AdminLoginDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) TokenModel tokenModel,
      @HiveField(1) int? userNumber,
      @HiveField(2) bool? termsAndConditionsAccept});

  $TokenModelCopyWith<$Res> get tokenModel;
}

/// @nodoc
class _$AdminLoginDataModelCopyWithImpl<$Res, $Val extends AdminLoginDataModel>
    implements $AdminLoginDataModelCopyWith<$Res> {
  _$AdminLoginDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdminLoginDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tokenModel = null,
    Object? userNumber = freezed,
    Object? termsAndConditionsAccept = freezed,
  }) {
    return _then(_value.copyWith(
      tokenModel: null == tokenModel
          ? _value.tokenModel
          : tokenModel // ignore: cast_nullable_to_non_nullable
              as TokenModel,
      userNumber: freezed == userNumber
          ? _value.userNumber
          : userNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      termsAndConditionsAccept: freezed == termsAndConditionsAccept
          ? _value.termsAndConditionsAccept
          : termsAndConditionsAccept // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }

  /// Create a copy of AdminLoginDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TokenModelCopyWith<$Res> get tokenModel {
    return $TokenModelCopyWith<$Res>(_value.tokenModel, (value) {
      return _then(_value.copyWith(tokenModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AdminLoginDataModelImplCopyWith<$Res>
    implements $AdminLoginDataModelCopyWith<$Res> {
  factory _$$AdminLoginDataModelImplCopyWith(_$AdminLoginDataModelImpl value,
          $Res Function(_$AdminLoginDataModelImpl) then) =
      __$$AdminLoginDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) TokenModel tokenModel,
      @HiveField(1) int? userNumber,
      @HiveField(2) bool? termsAndConditionsAccept});

  @override
  $TokenModelCopyWith<$Res> get tokenModel;
}

/// @nodoc
class __$$AdminLoginDataModelImplCopyWithImpl<$Res>
    extends _$AdminLoginDataModelCopyWithImpl<$Res, _$AdminLoginDataModelImpl>
    implements _$$AdminLoginDataModelImplCopyWith<$Res> {
  __$$AdminLoginDataModelImplCopyWithImpl(_$AdminLoginDataModelImpl _value,
      $Res Function(_$AdminLoginDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AdminLoginDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tokenModel = null,
    Object? userNumber = freezed,
    Object? termsAndConditionsAccept = freezed,
  }) {
    return _then(_$AdminLoginDataModelImpl(
      tokenModel: null == tokenModel
          ? _value.tokenModel
          : tokenModel // ignore: cast_nullable_to_non_nullable
              as TokenModel,
      userNumber: freezed == userNumber
          ? _value.userNumber
          : userNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      termsAndConditionsAccept: freezed == termsAndConditionsAccept
          ? _value.termsAndConditionsAccept
          : termsAndConditionsAccept // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminLoginDataModelImpl implements _AdminLoginDataModel {
  _$AdminLoginDataModelImpl(
      {@HiveField(0) required this.tokenModel,
      @HiveField(1) required this.userNumber,
      @HiveField(2) required this.termsAndConditionsAccept});

  factory _$AdminLoginDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminLoginDataModelImplFromJson(json);

  @override
  @HiveField(0)
  final TokenModel tokenModel;
  @override
  @HiveField(1)
  final int? userNumber;
  @override
  @HiveField(2)
  final bool? termsAndConditionsAccept;

  @override
  String toString() {
    return 'AdminLoginDataModel(tokenModel: $tokenModel, userNumber: $userNumber, termsAndConditionsAccept: $termsAndConditionsAccept)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminLoginDataModelImpl &&
            (identical(other.tokenModel, tokenModel) ||
                other.tokenModel == tokenModel) &&
            (identical(other.userNumber, userNumber) ||
                other.userNumber == userNumber) &&
            (identical(
                    other.termsAndConditionsAccept, termsAndConditionsAccept) ||
                other.termsAndConditionsAccept == termsAndConditionsAccept));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, tokenModel, userNumber, termsAndConditionsAccept);

  /// Create a copy of AdminLoginDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminLoginDataModelImplCopyWith<_$AdminLoginDataModelImpl> get copyWith =>
      __$$AdminLoginDataModelImplCopyWithImpl<_$AdminLoginDataModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminLoginDataModelImplToJson(
      this,
    );
  }
}

abstract class _AdminLoginDataModel implements AdminLoginDataModel {
  factory _AdminLoginDataModel(
          {@HiveField(0) required final TokenModel tokenModel,
          @HiveField(1) required final int? userNumber,
          @HiveField(2) required final bool? termsAndConditionsAccept}) =
      _$AdminLoginDataModelImpl;

  factory _AdminLoginDataModel.fromJson(Map<String, dynamic> json) =
      _$AdminLoginDataModelImpl.fromJson;

  @override
  @HiveField(0)
  TokenModel get tokenModel;
  @override
  @HiveField(1)
  int? get userNumber;
  @override
  @HiveField(2)
  bool? get termsAndConditionsAccept;

  /// Create a copy of AdminLoginDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdminLoginDataModelImplCopyWith<_$AdminLoginDataModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

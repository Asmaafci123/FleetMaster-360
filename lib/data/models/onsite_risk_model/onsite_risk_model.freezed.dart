// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onsite_risk_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OnSiteRiskModel _$OnSiteRiskModelFromJson(Map<String, dynamic> json) {
  return _OnSiteRiskModel.fromJson(json);
}

/// @nodoc
mixin _$OnSiteRiskModel {
  @HiveField(0)
  int get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String get name => throw _privateConstructorUsedError;
  @HiveField(2)
  String get category => throw _privateConstructorUsedError;
  @HiveField(3)
  List<String> get waysToDealWithOnSiteRisk =>
      throw _privateConstructorUsedError;

  /// Serializes this OnSiteRiskModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OnSiteRiskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OnSiteRiskModelCopyWith<OnSiteRiskModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnSiteRiskModelCopyWith<$Res> {
  factory $OnSiteRiskModelCopyWith(
          OnSiteRiskModel value, $Res Function(OnSiteRiskModel) then) =
      _$OnSiteRiskModelCopyWithImpl<$Res, OnSiteRiskModel>;
  @useResult
  $Res call(
      {@HiveField(0) int id,
      @HiveField(1) String name,
      @HiveField(2) String category,
      @HiveField(3) List<String> waysToDealWithOnSiteRisk});
}

/// @nodoc
class _$OnSiteRiskModelCopyWithImpl<$Res, $Val extends OnSiteRiskModel>
    implements $OnSiteRiskModelCopyWith<$Res> {
  _$OnSiteRiskModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OnSiteRiskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? waysToDealWithOnSiteRisk = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      waysToDealWithOnSiteRisk: null == waysToDealWithOnSiteRisk
          ? _value.waysToDealWithOnSiteRisk
          : waysToDealWithOnSiteRisk // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OnSiteRiskModelImplCopyWith<$Res>
    implements $OnSiteRiskModelCopyWith<$Res> {
  factory _$$OnSiteRiskModelImplCopyWith(_$OnSiteRiskModelImpl value,
          $Res Function(_$OnSiteRiskModelImpl) then) =
      __$$OnSiteRiskModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int id,
      @HiveField(1) String name,
      @HiveField(2) String category,
      @HiveField(3) List<String> waysToDealWithOnSiteRisk});
}

/// @nodoc
class __$$OnSiteRiskModelImplCopyWithImpl<$Res>
    extends _$OnSiteRiskModelCopyWithImpl<$Res, _$OnSiteRiskModelImpl>
    implements _$$OnSiteRiskModelImplCopyWith<$Res> {
  __$$OnSiteRiskModelImplCopyWithImpl(
      _$OnSiteRiskModelImpl _value, $Res Function(_$OnSiteRiskModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of OnSiteRiskModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? category = null,
    Object? waysToDealWithOnSiteRisk = null,
  }) {
    return _then(_$OnSiteRiskModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      waysToDealWithOnSiteRisk: null == waysToDealWithOnSiteRisk
          ? _value._waysToDealWithOnSiteRisk
          : waysToDealWithOnSiteRisk // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OnSiteRiskModelImpl implements _OnSiteRiskModel {
  _$OnSiteRiskModelImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) required this.name,
      @HiveField(2) required this.category,
      @HiveField(3) required final List<String> waysToDealWithOnSiteRisk})
      : _waysToDealWithOnSiteRisk = waysToDealWithOnSiteRisk;

  factory _$OnSiteRiskModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OnSiteRiskModelImplFromJson(json);

  @override
  @HiveField(0)
  final int id;
  @override
  @HiveField(1)
  final String name;
  @override
  @HiveField(2)
  final String category;
  final List<String> _waysToDealWithOnSiteRisk;
  @override
  @HiveField(3)
  List<String> get waysToDealWithOnSiteRisk {
    if (_waysToDealWithOnSiteRisk is EqualUnmodifiableListView)
      return _waysToDealWithOnSiteRisk;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_waysToDealWithOnSiteRisk);
  }

  @override
  String toString() {
    return 'OnSiteRiskModel(id: $id, name: $name, category: $category, waysToDealWithOnSiteRisk: $waysToDealWithOnSiteRisk)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnSiteRiskModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(
                other._waysToDealWithOnSiteRisk, _waysToDealWithOnSiteRisk));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, category,
      const DeepCollectionEquality().hash(_waysToDealWithOnSiteRisk));

  /// Create a copy of OnSiteRiskModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OnSiteRiskModelImplCopyWith<_$OnSiteRiskModelImpl> get copyWith =>
      __$$OnSiteRiskModelImplCopyWithImpl<_$OnSiteRiskModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OnSiteRiskModelImplToJson(
      this,
    );
  }
}

abstract class _OnSiteRiskModel implements OnSiteRiskModel {
  factory _OnSiteRiskModel(
          {@HiveField(0) required final int id,
          @HiveField(1) required final String name,
          @HiveField(2) required final String category,
          @HiveField(3) required final List<String> waysToDealWithOnSiteRisk}) =
      _$OnSiteRiskModelImpl;

  factory _OnSiteRiskModel.fromJson(Map<String, dynamic> json) =
      _$OnSiteRiskModelImpl.fromJson;

  @override
  @HiveField(0)
  int get id;
  @override
  @HiveField(1)
  String get name;
  @override
  @HiveField(2)
  String get category;
  @override
  @HiveField(3)
  List<String> get waysToDealWithOnSiteRisk;

  /// Create a copy of OnSiteRiskModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OnSiteRiskModelImplCopyWith<_$OnSiteRiskModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

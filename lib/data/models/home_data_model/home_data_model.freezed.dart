// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_data_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HomeDataModel _$HomeDataModelFromJson(Map<String, dynamic> json) {
  return _HomeDataModel.fromJson(json);
}

/// @nodoc
mixin _$HomeDataModel {
  @HiveField(0)
  bool? get isConverted => throw _privateConstructorUsedError;
  @HiveField(1)
  UserModel get driver => throw _privateConstructorUsedError;
  @HiveField(2)
  List<TripModel> get trips => throw _privateConstructorUsedError;
  @HiveField(3)
  int get userUnSeenNotificationCount => throw _privateConstructorUsedError;
  @HiveField(4)
  LocationModel? get plant => throw _privateConstructorUsedError;
  @HiveField(5)
  String? get screen => throw _privateConstructorUsedError;

  /// Serializes this HomeDataModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HomeDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeDataModelCopyWith<HomeDataModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeDataModelCopyWith<$Res> {
  factory $HomeDataModelCopyWith(
          HomeDataModel value, $Res Function(HomeDataModel) then) =
      _$HomeDataModelCopyWithImpl<$Res, HomeDataModel>;
  @useResult
  $Res call(
      {@HiveField(0) bool? isConverted,
      @HiveField(1) UserModel driver,
      @HiveField(2) List<TripModel> trips,
      @HiveField(3) int userUnSeenNotificationCount,
      @HiveField(4) LocationModel? plant,
      @HiveField(5) String? screen});

  $UserModelCopyWith<$Res> get driver;
  $LocationModelCopyWith<$Res>? get plant;
}

/// @nodoc
class _$HomeDataModelCopyWithImpl<$Res, $Val extends HomeDataModel>
    implements $HomeDataModelCopyWith<$Res> {
  _$HomeDataModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConverted = freezed,
    Object? driver = null,
    Object? trips = null,
    Object? userUnSeenNotificationCount = null,
    Object? plant = freezed,
    Object? screen = freezed,
  }) {
    return _then(_value.copyWith(
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
      driver: null == driver
          ? _value.driver
          : driver // ignore: cast_nullable_to_non_nullable
              as UserModel,
      trips: null == trips
          ? _value.trips
          : trips // ignore: cast_nullable_to_non_nullable
              as List<TripModel>,
      userUnSeenNotificationCount: null == userUnSeenNotificationCount
          ? _value.userUnSeenNotificationCount
          : userUnSeenNotificationCount // ignore: cast_nullable_to_non_nullable
              as int,
      plant: freezed == plant
          ? _value.plant
          : plant // ignore: cast_nullable_to_non_nullable
              as LocationModel?,
      screen: freezed == screen
          ? _value.screen
          : screen // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of HomeDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res> get driver {
    return $UserModelCopyWith<$Res>(_value.driver, (value) {
      return _then(_value.copyWith(driver: value) as $Val);
    });
  }

  /// Create a copy of HomeDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res>? get plant {
    if (_value.plant == null) {
      return null;
    }

    return $LocationModelCopyWith<$Res>(_value.plant!, (value) {
      return _then(_value.copyWith(plant: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HomeDataModelImplCopyWith<$Res>
    implements $HomeDataModelCopyWith<$Res> {
  factory _$$HomeDataModelImplCopyWith(
          _$HomeDataModelImpl value, $Res Function(_$HomeDataModelImpl) then) =
      __$$HomeDataModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) bool? isConverted,
      @HiveField(1) UserModel driver,
      @HiveField(2) List<TripModel> trips,
      @HiveField(3) int userUnSeenNotificationCount,
      @HiveField(4) LocationModel? plant,
      @HiveField(5) String? screen});

  @override
  $UserModelCopyWith<$Res> get driver;
  @override
  $LocationModelCopyWith<$Res>? get plant;
}

/// @nodoc
class __$$HomeDataModelImplCopyWithImpl<$Res>
    extends _$HomeDataModelCopyWithImpl<$Res, _$HomeDataModelImpl>
    implements _$$HomeDataModelImplCopyWith<$Res> {
  __$$HomeDataModelImplCopyWithImpl(
      _$HomeDataModelImpl _value, $Res Function(_$HomeDataModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeDataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConverted = freezed,
    Object? driver = null,
    Object? trips = null,
    Object? userUnSeenNotificationCount = null,
    Object? plant = freezed,
    Object? screen = freezed,
  }) {
    return _then(_$HomeDataModelImpl(
      isConverted: freezed == isConverted
          ? _value.isConverted
          : isConverted // ignore: cast_nullable_to_non_nullable
              as bool?,
      driver: null == driver
          ? _value.driver
          : driver // ignore: cast_nullable_to_non_nullable
              as UserModel,
      trips: null == trips
          ? _value._trips
          : trips // ignore: cast_nullable_to_non_nullable
              as List<TripModel>,
      userUnSeenNotificationCount: null == userUnSeenNotificationCount
          ? _value.userUnSeenNotificationCount
          : userUnSeenNotificationCount // ignore: cast_nullable_to_non_nullable
              as int,
      plant: freezed == plant
          ? _value.plant
          : plant // ignore: cast_nullable_to_non_nullable
              as LocationModel?,
      screen: freezed == screen
          ? _value.screen
          : screen // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HomeDataModelImpl implements _HomeDataModel {
  _$HomeDataModelImpl(
      {@HiveField(0) this.isConverted,
      @HiveField(1) required this.driver,
      @HiveField(2) required final List<TripModel> trips,
      @HiveField(3) required this.userUnSeenNotificationCount,
      @HiveField(4) required this.plant,
      @HiveField(5) required this.screen})
      : _trips = trips;

  factory _$HomeDataModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HomeDataModelImplFromJson(json);

  @override
  @HiveField(0)
  final bool? isConverted;
  @override
  @HiveField(1)
  final UserModel driver;
  final List<TripModel> _trips;
  @override
  @HiveField(2)
  List<TripModel> get trips {
    if (_trips is EqualUnmodifiableListView) return _trips;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_trips);
  }

  @override
  @HiveField(3)
  final int userUnSeenNotificationCount;
  @override
  @HiveField(4)
  final LocationModel? plant;
  @override
  @HiveField(5)
  final String? screen;

  @override
  String toString() {
    return 'HomeDataModel(isConverted: $isConverted, driver: $driver, trips: $trips, userUnSeenNotificationCount: $userUnSeenNotificationCount, plant: $plant, screen: $screen)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeDataModelImpl &&
            (identical(other.isConverted, isConverted) ||
                other.isConverted == isConverted) &&
            (identical(other.driver, driver) || other.driver == driver) &&
            const DeepCollectionEquality().equals(other._trips, _trips) &&
            (identical(other.userUnSeenNotificationCount,
                    userUnSeenNotificationCount) ||
                other.userUnSeenNotificationCount ==
                    userUnSeenNotificationCount) &&
            (identical(other.plant, plant) || other.plant == plant) &&
            (identical(other.screen, screen) || other.screen == screen));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      isConverted,
      driver,
      const DeepCollectionEquality().hash(_trips),
      userUnSeenNotificationCount,
      plant,
      screen);

  /// Create a copy of HomeDataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeDataModelImplCopyWith<_$HomeDataModelImpl> get copyWith =>
      __$$HomeDataModelImplCopyWithImpl<_$HomeDataModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HomeDataModelImplToJson(
      this,
    );
  }
}

abstract class _HomeDataModel implements HomeDataModel {
  factory _HomeDataModel(
      {@HiveField(0) final bool? isConverted,
      @HiveField(1) required final UserModel driver,
      @HiveField(2) required final List<TripModel> trips,
      @HiveField(3) required final int userUnSeenNotificationCount,
      @HiveField(4) required final LocationModel? plant,
      @HiveField(5) required final String? screen}) = _$HomeDataModelImpl;

  factory _HomeDataModel.fromJson(Map<String, dynamic> json) =
      _$HomeDataModelImpl.fromJson;

  @override
  @HiveField(0)
  bool? get isConverted;
  @override
  @HiveField(1)
  UserModel get driver;
  @override
  @HiveField(2)
  List<TripModel> get trips;
  @override
  @HiveField(3)
  int get userUnSeenNotificationCount;
  @override
  @HiveField(4)
  LocationModel? get plant;
  @override
  @HiveField(5)
  String? get screen;

  /// Create a copy of HomeDataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeDataModelImplCopyWith<_$HomeDataModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

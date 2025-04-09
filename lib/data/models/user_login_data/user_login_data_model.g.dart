// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_login_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserLoginDataModelImpl _$$UserLoginDataModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UserLoginDataModelImpl(
      tokenModel:
          TokenModel.fromJson(json['tokenModel'] as Map<String, dynamic>),
      userNumber: (json['userNumber'] as num?)?.toInt(),
      termsAndConditionsAccept: json['termsAndConditionsAccept'] as bool?,
    );

Map<String, dynamic> _$$UserLoginDataModelImplToJson(
        _$UserLoginDataModelImpl instance) =>
    <String, dynamic>{
      'tokenModel': instance.tokenModel,
      'userNumber': instance.userNumber,
      'termsAndConditionsAccept': instance.termsAndConditionsAccept,
    };

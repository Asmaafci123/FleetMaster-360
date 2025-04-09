// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'destination_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LocationModelImpl _$$LocationModelImplFromJson(Map<String, dynamic> json) =>
    _$LocationModelImpl(
      customerName: json['customerName'] as String?,
      customerPhoneNumber: json['customerPhoneNumber'] as String?,
      recipientName: json['recipientName'] as String?,
      recipientPhoneNumber: json['recipientPhoneNumber'] as String?,
      status: json['status'] as String?,
      from: json['from'] as String?,
      to: json['to'] as String?,
      dateFrom: json['dateFrom'] as String?,
      dateTo: json['dateTo'] as String?,
      latFrom: (json['latFrom'] as num?)?.toDouble(),
      latTo: (json['latTo'] as num?)?.toDouble(),
      qty: (json['qty'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$LocationModelImplToJson(_$LocationModelImpl instance) =>
    <String, dynamic>{
      'customerName': instance.customerName,
      'customerPhoneNumber': instance.customerPhoneNumber,
      'recipientName': instance.recipientName,
      'recipientPhoneNumber': instance.recipientPhoneNumber,
      'status': instance.status,
      'from': instance.from,
      'to': instance.to,
      'dateFrom': instance.dateFrom,
      'dateTo': instance.dateTo,
      'latFrom': instance.latFrom,
      'latTo': instance.latTo,
      'qty': instance.qty,
    };

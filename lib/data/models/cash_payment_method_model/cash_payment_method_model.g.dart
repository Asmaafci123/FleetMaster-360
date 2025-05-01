// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_payment_method_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CashPaymentMethodModelAdapter
    extends TypeAdapter<CashPaymentMethodModel> {
  @override
  final int typeId = 73;

  @override
  CashPaymentMethodModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CashPaymentMethodModel(
      id: fields[0] as String?,
      name: fields[1] as String?,
      icon: fields[2] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, CashPaymentMethodModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.icon);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CashPaymentMethodModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CashPaymentMethodModelImpl _$$CashPaymentMethodModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CashPaymentMethodModelImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$$CashPaymentMethodModelImplToJson(
        _$CashPaymentMethodModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
    };

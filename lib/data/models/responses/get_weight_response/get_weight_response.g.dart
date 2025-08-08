// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_weight_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetWeightResponseModelAdapter
    extends TypeAdapter<GetWeightResponseModel> {
  @override
  final int typeId = 251;

  @override
  GetWeightResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetWeightResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as WeightDataModel?,
    );
  }

  @override
  void write(BinaryWriter writer, GetWeightResponseModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.flag)
      ..writeByte(1)
      ..write(obj.message)
      ..writeByte(2)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetWeightResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetWeightResponseModelImpl _$$GetWeightResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetWeightResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : WeightDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetWeightResponseModelImplToJson(
        _$GetWeightResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };

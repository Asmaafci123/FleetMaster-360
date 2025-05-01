// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_risks_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetAllRisksResponseModelAdapter
    extends TypeAdapter<GetAllRisksResponseModel> {
  @override
  final int typeId = 2;

  @override
  GetAllRisksResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetAllRisksResponseModel(
      message: fields[0] as String,
      data: (fields[1] as List).cast<RiskModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, GetAllRisksResponseModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.message)
      ..writeByte(1)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetAllRisksResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetAllRisksResponseModelImpl _$$GetAllRisksResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetAllRisksResponseModelImpl(
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => RiskModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$GetAllRisksResponseModelImplToJson(
        _$GetAllRisksResponseModelImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_take5_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetTake5ResponseModelAdapter extends TypeAdapter<GetTake5ResponseModel> {
  @override
  final int typeId = 112;

  @override
  GetTake5ResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetTake5ResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: fields[2] as Take5DataModel?,
    );
  }

  @override
  void write(BinaryWriter writer, GetTake5ResponseModel obj) {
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
      other is GetTake5ResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetTake5ResponseModelImpl _$$GetTake5ResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$GetTake5ResponseModelImpl(
      flag: json['flag'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : Take5DataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$GetTake5ResponseModelImplToJson(
        _$GetTake5ResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };

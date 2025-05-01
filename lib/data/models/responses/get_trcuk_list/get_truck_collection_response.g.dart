// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_truck_collection_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GetTucksCollectionResponseModelAdapter
    extends TypeAdapter<GetTucksCollectionResponseModel> {
  @override
  final int typeId = 21;

  @override
  GetTucksCollectionResponseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GetTucksCollectionResponseModel(
      flag: fields[0] as bool,
      message: fields[1] as String,
      data: (fields[2] as List).cast<TruckModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, GetTucksCollectionResponseModel obj) {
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
      other is GetTucksCollectionResponseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetTucksCollectionResponseModelImpl
    _$$GetTucksCollectionResponseModelImplFromJson(Map<String, dynamic> json) =>
        _$GetTucksCollectionResponseModelImpl(
          flag: json['flag'] as bool,
          message: json['message'] as String,
          data: (json['data'] as List<dynamic>)
              .map((e) => TruckModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$GetTucksCollectionResponseModelImplToJson(
        _$GetTucksCollectionResponseModelImpl instance) =>
    <String, dynamic>{
      'flag': instance.flag,
      'message': instance.message,
      'data': instance.data,
    };

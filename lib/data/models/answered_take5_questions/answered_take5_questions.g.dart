// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'answered_take5_questions.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AnsweredTake5QuestionsModelAdapter
    extends TypeAdapter<AnsweredTake5QuestionsModel> {
  @override
  final int typeId = 120;

  @override
  AnsweredTake5QuestionsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AnsweredTake5QuestionsModel(
      falseIds: (fields[0] as List).cast<int>(),
      start: fields[1] as DateTime?,
      end: fields[2] as DateTime?,
      lat: fields[3] as double?,
      lng: fields[4] as double?,
    );
  }

  @override
  void write(BinaryWriter writer, AnsweredTake5QuestionsModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.falseIds)
      ..writeByte(1)
      ..write(obj.start)
      ..writeByte(2)
      ..write(obj.end)
      ..writeByte(3)
      ..write(obj.lat)
      ..writeByte(4)
      ..write(obj.lng);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnsweredTake5QuestionsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnsweredTake5QuestionsModelImpl _$$AnsweredTake5QuestionsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AnsweredTake5QuestionsModelImpl(
      falseIds: (json['falseIds'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      start: json['start'] == null
          ? null
          : DateTime.parse(json['start'] as String),
      end: json['end'] == null ? null : DateTime.parse(json['end'] as String),
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$AnsweredTake5QuestionsModelImplToJson(
        _$AnsweredTake5QuestionsModelImpl instance) =>
    <String, dynamic>{
      'falseIds': instance.falseIds,
      'start': instance.start?.toIso8601String(),
      'end': instance.end?.toIso8601String(),
      'lat': instance.lat,
      'lng': instance.lng,
    };

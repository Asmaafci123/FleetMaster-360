// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_stop_end_time_data_info_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SendStopEndTimeDataInfoModelAdapter
    extends TypeAdapter<SendStopEndTimeDataInfoModel> {
  @override
  final int typeId = 330;

  @override
  SendStopEndTimeDataInfoModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SendStopEndTimeDataInfoModel(
      isConverted: fields[0] as bool?,
      maintenanceFeedback: fields[1] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, SendStopEndTimeDataInfoModel obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.isConverted)
      ..writeByte(1)
      ..write(obj.maintenanceFeedback);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SendStopEndTimeDataInfoModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SendStopEndTimeDataInfoModelImpl _$$SendStopEndTimeDataInfoModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SendStopEndTimeDataInfoModelImpl(
      isConverted: json['isConverted'] as bool?,
      maintenanceFeedback: json['maintenanceFeedback'] as String?,
    );

Map<String, dynamic> _$$SendStopEndTimeDataInfoModelImplToJson(
        _$SendStopEndTimeDataInfoModelImpl instance) =>
    <String, dynamic>{
      'isConverted': instance.isConverted,
      'maintenanceFeedback': instance.maintenanceFeedback,
    };

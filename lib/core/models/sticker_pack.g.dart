// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sticker_pack.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class StickerPackAdapter extends TypeAdapter<StickerPack> {
  @override
  final int typeId = 0;

  @override
  StickerPack read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StickerPack(
      id: fields[0] as String,
      name: fields[1] as String,
      publisher: fields[2] as String,
      stickerPaths: (fields[3] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, StickerPack obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.publisher)
      ..writeByte(3)
      ..write(obj.stickerPaths);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StickerPackAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

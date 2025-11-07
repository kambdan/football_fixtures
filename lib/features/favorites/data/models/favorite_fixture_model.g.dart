// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_fixture_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FavoriteFixtureModelAdapter extends TypeAdapter<FavoriteFixtureModel> {
  @override
  final int typeId = 0;

  @override
  FavoriteFixtureModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FavoriteFixtureModel(
      id: fields[0] as String,
      customName: fields[1] as String,
      fixtureJson: (fields[2] as Map).cast<String, dynamic>(),
      createdAt: fields[3] as DateTime,
      updatedAt: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, FavoriteFixtureModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.customName)
      ..writeByte(2)
      ..write(obj.fixtureJson)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteFixtureModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

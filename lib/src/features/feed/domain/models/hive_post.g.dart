// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_post.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HivePostAdapter extends TypeAdapter<HivePost> {
  @override
  final int typeId = 2;

  @override
  HivePost read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HivePost(
      id: fields[0] as String,
      privacy: fields[1] as String?,
      postedAt: fields[2] as String,
      caption: fields[3] as String?,
      attachment: (fields[4] as List?)?.cast<String>(),
      reactionCount: fields[5] as int?,
      commentCount: fields[6] as int?,
      tags: (fields[7] as List).cast<String>(),
      postedById: fields[8] as String,
      postedByName: fields[9] as String,
      postedByImageUrl: fields[10] as String,
      bindedPost: fields[11] as HivePost?,
      bindedPostId: fields[12] as String?,
      bindedPostCount: fields[13] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, HivePost obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.privacy)
      ..writeByte(2)
      ..write(obj.postedAt)
      ..writeByte(3)
      ..write(obj.caption)
      ..writeByte(4)
      ..write(obj.attachment)
      ..writeByte(5)
      ..write(obj.reactionCount)
      ..writeByte(6)
      ..write(obj.commentCount)
      ..writeByte(7)
      ..write(obj.tags)
      ..writeByte(8)
      ..write(obj.postedById)
      ..writeByte(9)
      ..write(obj.postedByName)
      ..writeByte(10)
      ..write(obj.postedByImageUrl)
      ..writeByte(11)
      ..write(obj.bindedPost)
      ..writeByte(12)
      ..write(obj.bindedPostId)
      ..writeByte(13)
      ..write(obj.bindedPostCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HivePostAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

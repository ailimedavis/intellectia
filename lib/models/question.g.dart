// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuestionAdapter extends TypeAdapter<Question> {
  @override
  final int typeId = 0;

  @override
  Question read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Question(
      id: fields[0] as String,
      statement: fields[1] as String,
      isAlternatives: fields[2] as bool,
      correctAnswers: (fields[3] as List).cast<String>(),
      listWrongAnswers: (fields[4] as List?)?.cast<String>(),
      level: fields[5] as int,
      listSubQuestions: (fields[6] as List?)?.cast<String>(),
      isEnabled: fields[7] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Question obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.statement)
      ..writeByte(2)
      ..write(obj.isAlternatives)
      ..writeByte(3)
      ..write(obj.correctAnswers)
      ..writeByte(4)
      ..write(obj.listWrongAnswers)
      ..writeByte(5)
      ..write(obj.level)
      ..writeByte(6)
      ..write(obj.listSubQuestions)
      ..writeByte(7)
      ..write(obj.isEnabled);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

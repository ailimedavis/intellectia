import 'package:hive_flutter/hive_flutter.dart';

part "question.g.dart";

@HiveType(typeId: 0)
class Question extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String statement; //enunciado

  @HiveField(2)
  bool isAlternatives;
  @HiveField(3)
  List<String> correctAnswers;

  @HiveField(4)
  List<String>? listWrongAnswers;

  @HiveField(5)
  int level;

  @HiveField(6)
  List<String>? listSubQuestions;

  @HiveField(7)
  bool isEnabled;

  Question({
    required this.id,
    required this.statement,
    required this.isAlternatives,
    required this.correctAnswers,
    this.listWrongAnswers,
    required this.level,
    this.listSubQuestions,
    required this.isEnabled,
  });

  Question.fromMap(Map<String, dynamic> map)
      : id = map["id"],
        statement = map["statement"],
        isAlternatives = map["isAlternatives"],
        correctAnswers = (map["correctAnswers"] as String).split(";"),
        listWrongAnswers = (map["listWrongAnswers"] != null)
            ? (map["listWrongAnswers"] as String).split(";")
            : null,
        listSubQuestions = (map["subQuestions"] != null)
            ? (map["subQuestions"] as String).split(";")
            : null,
        level = map["level"],
        isEnabled = map["isEnabled"] ?? true;

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "statement": statement,
      "isAlternatives": isAlternatives,
      "correctAnswers": correctAnswers.join(";"),
      "level": level,
      "listWrongAnswers":
          (listWrongAnswers != null) ? listWrongAnswers!.join(";") : null,
      "subQuestions":
          (listSubQuestions != null) ? listSubQuestions!.join(";") : null,
      "isEnabled": isEnabled,
    };
  }

  List<String> getAllAlternativesShuffled() {
    List<String> list = [];
    list.addAll(correctAnswers);
    list.addAll(listWrongAnswers!);
    list.shuffle();
    return list;
  }

  @override
  String toString() {
    return id;
  }
}

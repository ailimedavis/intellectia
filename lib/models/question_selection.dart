// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class QuestionSelection {
  String id;
  int level;
  String statement;
  String statementImage;
  bool isAsset;
  List<String> listWrongImages;
  List<String> listRightImages;
  int amount;
  double rightRate;

  List<QuestionSelectionOption> listOptions;

  QuestionSelection({
    required this.id,
    required this.level,
    required this.statement,
    required this.statementImage,
    required this.isAsset,
    required this.listWrongImages,
    required this.listRightImages,
    required this.amount,
    required this.rightRate,
    required this.listOptions,
  });

  QuestionSelection copyWith({
    String? id,
    int? level,
    String? statement,
    String? statementImage,
    bool? isAsset,
    List<String>? listWrongImages,
    List<String>? listRightImages,
    int? amount,
    double? rightRate,
    List<QuestionSelectionOption>? listOptions,
  }) {
    return QuestionSelection(
      id: id ?? this.id,
      level: level ?? this.level,
      statement: statement ?? this.statement,
      statementImage: statementImage ?? this.statementImage,
      isAsset: isAsset ?? this.isAsset,
      listWrongImages: listWrongImages ?? this.listWrongImages,
      listRightImages: listRightImages ?? this.listRightImages,
      amount: amount ?? this.amount,
      rightRate: rightRate ?? this.rightRate,
      listOptions: listOptions ?? this.listOptions,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'level': level,
      'statement': statement,
      'statementImage': statementImage,
      'isAsset': isAsset,
      'listWrongImages': listWrongImages,
      'listRightImages': listRightImages,
      'amount': amount,
      'rightRate': rightRate,
      'listOptions': listOptions.map((x) => x.toMap()).toList(),
    };
  }

  factory QuestionSelection.fromMap(Map<String, dynamic> map) {
    return QuestionSelection(
      id: map['id'] as String,
      level: map['level'] as int,
      statement: map['statement'] as String,
      statementImage: map['statementImage'] as String,
      isAsset: map['isAsset'] as bool,
      listWrongImages: List<String>.from(
        (map['listWrongImages'] as List<String>),
      ),
      listRightImages: List<String>.from(
        (map['listRightImages'] as List<String>),
      ),
      amount: map['amount'] as int,
      rightRate: map['rightRate'] as double,
      listOptions: List<QuestionSelectionOption>.from(
        (map['listOptions'] as List<int>).map<QuestionSelectionOption>(
          (x) => QuestionSelectionOption.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory QuestionSelection.fromJson(String source) =>
      QuestionSelection.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'QuestionSelection(id: $id, level: $level, statement: $statement, statementImage: $statementImage, isAsset: $isAsset, listWrongImages: $listWrongImages, listRightImages: $listRightImages, amount: $amount, rightRate: $rightRate, listOptions: $listOptions)';
  }

  @override
  bool operator ==(covariant QuestionSelection other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.level == level &&
        other.statement == statement &&
        other.statementImage == statementImage &&
        other.isAsset == isAsset &&
        listEquals(other.listWrongImages, listWrongImages) &&
        listEquals(other.listRightImages, listRightImages) &&
        other.amount == amount &&
        other.rightRate == rightRate &&
        listEquals(other.listOptions, listOptions);
  }

  @override
  int get hashCode {
    return id.hashCode ^
        level.hashCode ^
        statement.hashCode ^
        statementImage.hashCode ^
        isAsset.hashCode ^
        listWrongImages.hashCode ^
        listRightImages.hashCode ^
        amount.hashCode ^
        rightRate.hashCode ^
        listOptions.hashCode;
  }
}

class QuestionSelectionOption {
  String id;
  String path;
  bool isRight;

  QuestionSelectionOption({
    required this.id,
    required this.path,
    required this.isRight,
  });

  QuestionSelectionOption copyWith({String? id, String? path, bool? isRight}) {
    return QuestionSelectionOption(
      id: id ?? this.id,
      path: path ?? this.path,
      isRight: isRight ?? this.isRight,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'path': path, 'isRight': isRight};
  }

  factory QuestionSelectionOption.fromMap(Map<String, dynamic> map) {
    return QuestionSelectionOption(
      id: map['id'] as String,
      path: map['path'] as String,
      isRight: map['isRight'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory QuestionSelectionOption.fromJson(String source) =>
      QuestionSelectionOption.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() =>
      'QuestionSelectionObject(id: $id, path: $path, isRight: $isRight)';

  @override
  bool operator ==(covariant QuestionSelectionOption other) {
    if (identical(this, other)) return true;

    return other.id == id && other.path == path && other.isRight == isRight;
  }

  @override
  int get hashCode => id.hashCode ^ path.hashCode ^ isRight.hashCode;
}

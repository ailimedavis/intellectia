// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_intellectia/models/question.dart';
import 'package:flutter_intellectia/models/question_selection.dart';

class QuestionModel {
  QuestionType type;
  Question? question;
  QuestionSelection? questionSelection;

  QuestionModel({required this.type, this.question, this.questionSelection});
}

enum QuestionType { alternatives, open, imageSelection }

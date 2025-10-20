import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_intellectia/models/question.dart';
import 'package:flutter_intellectia/models/remote_database.dart';
import 'package:flutter_intellectia/services/firestore_service.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuestionsData {
  QuestionsData._();
  static final _instance = QuestionsData._();

  String? version;

  static QuestionsData get instance {
    return _instance;
  }

  late Box _box;

  Future<void> openBox() async {
    _box = await Hive.openBox("QUESTIONS");
  }

  Future<void> closeBox() async {
    await _box.close();
  }

  Future<void> clearAllQuestions() async {
    await _box.clear();
  }

  Future<bool?> fillWithRemoteQuestions() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    RemoteDatabase remoteDatabase = await RemoteService().fetchQuestions();
    version = prefs.getString("REMOTE_VERSION");

    if (version != null && version == remoteDatabase.version) {
      return true;
    }

    await clearAllQuestions();
    for (Question question in remoteDatabase.questions) {
      if (question.isEnabled) {
        await addQuestion(question);
      }
    }

    version = remoteDatabase.version;
    prefs.setString("REMOTE_VERSION", remoteDatabase.version);

    return null;
  }

  Future<void> fillWithLocalQuestions() async {
    if (getAllQuestions().isNotEmpty) return;

    await clearAllQuestions();
    String jsonFile = await rootBundle.loadString(
      "assets/questions_local_new.json",
    );
    var mapJson = jsonDecode(jsonFile);
    for (dynamic map in (mapJson["questions"] as List<dynamic>)) {
      Question question = Question.fromMap(map);
      if (question.isEnabled) {
        await addQuestion(question);
      }
    }
  }

  Future<void> addQuestion(Question question) async {
    await _box.add(question);
  }

  List<Question> getAllQuestions() {
    return _box.values.map((e) => e as Question).toList();
  }

  List<Question> getQuestionsByLevel(int level) {
    level++;
    List<Question> list =
        getAllQuestions().where((element) => element.level == level).toList();
    list.shuffle();
    return list;
  }
}

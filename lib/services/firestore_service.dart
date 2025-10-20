import 'dart:convert';

import 'package:flutter_intellectia/exceptions/remote_exceptions.dart';
import 'package:flutter_intellectia/models/question.dart';
import 'package:flutter_intellectia/models/remote_database.dart';

import 'package:http/http.dart' as http;

class RemoteService {
  Future<RemoteDatabase> fetchQuestions() async {
    final url = Uri.parse(
      'https://flutter-quizz-a781b-default-rtdb.firebaseio.com/versions.json',
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      List<dynamic> listVersions = json.decode(response.body);
      List<dynamic> listData = listVersions.last["questions"];
      List<Question> listResult = [];

      for (var data in listData) {
        listResult.add(Question.fromMap(data));
      }

      return RemoteDatabase(
        version: listVersions.last["version"],
        questions: listResult,
      );
    } else {
      throw RemoteServerGenericException(
        message: 'Não foi possível conectar-se ao servidor.',
      );
    }
  }
}

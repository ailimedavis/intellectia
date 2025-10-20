import 'dart:math';

import 'package:flutter_intellectia/models/question_selection.dart';
import 'package:uuid/uuid.dart';

class SelectQuestionsData {
  static const String _statementPath =
      "assets/select_questions/statement_image.png";
  static const String _objPath = "assets/select_questions/obj00";

  QuestionSelection getQuestionByLevel({required int level, double? rate}) {
    int amount = 6 + (6 * (level + 1));

    double min = 0.1;
    double max = 0.5;
    rate = min + Random().nextDouble() * (max - min);

    List<String> listStatements = ["laranja", "azul", "verde", "rosa"];

    int objIndex = Random().nextInt(4);
    String statement =
        "Selecione **todos** os animais que tem a mesma forma do da cor **${listStatements[objIndex]}**.";

    List<String> listWrongs =
        [
          "${_objPath}1.png",
          "${_objPath}2.png",
          "${_objPath}3.png",
          "${_objPath}4.png",
        ].where((e) => e != "$_objPath${objIndex + 1}.png").toList();

    List<String> listRights = ["$_objPath${objIndex + 1}.png"];

    List<QuestionSelectionOption> listOptions = [];

    for (int i = 0; i < (amount * (1 - rate)).floor(); i++) {
      listOptions.add(
        QuestionSelectionOption(
          id: Uuid().v1(),
          path: listWrongs[Random().nextInt(listWrongs.length)],
          isRight: false,
        ),
      );
    }

    for (int i = 0; i < (amount * rate).ceil(); i++) {
      listOptions.add(
        QuestionSelectionOption(
          id: Uuid().v1(),
          path: listRights[Random().nextInt(listRights.length)],
          isRight: true,
        ),
      );
    }

    listOptions.shuffle();

    return QuestionSelection(
      id: Uuid().v1(),
      level: level,
      statement: statement,
      statementImage: _statementPath,
      isAsset: true,
      listWrongImages: listWrongs,
      listRightImages: listRights,
      amount: amount,
      rightRate: rate,
      listOptions: listOptions,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/audio_controller.dart';
import 'package:flutter_intellectia/data/questions_data.dart';
import 'package:flutter_intellectia/data/select_questions_data.dart';
import 'package:flutter_intellectia/models/abstract_question.dart';
import 'package:flutter_intellectia/models/question.dart';
import 'package:flutter_intellectia/models/question_selection.dart';

class GameViewModel extends ChangeNotifier {
  //TODO: Configurar rate de questoes de seleção
  double selectionQuestionRate = 0.1;

  final QuestionsData _questionsData = QuestionsData.instance;

  int finalScore = 0;
  int currentLevel = 0;
  List<int> currentPoints = [];

  List<QuestionModel> currentQuestions = [];
  int indexQuestions = 0;

  bool isLoadingQuestions = true;

  String selectedOption = "";
  List<String> currentResponses = [];

  AudioController audioController = AudioController.instance;
  bool audioEnabled = true;

  List<QuestionSelectionOption> listSelected = [];

  Object? showAnswerDialog;
  String? showInfoSnackbar;
  bool showNextPhaseDialog = false;
  bool showEndGame = false;

  void onInitialize() {
    audioEnabled = audioController.isActiveSound!;
  }

  void startGame() async {
    await _questionsData.openBox();
    getQuestionsByLevel();
    isLoadingQuestions = false;
    notifyListeners();

    AudioController.instance.playBGM();
  }

  QuestionModel getCurrentQuestion() {
    return currentQuestions[indexQuestions];
  }

  void getQuestionsByLevel() {
    currentQuestions = [];

    List<QuestionModel> listOrdinaryQuestions =
        _questionsData
            .getQuestionsByLevel(currentLevel)
            .map(
              (e) => QuestionModel(
                type:
                    (e.isAlternatives)
                        ? QuestionType.alternatives
                        : QuestionType.open,
                question: e,
              ),
            )
            .toList();

    List<QuestionModel> listImageSelectionQuestions =
        List.generate(
              10,
              (index) =>
                  SelectQuestionsData().getQuestionByLevel(level: currentLevel),
            )
            .map(
              (e) => QuestionModel(
                type: QuestionType.imageSelection,
                questionSelection: e,
              ),
            )
            .toList();

    currentQuestions.addAll(
      listOrdinaryQuestions.sublist(
        0,
        (10 * (1 - selectionQuestionRate)).floor(),
      ),
    );

    currentQuestions.addAll(
      listImageSelectionQuestions.sublist(
        0,
        (10 * selectionQuestionRate).floor(),
      ),
    );

    // currentQuestions.shuffle();

    notifyListeners();
  }

  int sumPoints() {
    return (currentPoints.isEmpty)
        ? 0
        : currentPoints.reduce((value, element) => value + element);
  }

  void onChangeOptions(String option) {
    selectedOption = option;
    notifyListeners();
  }

  void onChangeResponses(String responses) {
    currentResponses = responses.split(";");
    notifyListeners();
  }

  void nextQuestionOrNextPhase() {
    if (indexQuestions == 9) {
      if (currentLevel == 4) {
        endGame();
      } else {
        if (sumPoints() >= 6) {
          finalScore++;
        }
        indexQuestions = 0;
        currentLevel++;
        currentPoints.clear();
        selectedOption = "";
        currentResponses = [];
        listSelected = [];
        getQuestionsByLevel();

        AudioController.instance.playNextLevel();
        showNextPhaseDialog = true;
      }
    } else {
      indexQuestions++;
      selectedOption = "";
      currentResponses = [];
      listSelected = [];
    }
    notifyListeners();
  }

  toggleOnListSelection(QuestionSelectionOption value) {
    int index = listSelected.indexWhere((e) => e.id == value.id);

    if (index == -1) {
      listSelected.add(value);
    } else {
      listSelected.removeAt(index);
    }

    notifyListeners();
  }

  bool listSelectionContains(String id) {
    return listSelected.where((e) => e.id == id).isNotEmpty;
  }

  void onSendResponseClicked() async {
    switch (getCurrentQuestion().type) {
      case QuestionType.alternatives:
        Question question = currentQuestions[indexQuestions].question!;
        if (selectedOption.isNotEmpty) {
          if (question.correctAnswers[0] == selectedOption) {
            onGotRight();
          } else {
            onGotWrong();
          }
        } else {
          showInfoSnackbar = "Selecione uma alternativa!";
        }
        break;
      case QuestionType.open:
        Question question = currentQuestions[indexQuestions].question!;
        if (currentResponses.isEmpty ||
            currentResponses.contains("") ||
            currentResponses.length < question.listSubQuestions!.length) {
          showInfoSnackbar = "Preencha todas as respostas!";
        } else {
          bool isAllCorrect = true;

          for (int i = 0; i < question.correctAnswers.length; i++) {
            if (question.correctAnswers[i].toLowerCase() !=
                currentResponses[i].toLowerCase()) {
              isAllCorrect = false;
            }
          }

          if (isAllCorrect) {
            onGotRight();
          } else {
            onGotWrong();
          }
        }
        break;
      case QuestionType.imageSelection:
        bool isAllCorrect = true;

        if (listSelected.where((e) => !e.isRight).isNotEmpty) {
          isAllCorrect = false;
        }

        if (listSelected.length !=
            (getCurrentQuestion().questionSelection!.amount *
                    getCurrentQuestion().questionSelection!.rightRate)
                .ceil()) {
          isAllCorrect = false;
        }

        if (isAllCorrect) {
          onGotRight();
        } else {
          onGotWrong();
        }

        break;
    }

    notifyListeners();
  }

  onGotRight() {
    currentPoints.add(1);
    AudioController.instance.playAnswerCorrect();
    showAnswerDialog = true;
    notifyListeners();
  }

  onGotWrong() {
    currentPoints.add(0);
    AudioController.instance.playAnswerWrong();
    showAnswerDialog = false;
    notifyListeners();
  }

  void endGame() {
    showEndGame = true;
    notifyListeners();
  }
}

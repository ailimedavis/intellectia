import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/app_colors.dart';
import 'package:flutter_intellectia/_core/app_routes.dart';
import 'package:flutter_intellectia/models/abstract_question.dart';
import 'package:flutter_intellectia/screens/partials/game_alternatives.dart';
import 'package:flutter_intellectia/screens/partials/game_opened.dart';
import 'package:flutter_intellectia/screens/partials/game_selection.dart';
import 'package:flutter_intellectia/screens/views/game_view_model.dart';
import 'package:flutter_intellectia/screens/widgets/basic_widgets.dart';
import 'package:flutter_intellectia/screens/widgets/dialogs.dart';
import 'package:flutter_intellectia/screens/widgets/image_button.dart';
import 'package:flutter_intellectia/screens/widgets/snackbars.dart';
import 'package:provider/provider.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      GameViewModel gameVM = Provider.of<GameViewModel>(context, listen: false);
      gameVM.onInitialize();
      gameVM.startGame();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    GameViewModel gameVM = Provider.of<GameViewModel>(context);

    if (gameVM.showAnswerDialog != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (gameVM.showAnswerDialog is bool) {
          showAnswerDialogAndNext(isCorrect: gameVM.showAnswerDialog as bool);
        } else if (gameVM.showAnswerDialog is String) {
          showAnswerDialogAndNext(
            isCorrect: false,
            message: gameVM.showAnswerDialog as String,
          );
        }
      });
    }

    if (gameVM.showInfoSnackbar != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showInfoSnackbar(context: context, title: gameVM.showInfoSnackbar);
        gameVM.showInfoSnackbar = null;
      });
    }

    if (gameVM.showNextPhaseDialog) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => showDialogNextPhase(),
      );
    }

    if (gameVM.showEndGame) {
      WidgetsBinding.instance.addPostFrameCallback((_) => endGame());
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: min(500, MediaQuery.of(context).size.width),
            height: MediaQuery.of(context).size.height,
            child:
                (gameVM.isLoadingQuestions)
                    ? const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                    : Stack(
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                              vertical: 48.0,
                            ),
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  gameVM.audioEnabled = !gameVM.audioEnabled;
                                  gameVM.audioController.saveInfo(
                                    gameVM.audioEnabled,
                                  );
                                });
                              },
                              child:
                                  (gameVM.audioEnabled)
                                      ? Image.asset(
                                        "assets/materials/icon-volume-laranja.png",
                                        height: 32,
                                      )
                                      : Image.asset(
                                        "assets/materials/icon-mudo-laranja.png",
                                        height: 32,
                                      ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 32.0,
                            ),
                            child: SizedBox(
                              height: 64,
                              width: 64,
                              child: Image.asset("assets/materials/logo2.png"),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 16.0,
                            ),
                            child: SizedBox(
                              width: 128,
                              child: ImageButton(
                                onPressed: () {
                                  showConfirmationDialog(
                                    context: context,
                                    title:
                                        "Você tem certeza que deseja sair da partida?",
                                    description: "Todo progresso será perdido.",
                                    affirmativeText: "Sim",
                                    negativeText: "Não",
                                  ).then((value) {
                                    if (value != null && value) {
                                      Navigator.pushReplacementNamed(
                                        context,
                                        AppRoutes.home,
                                      );
                                    }
                                  });
                                },
                                imagePath: "assets/materials/4.sair.png",
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 64.0,
                              bottom: 48.0,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/materials/nivel${gameVM.currentLevel + 1}.png",
                                  width: 200,
                                ),
                                const VerticalPadding(height: 32),
                                SizedBox(
                                  width: min(
                                    500,
                                    MediaQuery.of(context).size.width * 0.9,
                                  ),
                                  height: min(
                                    625,
                                    MediaQuery.of(context).size.width * 1.25,
                                  ),
                                  child: Stack(
                                    children: [
                                      Image.asset(
                                        "assets/materials/dialog2-max.png",
                                      ),
                                      Center(
                                        child: Padding(
                                          padding: EdgeInsetsGeometry.only(
                                            top: 32,
                                            left: 28,
                                            right: 28,
                                            bottom: 54,
                                          ),
                                          child: Stack(
                                            children: [
                                              Align(
                                                alignment: Alignment.topRight,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 6.0,
                                                      ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: [
                                                      const Text(
                                                        "Score: ",
                                                        style: TextStyle(
                                                          fontFamily: "Nove",
                                                          fontSize: 16,
                                                          color:
                                                              AppColors
                                                                  .mainText,
                                                        ),
                                                      ),
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: List.generate(5, (
                                                          index,
                                                        ) {
                                                          if (index <
                                                              gameVM
                                                                  .finalScore) {
                                                            return Image.asset(
                                                              "assets/materials/icon-star2.png",
                                                              height: 20,
                                                            );
                                                          }
                                                          return Image.asset(
                                                            "assets/materials/icon-star1.png",
                                                            height: 18,
                                                          );
                                                        }),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                padding: const EdgeInsets.only(
                                                  bottom: 32.0,
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "QUESTÃO ${gameVM.indexQuestions + 1}",
                                                      textAlign:
                                                          TextAlign.start,
                                                      style: const TextStyle(
                                                        fontFamily: "Nove",
                                                        fontSize: 24,
                                                        color:
                                                            AppColors.mainText,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: min(
                                                        MediaQuery.of(
                                                              context,
                                                            ).size.width *
                                                            0.575,
                                                        287,
                                                      ),
                                                      child: SingleChildScrollView(
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            (gameVM
                                                                        .getCurrentQuestion()
                                                                        .type ==
                                                                    QuestionType
                                                                        .imageSelection)
                                                                ? GameSelection(
                                                                  questionSelection:
                                                                      gameVM
                                                                          .getCurrentQuestion()
                                                                          .questionSelection!,
                                                                )
                                                                : (gameVM
                                                                    .getCurrentQuestion()
                                                                    .question!
                                                                    .isAlternatives)
                                                                ? GameAlternatives(
                                                                  question:
                                                                      gameVM
                                                                          .getCurrentQuestion()
                                                                          .question!,
                                                                  onChangeOption:
                                                                      gameVM
                                                                          .onChangeOptions,
                                                                )
                                                                : GameOpenQuestion(
                                                                  question:
                                                                      gameVM
                                                                          .getCurrentQuestion()
                                                                          .question!,
                                                                  onChangeResponses:
                                                                      gameVM
                                                                          .onChangeResponses,
                                                                ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    _bottomWidgets(gameVM),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 16.0,
                            ),
                            child: Image.asset(
                              "assets/materials/brain2.png",
                              height: 112,
                              width: 112,
                            ),
                          ),
                        ),
                      ],
                    ),
          ),
        ),
      ),
    );
  }

  Row _bottomWidgets(GameViewModel gameVM) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SizedBox(
          width: 110,
          height: 40,
          child: ImageButton(
            onPressed: () {
              gameVM.onSendResponseClicked();
            },
            playSFX: false,
            imagePath: "assets/materials/5.responder.png",
          ),
        ),
        IntrinsicWidth(
          child: SizedBox(
            height: 47,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.bottomCenter,
                  child: SizedBox(
                    height: 40,
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20.0, top: 2),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: List.generate(10, (index) {
                                int status = -1;
                                if (index < gameVM.currentPoints.length) {
                                  status = gameVM.currentPoints[index];
                                }
                                return Container(
                                  width: 10.9,
                                  height: 14,
                                  decoration: BoxDecoration(
                                    border: const Border.symmetric(
                                      vertical: BorderSide(width: 0.25),
                                    ),
                                    color:
                                        (status == -1)
                                            ? null
                                            : (status == 0)
                                            ? Colors.red
                                            : Colors.green,
                                  ),
                                );
                              }),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Image.asset(
                            "assets/materials/level_alpha.png",
                            width: 150,
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 9.0),
                            child: Text(
                              gameVM.sumPoints().toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontFamily: "Nove",
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.topRight,
                  child: Text(
                    "Seu progresso",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  showDialogNextPhase() {
    context.read<GameViewModel>().showNextPhaseDialog = false;

    showAnswerDialog(
      context: context,
      isCorrect: true,
      customMessage: "Próxima fase!",
      customImage: "assets/materials/brain4.png",
    );
  }

  showAnswerDialogAndNext({required bool isCorrect, String? message}) async {
    GameViewModel gameVM = Provider.of<GameViewModel>(context, listen: false);
    gameVM.showAnswerDialog = null;
    await showAnswerDialog(
      context: context,
      isCorrect: isCorrect,
      customMessage: message,
    );
    gameVM.nextQuestionOrNextPhase();
  }

  showInfosSnackbar(String message) {
    showInfoSnackbar(context: context, title: message);
  }

  void endGame() {
    Navigator.pushReplacementNamed(
      context,
      AppRoutes.endGame,
      arguments: context.read<GameViewModel>().finalScore,
    );
  }
}

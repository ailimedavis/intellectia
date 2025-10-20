import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/app_colors.dart';
import 'package:flutter_intellectia/screens/widgets/basic_widgets.dart';
import 'package:flutter_intellectia/screens/widgets/image_button.dart';

Future<dynamic> showConfirmationDialog({
  required BuildContext context,
  required String title,
  String description = "",
  String affirmativeText = "Sim",
  String negativeText = "Não",
}) {
  return showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: SizedBox(
          width: min(450, MediaQuery.of(context).size.width * 0.9),
          height: min(400, MediaQuery.of(context).size.width * 0.8),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Image.asset("assets/materials/dialog4.png"),
                ),
                Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        title,
                        textAlign: TextAlign.left,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Nove",
                          color: AppColors.mainText,
                        ),
                      ),
                      const VerticalPadding(),
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          fontFamily: "Nunito",
                        ),
                      ),
                      const VerticalPadding(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context, false);
                            },
                            child: Text(negativeText),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context, true);
                            },
                            child: Text(affirmativeText),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Future<dynamic> showAnswerDialog({
  required BuildContext context,
  required bool isCorrect,
  String? customMessage,
  String? customImage,
}) async {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        elevation: 5,
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: SizedBox(
          width: min(500, MediaQuery.of(context).size.width),
          height: min(400, MediaQuery.of(context).size.width * 0.8),
          child: Stack(
            children: [
              Image.asset(
                "assets/materials/dialog4.png",
                fit: BoxFit.fitHeight,
                width: min(500, MediaQuery.of(context).size.width),
                height: min(400, MediaQuery.of(context).size.width * 0.8),
              ),
              Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      (customMessage != null)
                          ? customMessage
                          : (isCorrect)
                          ? "Resposta Certa"
                          : "Resposta Errada",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: "Nove",
                        fontSize: 32,
                        color: (isCorrect) ? Colors.green : Colors.red,
                      ),
                    ),
                    const VerticalPadding(),
                    Image.asset(
                      (customImage != null)
                          ? customImage
                          : (isCorrect)
                          ? "assets/materials/brain3.png"
                          : "assets/materials/brain1.png",
                      width: 80,
                      height: 80,
                    ),
                    const VerticalPadding(),
                    SizedBox(
                      width: 150,
                      child: ImageButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        imagePath: "assets/materials/6.ok.png",
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

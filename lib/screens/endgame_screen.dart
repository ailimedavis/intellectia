import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/app_colors.dart';
import 'package:flutter_intellectia/_core/app_routes.dart';
import 'package:flutter_intellectia/_core/audio_controller.dart';
import 'package:flutter_intellectia/screens/widgets/basic_widgets.dart';

import 'widgets/image_button.dart';

class EndgameScreen extends StatefulWidget {
  final int score;
  const EndgameScreen({super.key, required this.score});

  @override
  State<EndgameScreen> createState() => _EndgameScreenState();
}

class _EndgameScreenState extends State<EndgameScreen> {
  @override
  void initState() {
    AudioController.instance.playWin();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            width: min(500, MediaQuery.of(context).size.width),
            child: Stack(
              children: [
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
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.home,
                          );
                        },
                        imagePath: "assets/materials/4.sair.png",
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    "assets/materials/dialog2-max.png",
                    width: min(500, MediaQuery.of(context).size.width * 0.9),
                    height: min(625, MediaQuery.of(context).size.width * 1.25),
                  ),
                ),
                Align(
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: min(500, MediaQuery.of(context).size.width * 0.9),
                    height: min(625, MediaQuery.of(context).size.width * 1.25),
                    child: Center(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              (widget.score < 5) ? "Opa..." : "PARABÉNS!!",
                              style: const TextStyle(
                                fontSize: 42,
                                fontFamily: "Nove",
                                color: AppColors.textGold,
                              ),
                            ),
                            const VerticalPadding(),
                            Image.asset(
                              (widget.score < 5)
                                  ? "assets/materials/brain1.png"
                                  : "assets/materials/brain4.png",
                              height: 128,
                            ),
                            const VerticalPadding(),
                            Text(
                              (widget.score < 5)
                                  ? "Não foi dessa vez,\ntente novamente!"
                                  : "Você concluiu seu \nobjetivo com sucesso!",
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.clip,
                              style: const TextStyle(
                                fontSize: 26,
                                fontFamily: "Nove",
                                color: AppColors.mainText,
                              ),
                            ),
                            const VerticalPadding(),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "SCORE: ",
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontFamily: "Nove",
                                    color: AppColors.mainText,
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: List.generate(5, (index) {
                                    if (index < widget.score) {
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
                          ],
                        ),
                      ),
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
}

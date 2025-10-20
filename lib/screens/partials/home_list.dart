import 'package:flutter/material.dart';
import 'package:flutter_intellectia/screens/home_screen.dart';
import 'package:flutter_intellectia/screens/widgets/image_button.dart';

import '../../_core/audio_controller.dart';
import '../widgets/basic_widgets.dart';

class HomeList extends StatelessWidget {
  final Function onStartGame;
  final Function onChangeHomePartial;
  const HomeList({
    super.key,
    required this.onStartGame,
    required this.onChangeHomePartial,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ImageButton(
            onPressed: () {
              onStartGame();
              AudioController.instance.playBGM();
            },
            imagePath: "assets/materials/1.iniciar.png",
          ),
          const VerticalPadding(),
          ImageButton(
            onPressed: () {
              onChangeHomePartial(HomeScreenActivePartial.help);
              AudioController.instance.playBGM();
            },
            imagePath: "assets/materials/2.inst.png",
          ),
          const VerticalPadding(),
          ImageButton(
            onPressed: () {
              onChangeHomePartial(HomeScreenActivePartial.settings);
              AudioController.instance.playBGM();
            },
            imagePath: "assets/materials/3.conf.png",
          ),
        ],
      ),
    );
  }
}

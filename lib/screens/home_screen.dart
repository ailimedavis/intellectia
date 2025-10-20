import 'dart:math';

import "package:flutter/material.dart";
import 'package:flutter_intellectia/_core/app_routes.dart';
import 'package:flutter_intellectia/data/local_data_manager.dart';
import 'package:flutter_intellectia/screens/dialogs/about_dialog.dart';
import 'package:flutter_intellectia/screens/partials/home_help.dart';
import 'package:flutter_intellectia/screens/partials/home_list.dart';
import 'package:flutter_intellectia/screens/partials/home_settings.dart';
import 'package:flutter_intellectia/screens/widgets/image_button.dart';

import '../_core/audio_controller.dart';

enum HomeScreenActivePartial { home, help, settings }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!LocalDataManager.instance.isNotShowAboutMessage) {
        showAboutAppDialog(context);
      }
    });
    super.initState();
  }

  HomeScreenActivePartial _activePartial = HomeScreenActivePartial.home;
  final Duration duration = const Duration(milliseconds: 500);
  final Duration durationFast = const Duration(milliseconds: 250);

  @override
  Widget build(BuildContext context) {
    bool isHome = _activePartial == HomeScreenActivePartial.home;

    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: SizedBox(
              width: min(500, MediaQuery.of(context).size.width),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment(0, -0.3),
                    child: SizedBox(
                      width: 250,
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AnimatedContainer(
                              duration: duration,
                              curve: Curves.ease,
                              width: (isHome) ? 250 : 150,
                              child: Image.asset("assets/materials/logo1.png"),
                            ),
                            AnimatedSize(
                              duration: duration,
                              child: SizedBox(
                                height: (isHome) ? 64 : 0,
                                child: Center(
                                  child: AnimatedOpacity(
                                    duration: duration,
                                    opacity: (isHome) ? 1 : 0,
                                    child: Text(
                                      "Teste seu raciocínio lógico com desafios divertidos!",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 32),
                            SizedBox(
                              child:
                                  (_activePartial ==
                                          HomeScreenActivePartial.home)
                                      ? HomeList(
                                        onStartGame: startGame,
                                        onChangeHomePartial: changeHomePartial,
                                      )
                                      : (_activePartial ==
                                          HomeScreenActivePartial.help)
                                      ? const HomeHelp()
                                      : const HomeSettings(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Visibility(
                      visible: _activePartial != HomeScreenActivePartial.home,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 16,
                        ),
                        child: SizedBox(
                          width: 128,
                          child: ImageButton(
                            onPressed: () {
                              changeHomePartial(HomeScreenActivePartial.home);
                            },
                            imagePath: "assets/materials/4.sair.png",
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedOpacity(
              duration: durationFast,
              opacity: isHome ? 0.5 : 0,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Text(
                  "Ailime Ferreira",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void startGame() async {
    AudioController.instance.playBGM();
    Navigator.pushReplacementNamed(context, AppRoutes.game);
  }

  void changeHomePartial(HomeScreenActivePartial newPartial) {
    setState(() {
      _activePartial = newPartial;
    });
  }
}

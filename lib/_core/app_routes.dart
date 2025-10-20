import 'package:flutter/material.dart';
import 'package:flutter_intellectia/screens/endgame_screen.dart';
import 'package:flutter_intellectia/screens/game_screen.dart';
import 'package:flutter_intellectia/screens/home_screen.dart';
import 'package:flutter_intellectia/screens/load_screen.dart';
import 'package:provider/provider.dart';

import '../screens/views/game_view_model.dart';

class AppRoutes {
  static const String load = "load";
  static const String home = "home";
  static const String game = "game";
  static const String endGame = "end";

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case load:
        return MaterialPageRoute(builder: (_) => LoadScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case game:
        return MaterialPageRoute(
          builder:
              (_) => MultiProvider(
                providers: [
                  ChangeNotifierProvider(create: (context) => GameViewModel()),
                ],
                child: const GameScreen(),
              ),
        );
      case endGame:
        int score = 0;
        if (settings.arguments != null &&
            settings.arguments.runtimeType == int) {
          score = settings.arguments! as int;
        }
        return MaterialPageRoute(builder: (_) => EndgameScreen(score: score));
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}

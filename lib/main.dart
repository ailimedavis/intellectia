import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_intellectia/_core/app_routes.dart';
import 'package:flutter_intellectia/_core/app_theme.dart';
import 'package:flutter_intellectia/_core/audio_controller.dart';
import 'package:flutter_intellectia/data/questions_data.dart';
import 'package:flutter_intellectia/models/question.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'data/local_data_manager.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  await Hive.initFlutter();
  Hive.registerAdapter(QuestionAdapter());

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await AudioController.instance.readInfo();
  await AudioController.instance.loadSounds();

  if (!kIsWeb) {
    AudioController.instance.playBGM();
  }

  await QuestionsData.instance.openBox();

  LocalDataManager localDataManager = LocalDataManager.instance;
  await localDataManager.onInitialize();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Intellectia",
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.load,
      onGenerateRoute: AppRoutes.generateRoute,
      theme: AppTheme().getThemeData(),
    );
  }
}

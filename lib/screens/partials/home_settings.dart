// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/app_colors.dart';
import 'package:flutter_intellectia/_core/audio_controller.dart';
import 'package:flutter_intellectia/data/questions_data.dart';
import 'package:flutter_intellectia/screens/dialogs/about_dialog.dart';
import 'package:flutter_intellectia/screens/widgets/snackbars.dart';

class HomeSettings extends StatefulWidget {
  const HomeSettings({super.key});

  @override
  State<HomeSettings> createState() => _HomeSettingsState();
}

class _HomeSettingsState extends State<HomeSettings> {
  bool isSyncingLoading = false;
  bool isLocaleLoading = false;

  bool isSoundActive = true;

  @override
  void initState() {
    loadSettings();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/materials/3.conf.png"),
        Stack(
          children: [
            Transform.flip(
              flipX: true,
              child: Image.asset("assets/materials/dialog1.png"),
            ),
            Container(
              padding: const EdgeInsets.only(top: 24),
              width: 250,
              height: 250,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: Image.asset(
                        (isSoundActive)
                            ? "assets/materials/icon-volume.png"
                            : "assets/materials/icon-mudo.png",
                        width: 32,
                      ),
                      title: Text(
                        (isSoundActive) ? "Com som" : "Sem som",
                        style: TextStyle(color: Colors.white),
                      ),
                      onTap: () {
                        toggleSound();
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.downloading_rounded,
                        color: AppColors.mainText,
                        size: 32,
                      ),
                      title: const Text(
                        "Sincronizar questões",
                        style: TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        "Versão: ${QuestionsData.instance.version ?? 'local'}",
                      ),
                      onTap: () {
                        syncQuestions();
                      },
                    ),

                    ListTile(
                      leading: const Icon(
                        Icons.chat,
                        color: AppColors.mainText,
                        size: 32,
                      ),
                      title: const Text(
                        "Sobre",
                        style: TextStyle(color: Colors.white),
                      ),
                      onTap: () {
                        showAboutAppDialog(context);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void loadSettings() async {
    AudioController audioController = AudioController.instance;
    setState(() {
      isSoundActive = audioController.isActiveSound!;
    });
  }

  void syncQuestions() async {
    setState(() {
      isSyncingLoading = true;
    });

    try {
      bool? result = await QuestionsData.instance.fillWithRemoteQuestions();
      if (result != null && result) {
        showSuccessSnackbar(
          context: context,
          title: "Você tem a versão mais atual!",
          isShortDuration: false,
        );
      } else {
        showSuccessSnackbar(
          context: context,
          title: "Questões novinhas em folha!",
          isShortDuration: false,
        );
      }
    } catch (e) {
      showErrorSnackbar(
        context: context,
        title: "Houve um problema ao conectar-se ao servidor.",
        isShortDuration: false,
      );
    }

    setState(() {
      isSyncingLoading = false;
    });
  }

  void useLocalQuestions() async {
    setState(() {
      isLocaleLoading = true;
    });

    QuestionsData questionsData = QuestionsData.instance;
    await questionsData.openBox();
    await questionsData.fillWithLocalQuestions();
    await questionsData.closeBox();

    setState(() {
      isLocaleLoading = false;
    });

    showSuccessSnackbar(
      context: context,
      title: "Questões locais carregadas com sucesso!",
      isShortDuration: false,
    );
  }

  void toggleSound() async {
    setState(() {
      isSoundActive = !isSoundActive;
    });
    AudioController audioController = AudioController.instance;
    await audioController.saveInfo(isSoundActive);
  }
}

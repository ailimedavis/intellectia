import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/app_colors.dart';
import 'package:flutter_intellectia/_core/app_routes.dart';
import 'package:flutter_intellectia/exceptions/remote_exceptions.dart';

import '../data/questions_data.dart';

class LoadScreen extends StatelessWidget {
  const LoadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 32,
            children: [
              SizedBox(
                height: 26,
                child: StreamBuilder(
                  stream: loadData(context),
                  builder: (context, snapshot) {
                    if (snapshot.hasData && snapshot.data != null) {
                      return Text(
                        snapshot.data!.toUpperCase(),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontFamily: "Nove",
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }
                    return Container();
                  },
                ),
              ),
              CircularProgressIndicator(color: AppColors.textGold),
            ],
          ),
        ),
      ),
    );
  }

  Stream<String> loadData(BuildContext context) async* {
    bool hasError = true;

    yield 'Baixando dados da nuvem';
    await Future.delayed(Duration(seconds: 1));
    try {
      await QuestionsData.instance.fillWithRemoteQuestions();
      hasError = false;
    } on RemoteServerGenericException catch (e) {
      yield e.message;
    } on Exception {
      yield 'Ocorreu um erro ao baixar';
    }

    if (hasError) {
      await Future.delayed(Duration(seconds: 1));

      yield 'Carregando questões locais';
      await Future.delayed(Duration(seconds: 1));

      await QuestionsData.instance.fillWithLocalQuestions();
    }

    yield 'Prontinho! :D';
    await Future.delayed(Duration(seconds: 1));

    if (!context.mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.home);
  }
}

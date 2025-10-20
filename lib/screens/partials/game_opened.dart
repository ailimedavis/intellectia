import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/app_colors.dart';
import 'package:flutter_intellectia/models/question.dart';
import 'package:flutter_intellectia/screens/widgets/basic_widgets.dart';

class GameOpenQuestion extends StatefulWidget {
  final Question question;
  final Function onChangeResponses;

  const GameOpenQuestion({
    super.key,
    required this.question,
    required this.onChangeResponses,
  });

  @override
  State<GameOpenQuestion> createState() => _GameOpenQuestionState();
}

class _GameOpenQuestionState extends State<GameOpenQuestion> {
  List<String> subQuestions = [];
  List<TextEditingController> listControllers = [];

  @override
  void initState() {
    rebuildList();
    super.initState();
  }

  @override
  void didUpdateWidget(covariant GameOpenQuestion oldWidget) {
    if (oldWidget.question != widget.question) {
      rebuildList();
    }

    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.question.statement,
          textAlign: TextAlign.justify,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
        const VerticalPadding(),
        const Text("Responda:", style: TextStyle(fontWeight: FontWeight.bold)),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: List.generate(subQuestions.length, (index) {
            return TextField(
              controller: listControllers[index],
              decoration: InputDecoration(label: Text(subQuestions[index])),
              onChanged: (value) {
                List<String> responses = [];
                for (TextEditingController controller in listControllers) {
                  responses.add(controller.text);
                }
                widget.onChangeResponses(responses.join(";"));
              },
            );
          }),
        ),
      ],
    );
  }

  rebuildList() {
    subQuestions = widget.question.listSubQuestions!;
    listControllers = [];
    for (int i = 0; i < subQuestions.length; i++) {
      listControllers.add(TextEditingController());
    }
  }
}

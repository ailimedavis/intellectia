import "package:flutter/material.dart";
import "package:flutter_intellectia/_core/app_colors.dart";
import "package:flutter_intellectia/screens/widgets/basic_widgets.dart";

import "../../models/question.dart";

class GameAlternatives extends StatefulWidget {
  final Question question;
  final Function onChangeOption;
  const GameAlternatives({
    super.key,
    required this.question,
    required this.onChangeOption,
  });

  @override
  State<GameAlternatives> createState() => _GameAlternativesState();
}

class _GameAlternativesState extends State<GameAlternatives> {
  List<String> listOptions = [];
  String currentOption = "";

  @override
  void initState() {
    rebuildList();
    super.initState();
  }

  @override
  void didUpdateWidget(covariant GameAlternatives oldWidget) {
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
        const VerticalPadding(height: 8),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: List.generate(listOptions.length, (index) {
            return Container(
              color:
                  currentOption == listOptions[index]
                      ? AppColors.textGold.withAlpha(50)
                      : Colors.transparent,
              child: RadioListTile(
                title: Text(listOptions[index]),
                contentPadding: EdgeInsets.zero,
                dense: true,
                value: listOptions[index],
                groupValue: currentOption,
                visualDensity: VisualDensity.compact,
                onChanged: (value) {
                  setState(() {
                    currentOption = value.toString();
                  });
                  widget.onChangeOption(value.toString());
                },
              ),
            );
          }),
        ),
      ],
    );
  }

  rebuildList() {
    listOptions = widget.question.getAllAlternativesShuffled();
    currentOption = "";
  }
}

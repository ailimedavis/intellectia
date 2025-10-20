import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/audio_controller.dart';

import 'package:flutter_intellectia/models/question_selection.dart';
import 'package:flutter_intellectia/screens/views/game_view_model.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';

import '../../_core/app_colors.dart';
import '../widgets/basic_widgets.dart';

class GameSelection extends StatefulWidget {
  final QuestionSelection questionSelection;
  const GameSelection({super.key, required this.questionSelection});

  @override
  State<GameSelection> createState() => _GameSelectionState();
}

class _GameSelectionState extends State<GameSelection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MarkdownBody(
          data: widget.questionSelection.statement,
          styleSheet: MarkdownStyleSheet().copyWith(
            p: const TextStyle(fontSize: 16, color: AppColors.text),
          ),
        ),
        const VerticalPadding(height: 8),
        Image(
          image:
              widget.questionSelection.isAsset
                  ? AssetImage(widget.questionSelection.statementImage)
                  : NetworkImage(widget.questionSelection.statementImage),
          width: 300,
        ),
        SizedBox(
          height: 300,
          child: GridView.count(
            crossAxisCount: 6,
            physics: NeverScrollableScrollPhysics(),
            children: List.generate(
              widget.questionSelection.listOptions.length,
              (index) {
                QuestionSelectionOption option =
                    widget.questionSelection.listOptions[index];
                return _ImageTap(
                  isAsset: widget.questionSelection.isAsset,
                  option: option,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ImageTap extends StatelessWidget {
  final bool isAsset;
  final QuestionSelectionOption option;
  const _ImageTap({required this.isAsset, required this.option});

  @override
  Widget build(BuildContext context) {
    GameViewModel gameVM = Provider.of<GameViewModel>(context);

    return GestureDetector(
      onTap: () {
        AudioController.instance.playButton();
        gameVM.toggleOnListSelection(option);
      },
      child: Stack(
        children: [
          Image(
            image:
                isAsset ? AssetImage(option.path) : NetworkImage(option.path),

            color:
                (gameVM.listSelectionContains(option.id))
                    ? AppColors.textGold
                    : null,
            colorBlendMode: BlendMode.multiply,
          ),
          Image(
            image:
                isAsset ? AssetImage(option.path) : NetworkImage(option.path),

            color:
                (gameVM.listSelectionContains(option.id)) ? Colors.white : null,
            colorBlendMode: BlendMode.srcOut,
          ),
        ],
      ),
    );
  }
}

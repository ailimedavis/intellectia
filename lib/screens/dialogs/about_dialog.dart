import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/app_colors.dart';

import '../../data/local_data_manager.dart';

Future<void> showAboutAppDialog(BuildContext context) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(child: _AboutDialog());
    },
  );
}

class _AboutDialog extends StatefulWidget {
  const _AboutDialog();

  @override
  State<_AboutDialog> createState() => _AboutDialogState();
}

class _AboutDialogState extends State<_AboutDialog> {
  bool hasCheckedDontShow = false;

  @override
  void initState() {
    setState(() {
      hasCheckedDontShow = LocalDataManager.instance.isNotShowAboutMessage;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.all(width: 4, color: Colors.white),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          Text(
            "Sobre o Intellectia",
            style: TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: "Nova",
            ),
          ),
          Text(
            "O jogo digital Intellectia foi desenvolvido para estimular o raciocínio lógico de forma lúdica e acessível, especialmente para pessoas com deficiência intelectual.\n\nSeu objetivo é promover o aprendizado por meio da interação, do desafio e da diversão, incentivando o pensamento crítico, a tomada de decisão e o desenvolvimento cognitivo em um ambiente inclusivo e acolhedor.",
            textAlign: TextAlign.justify,
            style: TextStyle(color: Colors.white),
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: hasCheckedDontShow,
            dense: true,
            title: Text(
              "Não ver novamente.",
              style: TextStyle(color: Colors.white),
            ),
            onChanged: (value) {
              setState(() {
                hasCheckedDontShow = !hasCheckedDontShow;
              });
            },
          ),
          ElevatedButton(
            onPressed: () {
              LocalDataManager.instance.isNotShowAboutMessage =
                  hasCheckedDontShow;
              Navigator.pop(context);
            },
            child: Text("Continuar"),
          ),
        ],
      ),
    );
  }
}

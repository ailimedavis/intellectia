import 'package:flutter/material.dart';

class HomeHelp extends StatelessWidget {
  const HomeHelp({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset("assets/materials/2.inst.png"),
        Stack(
          children: [
            Image.asset(
              "assets/materials/dialog1.png",
              width: 250,
              height: 304,
            ),
            const Align(
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  top: 32,
                ),
                child: Center(
                  child: SizedBox(
                    width: 250,
                    height: 250,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          HelpTextIcon(
                            iconPath: "assets/materials/icon-check.png",
                            title:
                                "Leia as questões e marque a resposta correta.",
                          ),
                          HelpTextIcon(
                            iconPath: "assets/materials/icon-maisum.png",
                            title: "A cada resposta certa você ganha 1 ponto.",
                          ),
                          HelpTextIcon(
                            iconPath: "assets/materials/icon-estrela.png",
                            title: "A cada nível concluído ganhe uma estrela.",
                          ),
                          HelpTextIcon(
                            iconPath: "assets/materials/icon-trofeu.png",
                            title: "Ao final do jogo confira sua pontuação.",
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class HelpTextIcon extends StatelessWidget {
  final String iconPath;
  final String title;
  const HelpTextIcon({
    super.key,
    required this.iconPath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            iconPath,
            height: 32,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              overflow: TextOverflow.clip,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

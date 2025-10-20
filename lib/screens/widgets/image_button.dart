import 'package:flutter/material.dart';
import 'package:flutter_intellectia/_core/audio_controller.dart';

class ImageButton extends StatelessWidget {
  final Function onPressed;
  final String imagePath;
  final bool playSFX;
  const ImageButton({
    super.key,
    required this.onPressed,
    required this.imagePath,
    this.playSFX = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (playSFX) {
          AudioController.instance.playButton();
        }
        onPressed();
      },
      child: Ink(child: Image.asset(imagePath)),
    );
  }
}

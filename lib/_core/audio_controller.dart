// ignore: depend_on_referenced_packages
import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:just_audio/just_audio.dart';

enum SFXs { button, winner, nextLevel, answerRight, answerWrong }

Map<SFXs, String> _mapSounds = {
  SFXs.button: "assets/audios/button.mp3",
  SFXs.winner: "assets/audios/ganhador.mp3",
  SFXs.nextLevel: "assets/audios/proximo-nivel.mp3",
  SFXs.answerRight: "assets/audios/resposta-certa.mp3",
  SFXs.answerWrong: "assets/audios/resposta-errada.mp3",
};

class AudioController {
  AudioController._();
  static final _instance = AudioController._();

  static AudioController get instance {
    return _instance;
  }

  final AudioPlayer _playerBGM = AudioPlayer(
    audioLoadConfiguration: AudioLoadConfiguration(
      androidLoadControl: AndroidLoadControl(),
    ),
  );

  bool? isActiveSound;

  final Map<SFXs, AudioPlayer> _players = {};

  Future<void> readInfo() async {
    Box boxSettings = await Hive.openBox("SETTINGS");
    var result = boxSettings.get("AUDIO");
    if (result != null) {
      isActiveSound = result;
    } else {
      await boxSettings.put("AUDIO", true);
      isActiveSound = true;
    }
    await boxSettings.close();

    AudioSession session = await AudioSession.instance;
    await session.configure(
      AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.ambient,
        avAudioSessionCategoryOptions:
            AVAudioSessionCategoryOptions.mixWithOthers,
        avAudioSessionMode: AVAudioSessionMode.defaultMode,
        androidAudioAttributes: const AndroidAudioAttributes(
          contentType: AndroidAudioContentType.music,
          flags: AndroidAudioFlags.none,
          usage: AndroidAudioUsage.game,
        ),
        androidAudioFocusGainType: AndroidAudioFocusGainType.gain,
        androidWillPauseWhenDucked: false,
      ),
    );
  }

  Future<void> saveInfo(bool newStatus) async {
    Box boxSettings = await Hive.openBox("SETTINGS");
    await boxSettings.put("AUDIO", newStatus);
    await boxSettings.close();
    isActiveSound = newStatus;
    await playBGM();
  }

  Future<void> loadSounds() async {
    // Carregar BGM
    await _playerBGM.setLoopMode(LoopMode.one);
    await _playerBGM.setVolume(0.5);
    await _playerBGM.setAsset("assets/audios/bgm.mp3");

    // Load SFXs
    for (final entry in _mapSounds.entries) {
      final player = AudioPlayer();
      await player.setLoopMode(LoopMode.off);
      await player.setVolume(1);
      await player.setAsset(entry.value);
      _players[entry.key] = player;
    }
  }

  playBGM() {
    if (isActiveSound!) {
      if (!_playerBGM.playing) {
        _playerBGM.play();
      }
    } else {
      _playerBGM.stop();
    }
  }

  playButton() {
    _playSFX(id: SFXs.button);
  }

  playWin() {
    _playSFX(id: SFXs.winner);
  }

  playNextLevel() {
    _playSFX(id: SFXs.nextLevel);
  }

  playAnswerCorrect() {
    _playSFX(id: SFXs.answerRight);
  }

  playAnswerWrong() {
    _playSFX(id: SFXs.answerWrong);
  }

  _playSFX({required SFXs id}) async {
    if (isActiveSound!) {
      if (kIsWeb) {
        AudioPlayer newPlayer = AudioPlayer();
        await newPlayer.setAsset(_mapSounds[id]!);
        await newPlayer.setLoopMode(LoopMode.off);
        await newPlayer.setVolume(1);
        await newPlayer.play();
      } else {
        AudioPlayer player = _players[id]!;
        await player.seek(Duration.zero);
        player.play();
      }
    }
  }
}

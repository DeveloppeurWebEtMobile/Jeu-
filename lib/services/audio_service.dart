import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  // Petit réglage par défaut, facile à adapter.
  final double volume;

  AudioService({this.volume = 0.9});

  Future<void> playSuccess() async {
    await _playAsset('assets/sounds/success.mp3');
  }

  Future<void> playFail() async {
    await _playAsset('assets/sounds/fail.mp3');
  }

  Future<void> _playAsset(String assetPath) async {
    // Les assets audio doivent être déclarés dans `pubspec.yaml`.
    // Si les fichiers ne sont pas encore présents, la lecture échouera
    // (mais l'app reste fonctionnelle visuellement).
    await _player.setVolume(volume);
    await _player.stop();
    await _player.play(AssetSource(assetPath));
  }

  void dispose() {
    _player.dispose();
  }
}

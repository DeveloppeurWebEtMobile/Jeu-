import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/fruit_models.dart';
import 'audio_service.dart';
import 'fruit_generator.dart';

class GameController extends ChangeNotifier {
  final FruitGenerator _fruitGenerator;
  final AudioService _audioService;

  Timer? _countdownTimer;
  int _gameId = 0; // permet d'ignorer les delayed obsolètes

  int _score = 0;
  int _remainingSeconds = 60;
  FruitRound? _round;

  bool _inputLocked = false;

  // Animations de feedback (success / failure) afin de rejouer l'animation.
  int _flashIndex = -1;
  int _flashNonce = 0;

  int _shakeIndex = -1;
  int _shakeNonce = 0;

  // SnackBar (message temps écoulé).
  int _timeUpTick = 0;
  String _timeUpMessage = 'Temps écoulé !';

  GameController({
    required FruitGenerator fruitGenerator,
    required AudioService audioService,
  }) : _fruitGenerator = fruitGenerator,
       _audioService = audioService {
    // Le screen de jeu déclenche `startGame()` au moment opportun.
  }

  int get score => _score;
  int get remainingSeconds => _remainingSeconds;

  FruitOption? get targetFruit => _round?.target;
  List<FruitOption> get options => _round?.options ?? const <FruitOption>[];

  bool get inputLocked => _inputLocked;

  // Expose uniquement ce qui est nécessaire à l'UI.
  int get flashIndex => _flashIndex;
  int get flashNonce => _flashNonce;

  int get shakeIndex => _shakeIndex;
  int get shakeNonce => _shakeNonce;

  int get timeUpTick => _timeUpTick;
  String get timeUpMessage => _timeUpMessage;

  void startGame() {
    _gameId++;
    final localGameId = _gameId;

    _countdownTimer?.cancel();
    _countdownTimer = null;

    _score = 0;
    _remainingSeconds = 60;
    _round = _fruitGenerator.generateTour();

    _inputLocked = false;
    _flashIndex = -1;
    _shakeIndex = -1;

    _startCountdownTimer(localGameId);
    notifyListeners();
  }

  void _startCountdownTimer(int localGameId) {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_gameId != localGameId) {
        timer.cancel();
        return;
      }

      _remainingSeconds--;
      if (_remainingSeconds <= 0) {
        _remainingSeconds = 0;
        timer.cancel();
        _handleTimeUp(localGameId);
      }

      notifyListeners();
    });
  }

  void _handleTimeUp(int localGameId) {
    if (_gameId != localGameId) return;

    _inputLocked = true;
    _flashIndex = -1;
    _shakeIndex = -1;

    _score = 0;
    _timeUpTick++;
    _timeUpMessage = 'Temps écoulé !';

    notifyListeners();

    // Relance automatiquement une nouvelle partie.
    // Petit délai pour laisser le message respirer.
    Future<void>.delayed(const Duration(milliseconds: 800), () {
      if (_gameId != localGameId) return;
      startGame();
    });
  }

  void onFruitTap(int tappedIndex) {
    if (_round == null) return;
    if (_inputLocked) return;
    if (_remainingSeconds <= 0) return;
    if (tappedIndex < 0 || tappedIndex >= _round!.options.length) return;

    final tappedFruit = _round!.options[tappedIndex];
    final isCorrect = tappedFruit.id == _round!.target.id;

    _inputLocked = true;
    final localGameId = _gameId;

    if (isCorrect) {
      _score += 5;

      _flashIndex = tappedIndex;
      _flashNonce++;

      // Succès: jouer le son (non bloquant) + feedback visuel.
      unawaited(_audioService.playSuccess());

      notifyListeners();

      Future<void>.delayed(const Duration(milliseconds: 180), () {
        if (_gameId != localGameId) return;
        _round = _fruitGenerator.generateTour(random: null);
        _inputLocked = false;
        _flashIndex = -1;
        notifyListeners();
      });
    } else {
      // Échec: le score ne peut pas être négatif.
      _score = (_score - 3).clamp(0, 1 << 30);

      _shakeIndex = tappedIndex;
      _shakeNonce++;

      unawaited(_audioService.playFail());

      notifyListeners();

      Future<void>.delayed(const Duration(milliseconds: 260), () {
        if (_gameId != localGameId) return;
        _round = _fruitGenerator.generateTour(random: null);
        _inputLocked = false;
        _shakeIndex = -1;
        notifyListeners();
      });
    }
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _audioService.dispose();
    super.dispose();
  }
}

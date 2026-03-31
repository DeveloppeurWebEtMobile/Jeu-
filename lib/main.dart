import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/game_app.dart';
import 'services/audio_service.dart';
import 'services/fruit_generator.dart';
import 'services/game_controller.dart';

void main() {
  runApp(
    ChangeNotifierProvider<GameController>(
      create: (_) => GameController(
        fruitGenerator: const FruitGenerator(),
        audioService: AudioService(),
      ),
      child: const GameApp(),
    ),
  );
}

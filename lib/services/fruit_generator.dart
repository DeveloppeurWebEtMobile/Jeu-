import 'dart:math';

import '../models/fruit_models.dart';

class FruitGenerator {
  const FruitGenerator();

  // Liste de fruits jouables. Vous pouvez ajouter/retirer des entrées facilement.
  //
  // Remarque importante (assets):
  // - Les images sont censées être dans `assets/images/fruits/`
  // - Chaque `assetFileName` doit correspondre au fichier réel (ex: `apple.png`).
  static const List<FruitDefinition> allFruits = [
    FruitDefinition(id: 'apple', displayName: 'Pomme', assetFileName: 'apple.png'),
    FruitDefinition(id: 'banana', displayName: 'Banane', assetFileName: 'banana.png'),
    FruitDefinition(id: 'orange', displayName: 'Orange', assetFileName: 'orange.png'),
    FruitDefinition(id: 'strawberry', displayName: 'Fraise', assetFileName: 'strawberry.png'),
    FruitDefinition(id: 'cherry', displayName: 'Cerise', assetFileName: 'cherry.png'),
    FruitDefinition(id: 'grape', displayName: 'Raisin', assetFileName: 'grape.png'),
    FruitDefinition(id: 'mango', displayName: 'Mangue', assetFileName: 'mango.png'),
    FruitDefinition(id: 'peach', displayName: 'Pêche', assetFileName: 'peach.png'),
    FruitDefinition(id: 'pineapple', displayName: 'Ananas', assetFileName: 'pineapple.png'),
  ];

  // Génère un “tour” de 9 cartes:
  // - 1 fruit cible
  // - 8 intrus distincts du fruit cible (sans doublon dans les intrus)
  FruitRound generateTour({Random? random}) {
    final rng = random ?? Random();

    // Choix aléatoire de la cible.
    final targetDef = allFruits[rng.nextInt(allFruits.length)];

    // Sélection de 8 intrus distincts (différents de la cible).
    final intrudersPool = allFruits.where((f) => f.id != targetDef.id).toList();
    intrudersPool.shuffle(rng);
    final intruders = intrudersPool.take(8).toList(growable: false);

    final targetOption = _toOption(targetDef);
    final options = <FruitOption>[
      targetOption,
      for (final def in intruders) _toOption(def),
    ];

    // Mélange pour que la cible soit à une position aléatoire.
    options.shuffle(rng);

    return FruitRound(target: targetOption, options: options);
  }

  FruitOption _toOption(FruitDefinition def) {
    return FruitOption(
      id: def.id,
      displayName: def.displayName,
      imageAssetPath: def.imageAssetPath,
    );
  }
}


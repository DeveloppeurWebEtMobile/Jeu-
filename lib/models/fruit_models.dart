class FruitDefinition {
  final String id;
  final String displayName;
  final String assetFileName;

  const FruitDefinition({
    required this.id,
    required this.displayName,
    required this.assetFileName,
  });

  String get imageAssetPath => 'assets/images/fruits/$assetFileName';
}

class FruitOption {
  final String id;
  final String displayName;
  final String imageAssetPath;

  const FruitOption({
    required this.id,
    required this.displayName,
    required this.imageAssetPath,
  });
}

class FruitRound {
  final FruitOption target;
  final List<FruitOption> options; // taille = 9 (1 cible + 8 intrus)

  const FruitRound({
    required this.target,
    required this.options,
  });
}


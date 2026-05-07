class Recipe {
  const Recipe({
    required this.name,
    required this.region,
    required this.description,
    required this.cookTime,
    required this.difficulty,
    required this.imageUrl,
    required this.youtubeUrl,
    required this.ingredients,
    required this.steps,
  });

  final String name;
  final String region;
  final String description;
  final String cookTime;
  final String difficulty;
  final String imageUrl;
  final String youtubeUrl;
  final List<String> ingredients;
  final List<String> steps;
}

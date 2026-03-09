class Pokemon {
  final String name;
  final List<String> types;
  final int id;
  final String mainImageURL;

  // About section
  final String species;
  final int height;
  final int weight;
  final List<String> abilities;
  final List<String> eggGroups;
  final int eggCycle;

  // Stats section
  final List<int> stats;

  // Moves section
  final List<String> moves;

  // Gallery section
  final List<String> imageURLs;

  Pokemon({
    required this.name,
    required this.types,
    required this.id,
    required this.mainImageURL,
    required this.species,
    required this.height,
    required this.weight,
    required this.abilities,
    required this.eggGroups,
    required this.eggCycle,
    required this.stats,
    required this.moves,
    required this.imageURLs,
  });

  factory Pokemon.fromJSON(Map<String, dynamic> pokemonJSON, Map<String, dynamic> speciesJSON) {
    final abilitiesList = (pokemonJSON["abilities"] as List).map(
      ( item ) => item['ability']['name'] as String,
    ).toList();

    final image = pokemonJSON['sprites']['other']['dream_world']['front_default'];

    return Pokemon(
      name: pokemonJSON['name'],
      abilities: abilitiesList,
      imageURL: image,
    );
  }
}
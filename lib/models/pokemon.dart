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
    
    // Extracting types and capitalizing the first letter
    final typesList = (pokemonJSON['types'] as List).map((t) {
      final typeName = t['type']['name'] as String;
      return typeName[0].toUpperCase() + typeName.substring(1);
    }).toList();

    // Extracting the main image URL from the 'dream_world' sprites
    final image = pokemonJSON['sprites']['other']['dream_world']['front_default'];

    // Extracting the species name in English
    final speciesList = speciesJSON['genera'].firstWhere((g) => g['language']['name'] == 'en')['genus'] as String;
    
    // Extracting abilities, egg groups, stats, moves, and additional images
    final abilitiesList = (pokemonJSON["abilities"] as List).map(
      ( item ) => item['ability']['name'] as String,
    ).toList();

    final eggGrpsList = (speciesJSON['egg_groups'] as List).map((eg) => eg['name'] as String).toList();

    final statsList = (pokemonJSON['stats'] as List).map((s) => s['base_stat'] as int).toList();

    final movesList = (pokemonJSON['moves'] as List).map((m) => m['move']['name'] as String).toList();

    final imagesList = [
      pokemonJSON['sprites']['other']['home']['front_default'] as String,
      pokemonJSON['sprites']['other']['home']['front_shiny'] as String,
      pokemonJSON['sprites']['other']['official-artwork']['front_default'] as String,
      pokemonJSON['sprites']['other']['official-artwork']['front_shiny'] as String,
    ];

    // Creating and returning the Pokemon instance
    return Pokemon(
      id: pokemonJSON['id'],
      name: pokemonJSON['name'],
      height: pokemonJSON['height'],
      weight: pokemonJSON['weight'],
      types: typesList,
      mainImageURL: image,
      species: speciesList,
      abilities: abilitiesList,
      eggGroups: eggGrpsList,
      eggCycle: speciesJSON['hatch_counter'],
      stats: statsList,
      moves: movesList,
      imageURLs: imagesList,
    );
  }
}
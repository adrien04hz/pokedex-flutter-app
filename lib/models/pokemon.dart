class Pokemon {
  final String name;
  final List<String> abilities;
  final String imageURL;

  Pokemon({
    required this.name,
    required  this.abilities,
    required this.imageURL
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
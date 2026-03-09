import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class ServicePokemon {

    Future<Pokemon> fetchPokemon( String nombre ) async {
        final pokemonUrl = Uri.parse('https://pokeapi.co/api/v2/pokemon/${nombre.toLowerCase()}');
        final speciesUrl = Uri.parse('https://pokeapi.co/api/v2/pokemon-species/${nombre.toLowerCase()}/');

        final pokemonResponse = await http.get(pokemonUrl);
        final speciesResponse = await http.get(speciesUrl);

        if (pokemonResponse.statusCode == 200 && speciesResponse.statusCode == 200) {
            final pokemonJsonData = jsonDecode(pokemonResponse.body);
            final speciesJsonData = jsonDecode(speciesResponse.body);

            return Pokemon.fromJSON(pokemonJsonData, speciesJsonData);
        } else {
            throw Exception('Failed to load Pokemon');
        }
    } 
}
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class ServicePokemon {

    Future<Pokemon> fetchPokemon( String nombre ) async {
        final url = Uri.parse('https://pokeapi.co/api/v2/pokemon/${nombre.toLowerCase()}');

        final response = await http.get(url);

        if (response.statusCode == 200) {
            final jsonData = jsonDecode(response.body);
            return Pokemon.fromJSON(jsonData);
        } else {
            throw Exception('Failed to load Pokemon');
        }
    } 
}
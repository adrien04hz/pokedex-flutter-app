import 'package:gallery_app/models/pokemon.dart';
import 'package:gallery_app/service/service_pokemon.dart';
import 'package:flutter/material.dart';
import 'package:gallery_app/constants/constants.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  final ServicePokemon _servicePokemon = ServicePokemon();

  Future<Pokemon>? futurePokemon;

  void _buscar() {
    setState(() {
      futurePokemon = _servicePokemon.fetchPokemon(_controller.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(bg),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 64,
          children: [
            SizedBox(height: 48),
            Image(
              image: AssetImage('assets/images/pokemon_logo.png'),
            ),
        
            Text(
              'Search for Pokémon by name or using the \nNational Pokédex number.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w200,
              ),
              textAlign: TextAlign.center,
            ),
        
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Find your Pokémon',
                isDense: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(32),
                  borderSide: BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
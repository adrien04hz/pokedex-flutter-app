import 'package:gallery_app/models/pokemon.dart';
import 'package:gallery_app/service/service_pokemon.dart';
import 'package:flutter/material.dart';
import 'package:gallery_app/constants/constants.dart';
import 'package:gallery_app/screens/about_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  bool _showAbout = false;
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
      floatingActionButton: AnimatedScale(
        duration: const Duration(milliseconds: 200),
        scale: _showAbout ? 0 : 1,
        child: FloatingActionButton(
          onPressed: () {
            setState(() {
              _showAbout = true;
            });
          },
          shape: CircleBorder(),
          child: const Icon(Icons.info_outline),
        ),
      ),
      backgroundColor: Color(bg),
      body: Stack(
        children: [
          Padding(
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
                  cursorColor: Colors.black.withValues(alpha: 0.5),
                  controller: _controller,
                  decoration: InputDecoration(
                    hoverColor: Colors.transparent,
                    hintText: 'Find your Pokémon',
                    hintStyle: TextStyle(
                      color: Colors.grey.withValues(alpha: 0.5),
                      fontSize: 14,
                      fontWeight: FontWeight.w100,
                    ),
                    isDense: true,
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(32),
                      borderSide: BorderSide(
                        color: Colors.grey.withValues(alpha: 0.5),
                        width: 1,
                      )
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(32),
                      borderSide: BorderSide(
                        color: Colors.grey.withValues(alpha: 0.5),
                        width: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (_showAbout)
          Positioned.fill(
            child: AboutScreen(
              onClose: () {
                setState(() {
                  _showAbout = false;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
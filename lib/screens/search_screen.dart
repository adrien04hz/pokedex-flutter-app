import 'package:gallery_app/models/pokemon.dart';
import 'package:gallery_app/service/service_pokemon.dart';
import 'package:flutter/material.dart';
import 'package:gallery_app/constants/constants.dart';
import 'package:gallery_app/screens/about_screen.dart';
import 'package:gallery_app/screens/pokemon_detail_screen.dart';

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
      futurePokemon = _servicePokemon.fetchPokemon(_controller.text.trim().toLowerCase());
    });
  }

  @override
  Widget build(BuildContext context) {
    bool keyboardVisible = MediaQuery.of(context).viewInsets.bottom != 0;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      floatingActionButton: 
      keyboardVisible ? null :
      AnimatedScale(
        duration: const Duration(milliseconds: 200),
        scale: _showAbout ? 0 : 1,
        child: FloatingActionButton(
          onPressed: () {
            FocusScope.of(context).unfocus();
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
          SizedBox.expand(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: SingleChildScrollView(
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
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Montserrat',
                      ),
                      textAlign: TextAlign.center,
                    ),
                
                    TextField(
                      cursorColor: Colors.black.withValues(alpha: 0.5),
                      controller: _controller,
                      decoration: InputDecoration(
                        hoverColor: Colors.transparent,
                        hintText: 'Find your Pokémon...',
                        hintStyle: TextStyle(
                          color: Colors.grey.withValues(alpha: 0.5),
                          fontSize: 14,
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w400,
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

                    TextButton(
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        _buscar();
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(32),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      child: const Text(
                        'Search',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    if (futurePokemon != null)
                    Column(
                      children: [
                        FutureBuilder(
                          future: futurePokemon,
                          builder: ( context, datos ) {
                            if ( datos.connectionState == ConnectionState.waiting ) {
                              return Center(
                                child: CircularProgressIndicator(
                                  color: Colors.blue,
                                ),
                              );
                            }

                            if ( datos.hasError ) {
                              return Center(
                                child: Text('Pokémon not found',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 14,
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              );
                            }

                            final pokemon = datos.data;

                            if (pokemon != null) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PokemonDetailScreen(pokemon: pokemon),
                                  ),
                                );

                                setState(() {
                                  futurePokemon = null;
                                });
                              });
                            }

                            return const SizedBox(); // no mostramos nada
                          }
                        ),
                      ],
                    ),

                  ],
                ),
              ),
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
import 'package:flutter/material.dart';
import 'package:gallery_app/constants/constants.dart';
import 'package:flutter_svg/flutter_svg.dart';


class PokemonDetailScreen extends StatelessWidget {

  final int pokemonId = 132;
  final String pokemonName = 'Ditto';
  final List<String> pokemonTypes = ['Normal', 'Water', 'Fire'];
  final List<String> pokemonAbilities = ['Limber', 'Imposter'];
  final List<String> moves = ['Transform', 'Struggle', 'Double-Edge', 'Metronome'];
  final List<String> images = [
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/132.png',
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/132.png',
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/132.png',
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/shiny/132.png'
  ];

  PokemonDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(normal),
      body: Center(
        child: Stack(
          children: [
            Positioned(
              left: MediaQuery.of(context).size.width / 2 ,
              top: MediaQuery.of(context).size.height /2 - 250,
              child: Opacity(
                opacity: 0.3,
                child: Transform.rotate(
                  angle: 6.1626, // 45 grados en radianes
                  child: Transform.scale(
                    scale: 1.3,
                    child: Image(
                      image: AssetImage('assets/images/game.png'),
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 1,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height / 2,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(48),
                    topRight: Radius.circular(48),
                  ),
                ),
              ),
            ),

            Positioned(
              top: 80,
              left: 40,
              child: Text(
                pokemonName,
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Montserrat',
                ),
              ),
            ),

            Positioned(
              top: MediaQuery.of(context).size.height /2 - 170,
              left: MediaQuery.of(context).size.width /2 - 150,
              child: SvgPicture.network(
                  'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/dream-world/132.svg',
                  width: 300,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

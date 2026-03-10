import 'package:flutter/material.dart';
import 'package:gallery_app/constants/constants.dart' as constants;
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

  int colorBG() {
    switch( pokemonTypes[0].toLowerCase() ) {
      case 'normal':
        return constants.normal;
      case 'fire':
        return constants.fire;
      case 'water':
        return constants.water;
      case 'electric':
        return constants.electric;
      case 'grass':
        return constants.grass;
      case 'ice':
        return constants.ice;
      case 'fighting':
        return constants.fighting;
      case 'poison':
        return constants.poison;
      case 'ground':
        return constants.ground;
      case 'flying':
        return constants.flying;
      case 'psychic':
        return constants.psychic;
      case 'bug':
        return constants.bug;
      case 'rock':
        return constants.rock;
      case 'ghost':
        return constants.ghost;
      case 'dragon':
        return constants.dragon;
      case 'dark':
        return constants.dark;
      case 'steel':
        return constants.steel;
      case 'fairy':
        return constants.fairy;
      default:
        return constants.normal;
    }
  }

  Widget _infoRow(
    {
      String? title, 
      List<String>? value, 
      String? subtitle
    }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 18,
        children: [

          if (title != null)
          SizedBox(
            width: 150,
            child: Text(
              title, 
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.grey
              ),
            ),
          ),
          
          if (value != null)
          Text(
            value.join(', '),
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.black
            ),
          ),

          if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: Text(
              subtitle,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Colors.black
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(colorBG()),
      body: Center(
        child: Stack(
          children: [
            Positioned(
              left: MediaQuery.of(context).size.width / 2 + 20,
              top: MediaQuery.of(context).size.height /2 - 230,
              child: Opacity(
                opacity: 0.3,
                child: Transform.rotate(
                  angle: 6.1626, // 45 grados en radianes
                  child: Transform.scale(
                    scale: 1.2,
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
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Padding(
                  padding: const EdgeInsets.only(left: 24.0, right: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        pokemonName,
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                  
                      Text(
                        pokemonId.toString().length == 1 ? '#00$pokemonId' :
                        pokemonId.toString().length == 2 ? '#0$pokemonId' :  '#$pokemonId',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Positioned(
              top: MediaQuery.of(context).size.height /2 - 140,
              left: MediaQuery.of(context).size.width /2 - 125,
              child: SvgPicture.network(
                  'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/dream-world/132.svg',
                  width: 250,
              ),
            ),

            Positioned(
              top: 20,
              left: 12,
              child: FloatingActionButton(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.white,
                elevation: 0,
                hoverColor: Colors.transparent,
                focusColor: Colors.transparent,
                splashColor: Colors.transparent,
                hoverElevation: 0,
                highlightElevation: 0,
                shape: CircleBorder(),
                onPressed: () {},
                child: Icon(Icons.arrow_back),
              ),
            ),

            Positioned(
              top: 0,
              left: 24,
              child: Row(
                children: pokemonTypes.map((type) => Padding(
                  padding: const EdgeInsets.only(right: 10.0, top: 150.0),
                  child: TypeBadge(type: type),
                )).toList(),
              ),
            ),

            Positioned(
              top: MediaQuery.of(context).size.height / 2 + 45,
              left: 0,
              right: 0,
              bottom: 0,
              child: DefaultTabController(
                length: 4,
                child: Column(
                  children: [
                    TabBar(
                      unselectedLabelColor: Colors.grey ,
                      labelColor: Colors.black,
                      dividerColor: Colors.transparent,
                      indicatorColor: Colors.blue,
                      tabs: const [
                        Tab(
                          child: Text(
                            "About",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                        ),
                        Tab(
                          child: Text(
                            "Base Stats",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                        ),
                        Tab(
                          child: Text(
                            "Moves",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                        ),
                        Tab(
                          child: Text(
                            "Gallery",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Montserrat',
                            ),
                          ),
                        ),
                      ],
                    ),

                    Expanded(
                      child: TabBarView(
                        children: [
                          // About Tab
                          SingleChildScrollView(
                            child: Padding(
                              padding: EdgeInsets.all(24),
                              child: Column(
                                children: [
                                  _infoRow(title: "Species", value: ["Transform Pokémon"],),
                                  _infoRow(title: "Height", value: ["0.30 m"],),
                                  _infoRow(title: "Weight", value: ["4 kg"],),
                                  _infoRow(title: "Abilities", value: pokemonAbilities,),
                                  _infoRow(subtitle: "Breeding"),
                                  _infoRow(title: "Egg Groups", value: ["Ditto"],),
                                  _infoRow(title: "Egg Cycle", value: [20.toString()],),
                                  _infoRow(title: "Steps to Hatch", value: [255.toString()],),

                                ],
                              ),
                            ),
                          ),


                          SingleChildScrollView(
                            child: Padding(
                              padding: EdgeInsets.all(24),
                              child: Column(
                                children: [
                                  _infoRow(title: "Species", value: ["Transform Pokémon"],),
                                  _infoRow(title: "Height", value: ["0.30 m"],),
                                  _infoRow(title: "Weight", value: ["4 kg"],),
                                  _infoRow(title: "Abilities", value: pokemonAbilities,),
                                  _infoRow(subtitle: "Breeding"),
                                  _infoRow(title: "Egg Groups", value: ["Ditto"],),
                                  _infoRow(title: "Egg Cycle", value: [20.toString()],),
                                  _infoRow(title: "Steps to Hatch", value: [255.toString()],),

                                ],
                              ),
                            ),
                          ),
                          
                          
                          Center(child: Text("Moves")),
                          Center(child: Text("Gallery")),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TypeBadge extends StatelessWidget {
  final String type;

  const TypeBadge({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Color(0xFFB1B2B5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        type,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Colors.white,
          fontFamily: 'Montserrat',
        ),
      ),
    );
  }
}
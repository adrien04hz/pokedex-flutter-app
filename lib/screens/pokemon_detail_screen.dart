import 'package:flutter/material.dart';
import 'package:gallery_app/constants/constants.dart' as constants;
import 'package:flutter_svg/flutter_svg.dart';


class PokemonDetailScreen extends StatefulWidget {
  const PokemonDetailScreen({super.key});

  @override
  State<PokemonDetailScreen> createState() => _PokemonDetailScreenState();
}

class _PokemonDetailScreenState extends State<PokemonDetailScreen> {
  int currentImageIndex = 0;

  final int pokemonId = 132;
  final String pokemonName = 'Ditto';
  final List<String> pokemonTypes = ['Normal', 'Water', 'Fire'];
  final List<String> pokemonAbilities = ['Limber', 'Imposter'];
  final List<String> moves = ['Transform', 'Struggle', 'Double-Edge', 'Metronome'];
  final List<int> stats = [120, 48, 48, 48, 48, 48];
  final List<String> images = [
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/132.png',
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/132.png',
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/132.png',
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/shiny/132.png'
  ];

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

  void _previousImage() {
    setState(() {
      currentImageIndex = (currentImageIndex - 1) % images.length;
    });
  }

  void _nextImage() {
    setState(() {
      currentImageIndex = (currentImageIndex + 1) % images.length;
    });
  }

  Widget _infoRow(
    {
      String? title, 
      List<String>? value, 
      String? subtitle,
      int? stat,
      String? mainTitle,
    }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 24,
        children: [

          if (title != null)
          SizedBox(
            width: 120,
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
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.black
              ),
            ),
          ),

          if (stat != null)
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 30,
                child: Text(
                  stat.toString(),
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.black
                  ),
                ),
              ),

              SizedBox(width: 10),

              Container(
                width: 130,
                height: 3,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(3),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: stat / 255, // Assuming 255 is the max stat value
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            ],
          ),

          if (mainTitle != null)
          Padding(
            padding: const EdgeInsets.only(top: 0.0),
            child: Text(
              mainTitle,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 18,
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
              left: MediaQuery.of(context).size.width / 2 - 30,
              top: MediaQuery.of(context).size.height /2 - 210,
              child: Opacity(
                opacity: 0.3,
                child: Transform.rotate(
                  angle: 6.1626, // 45 grados en radianes
                  child: Transform.scale(
                    scale: 1,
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
                          fontSize: 40,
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
              top: MediaQuery.of(context).size.height /2 - 130,
              left: MediaQuery.of(context).size.width /2 - 120,
              child: SvgPicture.network(
                  'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/dream-world/132.svg',
                  width: 240,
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
                  padding: const EdgeInsets.only(right: 10.0, top: 140.0),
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
                                  _infoRow(
                                    title: "HP",
                                    stat: stats[0],
                                  ),
                                  _infoRow(
                                    title: "Attack",
                                    stat: stats[1],
                                  ),
                                  _infoRow(
                                    title: "Defense",
                                    stat: stats[2],
                                  ),
                                  _infoRow(
                                    title: "Sp. Atk",
                                    stat: stats[3],
                                  ),
                                  _infoRow(
                                    title: "Sp. Def",
                                    stat: stats[4],
                                  ),
                                  _infoRow(
                                    title: "Speed",
                                    stat: stats[5],
                                  ),
                                  _infoRow(
                                    title: "Total",
                                    value: [stats.reduce((a, b) => a + b).toString()],
                                  ),

                                ],
                              ),
                            ),
                          ),
                          
                          
                          SingleChildScrollView(
                            child: Padding(
                              padding: EdgeInsets.all(24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _infoRow(
                                    mainTitle: "Moves (${moves.length})",
                                  ),

                                  SizedBox(height: 12),

                                  Wrap(
                                    children: moves.map((e) {
                                      return Padding(
                                        padding: EdgeInsets.only(right: 8, bottom: 10),
                                        child: TypeBadge(type: e),
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          
                          SingleChildScrollView(
                            child: Padding(
                              padding: EdgeInsets.all(24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _infoRow(
                                    mainTitle: "Gallery (${images.length})",
                                  ),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      FloatingActionButton(
                                        onPressed: _previousImage,
                                        backgroundColor: Colors.transparent,
                                        foregroundColor: Colors.black,
                                        elevation: 0,
                                        hoverColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        splashColor: Colors.transparent,
                                        hoverElevation: 0,
                                        highlightElevation: 0,
                                        shape: CircleBorder(),
                                        child: Icon(Icons.arrow_back_ios, size: 16),
                                      ),

                                      SizedBox(
                                        width: 200,
                                        height: 200,
                                        child: Image.network(
                                          images[currentImageIndex],
                                          fit: BoxFit.contain,
                                        ),
                                      ),


                                      FloatingActionButton(
                                        onPressed: _nextImage,
                                        backgroundColor: Colors.transparent,
                                        foregroundColor: Colors.black,
                                        elevation: 0,
                                        hoverColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        splashColor: Colors.transparent,
                                        hoverElevation: 0,
                                        highlightElevation: 0,
                                        shape: CircleBorder(),
                                        child: Icon(Icons.arrow_forward_ios, size: 16),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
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
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: Colors.white,
          fontFamily: 'Montserrat',
        ),
      ),
    );
  }
}
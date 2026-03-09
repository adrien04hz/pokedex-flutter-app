import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gallery_app/models/pokemon.dart';
import 'package:gallery_app/service/service_pokemon.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: PokemonScreen(),
    );
  }
}

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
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
      appBar: AppBar( title: Text('Galería Pokemon'),),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Nombre del Pokemon',
                border: OutlineInputBorder(),
              ),
            ),
        
            SizedBox(
              height: 20,
            ),
        
            ElevatedButton(
              onPressed: _buscar,
              child: Text('Buscar'),
            ),

            SizedBox(
              height: 20,
            ),

            Text('Datos del Pokemon'),

            SizedBox(
              height: 20,
            ),

            futurePokemon == null 
            ? Text('Ingresar un nombre para buscar')
            : Column(
              children: [
                FutureBuilder(
                  future: futurePokemon,
                  builder: ( context, datos ) {
                    if ( datos.connectionState == ConnectionState.waiting ) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    //return CircularProgressIndicator();

                    if ( datos.hasError ) {
                      return Center(
                        child: Text('Pokemon no encontrado'),
                      );
                    }

                    final pokemon = datos.data;

                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          Text('Nombre: ${pokemon?.name}'),
                          SizedBox(
                            height: 10,
                          ),
                          // Image.network(pokemon?.imageURL ?? 'Imagen no encontrada o disponible'),
                          SvgPicture.network(
                            pokemon?.imageURL ?? 'No se pudo cargar la imagen',
                            placeholderBuilder: ( context ) => CircularProgressIndicator(),
                          ),
                        ],
                      ),
                    );
                  },
                )
              ],
            ),

          ],
        ),
      ),
    );
  }
}

/**
 * Agregar galeria de imagenes en el campo 'sprites' del JSON para
 * mostrar una tipo galeria
 * 
 * mostrar más datos del pokemon
 */

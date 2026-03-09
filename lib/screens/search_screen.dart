import 'package:flutter_svg/flutter_svg.dart';
import 'package:gallery_app/models/pokemon.dart';
import 'package:gallery_app/service/service_pokemon.dart';
import 'package:flutter/material.dart';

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
      appBar: AppBar( title: Text('Hola')),
      body: Text('Hola'),
    );
  }
}
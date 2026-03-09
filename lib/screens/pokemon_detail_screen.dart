import 'package:flutter/material.dart';
class PokemonDetailScreen extends StatelessWidget {

  const PokemonDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Aqui va lo bueno'),
      ),
      body: Center(
        child: Text('Details'),
      ),
    );
  }

}
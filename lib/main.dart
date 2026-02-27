import 'package:flutter/material.dart';

// apaghar todo o código daquik e escrever isso aqui sempre é o main
void main(){
  runApp(PokemonStarterApp());
}

// escolher stateless ou stateful e selecionar que cria esse bloco até o return
class PokemonStarterApp extends StatelessWidget {
  const PokemonStarterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(useMaterial3: true),
      home: PokemonStarterScreen()
      );
  }
}
// aqui criamos um stateful, cria a coluna e o children
class PokemonStarterScreen extends StatefulWidget {
  const PokemonStarterScreen({super.key});

  @override
  State<PokemonStarterScreen> createState() => _PokemonStarterScreenState();
}

class _PokemonStarterScreenState extends State<PokemonStarterScreen> {
  Pokemon pokemonSelected = starters.first;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
        PokeHeader("Escolha seu Pokemon inicial"),
        PokemonCard(pokemonSelected),
        ],
      ),
    );
  }
}
// faz outro stateless, alterar o return
class PokeHeader extends StatelessWidget {
  const PokeHeader(this.text, {super.key});

// coloca esse final
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text,
    style: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold
    ),);
  }
}

class Pokemon {
  final String name;
  final String image;

  Pokemon({required this.name, required this.image});

}

final starters = [
  Pokemon(name: "Bulbassaur", image: "images/bulbassaur.png"),
  Pokemon(name: "Gotcha", image: "images/gotcha.png" ),
  Pokemon(name: "Trainner", image: "images/trainner.png" ),
];

class PokemonCard extends StatelessWidget {
  const PokemonCard(this.pokemon, {super.key});

  final Pokemon pokemon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(pokemon.image, width: 250, height: 250, ),
        Text(
          pokemon.name.toUpperCase(),
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        )
      ],
    );
  }
}

class PokemonOption extends StatelessWidget {
final bool selected;
final Pokemon pokemon;
final Function(Pokemon) onSelected;
const PokemonOption({
 super.key,
 required this.selected,
 required this.pokemon,
 required this.onSelected,
 });
@override
Widget build(BuildContext context) {
 return GestureDetector(
 onTap: () => onSelected(pokemon),
 child: Column(
 children: [
 Image.asset(
 selected
 ? "images/pokeball_selected.png"
 : "images/pokeball_unselected.png",
 width: 40,
 height: 40,
 ),
 const SizedBox(height: 4),
 Text(pokemon.name, style: const TextStyle(fontSize: 18)),
 ],
 ),
 );
 }
}
class PokemonOptionsList extends StatelessWidget {
final List<Pokemon> options;
final Pokemon pokemonSelected;
final Function(Pokemon) onSelected;
const PokemonOptionsList({
 super.key,
 required this.options,
 required this.pokemonSelected,
 required this.onSelected,
 });
@override
Widget build(BuildContext context) {
 return Row(
 mainAxisAlignment: MainAxisAlignment.center,
 children: options.map((pokemon) {
 return Padding(
 padding: const EdgeInsets.symmetric(horizontal: 8),
 child: PokemonOption(
 pokemon: pokemon,
 selected: pokemon == pokemonSelected,
 onSelected: onSelected,
 ),
 );
 }).toList(),
 );
 }
}
@override
Widget build(BuildContext context) {
 return Column(
 mainAxisAlignment: MainAxisAlignment.spaceBetween,
 children: [
 PokeHeader("Escolha seu Pokémon Inicial"),
 PokemonCard(pokemon: pokemonSelected),
 PokemonOptionsList(
 options: starters,
 pokemonSelected: pokemonSelected,
 onSelected: (pokemon) {
 setState(() {
 pokemonSelected = pokemon;
 });
 },
 ),
 ],
 );
 }

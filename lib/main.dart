import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    title: "Frase do Dia",
    home: ExploradorEspacial(),
  ));
}

class ExploradorEspacial extends StatefulWidget {
  @override
  _ExploradorEspacialState createState() => _ExploradorEspacialState();
}

class _ExploradorEspacialState extends State<ExploradorEspacial> {
  int _indice = 0;

  final List<String> _frases = [
    "A Terra é o berço da humanidade, mas não se pode viver no berço para sempre.",
    "Algum lugar, algo incrível está esperando para ser conhecido.",
    "Nós somos feitos de poeira de estrelas. Somos uma maneira de o cosmos se conhecer.",
    "O universo não tem a obrigação de fazer sentido para você. Explore-o."
  ];

  final List<String> _caminhosImagens = [
    "assets/berco.jpg",
    "assets/incrivel.jpg",
    "assets/poeira.jpg",
    "assets/universo.jpg"
  ];

  void _atualizarExibicao() {
    setState(() {
      _indice = Random().nextInt(_frases.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 196, 255),
      appBar: AppBar(
        title: Text("Frase do Dia: Espaço", style: TextStyle(color: Colors.white)),
        
        backgroundColor: const Color.fromRGBO(103, 58, 183, 1),
      ),
      body: Container(
        padding: EdgeInsets.all(32),
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                _caminhosImagens[_indice], 
                height: 250, 
                fit: BoxFit.cover
              ),
            ),
            Text(
              _frases[_indice],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontStyle: FontStyle.italic,
                color: const Color.fromARGB(255, 4, 3, 3),
                fontFamily: 'serif',
              ),
            ),
            ElevatedButton(
              onPressed: _atualizarExibicao,
              style: ElevatedButton.styleFrom(backgroundColor: const Color.fromRGBO(103, 58, 183, 1)),
              child: Text("Explorar Próximo Destino", style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255))),
            ),
          ],
        ),
      ),
    );
  }
}